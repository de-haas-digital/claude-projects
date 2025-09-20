#!/bin/bash

# Distribution Registry - State tracking and loop prevention for asset distribution
# Manages distribution state, prevents infinite loops, and tracks synchronization
# Provides centralized state management for the distribution system

set -e

# Configuration
REPO_ROOT="/Users/stephan/GitHub/claude-projects"
REGISTRY_FILE="$REPO_ROOT/.claude/.distribution-registry.json"
STATE_FILE="$REPO_ROOT/.claude/.distribution-state.json"
LOCK_FILE="$REPO_ROOT/.claude/.distribution-lock"
LOG_FILE="$REPO_ROOT/.claude/logs/distribution-registry.log"

# Lock timeout (30 seconds)
LOCK_TIMEOUT=30

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Ensure directories exist
mkdir -p "$(dirname "$REGISTRY_FILE")"
mkdir -p "$(dirname "$LOG_FILE")"

# Logging function
log_registry() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$LOG_FILE"
    echo -e "${BLUE}[REGISTRY]${NC} $message"
}

# Initialize registry file if it doesn't exist
init_registry() {
    if [[ ! -f "$REGISTRY_FILE" ]]; then
        cat > "$REGISTRY_FILE" << 'EOF'
{
  "version": "1.0.0",
  "created": "",
  "last_updated": "",
  "assets": {},
  "distribution_runs": []
}
EOF
        log_registry "Initialized new registry file"
    fi

    # Update timestamp
    local timestamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    update_registry_timestamp "$timestamp"
}

# Update registry timestamp
update_registry_timestamp() {
    local timestamp="$1"

    # Simple timestamp update without jq dependency
    local temp_file=$(mktemp)
    sed "s/\"last_updated\": \"[^\"]*\"/\"last_updated\": \"$timestamp\"/" "$REGISTRY_FILE" > "$temp_file"
    mv "$temp_file" "$REGISTRY_FILE"
}

# Acquire distribution lock with timeout
acquire_lock() {
    local timeout=${1:-$LOCK_TIMEOUT}
    local start_time=$SECONDS

    while [[ -f "$LOCK_FILE" ]]; do
        local current_time=$SECONDS
        local elapsed=$((current_time - start_time))

        if [[ $elapsed -ge $timeout ]]; then
            # Check if lock is stale
            if is_stale_lock; then
                log_registry "Removing stale lock file"
                rm -f "$LOCK_FILE"
                break
            else
                log_registry "ERROR: Could not acquire lock after ${timeout}s"
                return 1
            fi
        fi

        sleep 1
    done

    # Create lock file with PID and timestamp
    echo "$$:$(date -u '+%Y-%m-%dT%H:%M:%SZ')" > "$LOCK_FILE"
    log_registry "Lock acquired by PID $$"
    return 0
}

# Release distribution lock
release_lock() {
    if [[ -f "$LOCK_FILE" ]]; then
        local lock_content=$(cat "$LOCK_FILE" 2>/dev/null || echo "")
        local lock_pid=${lock_content%%:*}

        if [[ "$lock_pid" == "$$" ]]; then
            rm -f "$LOCK_FILE"
            log_registry "Lock released by PID $$"
        else
            log_registry "WARNING: Lock not owned by current process (PID $$, lock PID $lock_pid)"
        fi
    fi
}

# Check if lock file is stale (older than timeout)
is_stale_lock() {
    if [[ ! -f "$LOCK_FILE" ]]; then
        return 1  # No lock file
    fi

    local lock_content=$(cat "$LOCK_FILE" 2>/dev/null || echo "")
    local lock_timestamp=${lock_content##*:}

    if [[ -z "$lock_timestamp" ]]; then
        return 0  # Malformed lock, consider stale
    fi

    # Check if lock is older than timeout (using basic date comparison)
    local current_timestamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    local lock_age=$(( $(date -d "$current_timestamp" +%s) - $(date -d "$lock_timestamp" +%s) 2>/dev/null || echo $LOCK_TIMEOUT ))

    if [[ $lock_age -gt $LOCK_TIMEOUT ]]; then
        return 0  # Stale
    else
        return 1  # Fresh
    fi
}

# Check if asset needs distribution
needs_distribution() {
    local asset_path="$1"
    local asset_name=$(basename "$asset_path")

    if [[ ! -f "$REGISTRY_FILE" ]]; then
        init_registry
        return 0  # New registry, assume needs distribution
    fi

    # Get asset modification time
    local asset_mtime=$(stat -f "%Sm" -t "%Y-%m-%dT%H:%M:%SZ" "$asset_path" 2>/dev/null || echo "")
    if [[ -z "$asset_mtime" ]]; then
        log_registry "WARNING: Could not get modification time for $asset_path"
        return 0  # Assume needs distribution
    fi

    # Simple check - if we can't find the asset in registry, it needs distribution
    if ! grep -q "\"$asset_name\"" "$REGISTRY_FILE" 2>/dev/null; then
        log_registry "Asset not in registry, needs distribution: $asset_name"
        return 0
    fi

    # More complex check would require JSON parsing
    # For now, use simple heuristic: if file modified in last minute, skip
    local current_time=$(date +%s)
    local asset_time=$(date -d "$asset_mtime" +%s 2>/dev/null || echo 0)
    local time_diff=$((current_time - asset_time))

    if [[ $time_diff -lt 60 ]]; then
        log_registry "Asset recently modified, checking distribution status: $asset_name"
        # Could implement more sophisticated checking here
    fi

    return 0  # For now, always allow distribution
}

# Record asset distribution
record_distribution() {
    local asset_path="$1"
    local status="$2"
    local targets="$3"

    local asset_name=$(basename "$asset_path")
    local timestamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    local asset_mtime=$(stat -f "%Sm" -t "%Y-%m-%dT%H:%M:%SZ" "$asset_path" 2>/dev/null || echo "$timestamp")

    # Create a simple state record (without complex JSON manipulation)
    local state_record="$timestamp|$asset_name|$asset_mtime|$status|$targets"
    echo "$state_record" >> "$REPO_ROOT/.claude/.distribution-history.log"

    # Update registry timestamp
    update_registry_timestamp "$timestamp"

    log_registry "Recorded distribution: $asset_name -> $status"
}

# Get distribution history for asset
get_distribution_history() {
    local asset_name="$1"
    local history_file="$REPO_ROOT/.claude/.distribution-history.log"

    if [[ -f "$history_file" ]]; then
        grep "|$asset_name|" "$history_file" 2>/dev/null | tail -5
    fi
}

# Clean old distribution records
cleanup_old_records() {
    local days_to_keep=${1:-7}
    local cutoff_date=$(date -d "$days_to_keep days ago" '+%Y-%m-%d' 2>/dev/null || date -v-${days_to_keep}d '+%Y-%m-%d' 2>/dev/null || echo "")

    if [[ -z "$cutoff_date" ]]; then
        log_registry "WARNING: Could not determine cutoff date for cleanup"
        return 1
    fi

    local history_file="$REPO_ROOT/.claude/.distribution-history.log"
    if [[ -f "$history_file" ]]; then
        local temp_file=$(mktemp)
        grep "^$cutoff_date" "$history_file" > "$temp_file" 2>/dev/null || true
        mv "$temp_file" "$history_file"
        log_registry "Cleaned distribution records older than $days_to_keep days"
    fi
}

# Get registry status
get_registry_status() {
    echo -e "${YELLOW}Distribution Registry Status${NC}"
    echo "================================"

    if [[ -f "$REGISTRY_FILE" ]]; then
        echo "Registry file: $REGISTRY_FILE"
        echo "Last updated: $(grep '"last_updated"' "$REGISTRY_FILE" | sed 's/.*": "//;s/".*//')"
    else
        echo "Registry file: Not initialized"
    fi

    if [[ -f "$LOCK_FILE" ]]; then
        local lock_content=$(cat "$LOCK_FILE")
        echo "Lock status: LOCKED (${lock_content})"
    else
        echo "Lock status: Available"
    fi

    local history_file="$REPO_ROOT/.claude/.distribution-history.log"
    if [[ -f "$history_file" ]]; then
        local record_count=$(wc -l < "$history_file" 2>/dev/null || echo 0)
        echo "History records: $record_count"
        echo ""
        echo "Recent distributions:"
        tail -5 "$history_file" 2>/dev/null | while IFS='|' read -r timestamp asset mtime status targets; do
            echo "  $timestamp: $asset -> $status ($targets)"
        done
    else
        echo "History records: 0"
    fi
}

# Main command interface
main() {
    local command="$1"

    case "$command" in
        "init")
            init_registry
            ;;
        "lock")
            acquire_lock
            ;;
        "unlock")
            release_lock
            ;;
        "needs-distribution")
            if [[ -z "$2" ]]; then
                echo "Usage: $0 needs-distribution <asset_path>"
                exit 1
            fi
            needs_distribution "$2"
            ;;
        "record")
            if [[ -z "$2" ]] || [[ -z "$3" ]] || [[ -z "$4" ]]; then
                echo "Usage: $0 record <asset_path> <status> <targets>"
                exit 1
            fi
            record_distribution "$2" "$3" "$4"
            ;;
        "history")
            if [[ -z "$2" ]]; then
                echo "Usage: $0 history <asset_name>"
                exit 1
            fi
            get_distribution_history "$2"
            ;;
        "status")
            get_registry_status
            ;;
        "cleanup")
            local days=${2:-7}
            cleanup_old_records "$days"
            ;;
        "--help"|"help")
            echo "Distribution Registry - State tracking and loop prevention"
            echo ""
            echo "Usage: $0 <command> [arguments]"
            echo ""
            echo "Commands:"
            echo "  init                           Initialize registry"
            echo "  lock                           Acquire distribution lock"
            echo "  unlock                         Release distribution lock"
            echo "  needs-distribution <asset>     Check if asset needs distribution"
            echo "  record <asset> <status> <targets>  Record distribution result"
            echo "  history <asset>                Show distribution history"
            echo "  status                         Show registry status"
            echo "  cleanup [days]                 Clean old records (default: 7 days)"
            echo "  help                           Show this help"
            ;;
        *)
            echo "Unknown command: $command"
            echo "Use '$0 help' for usage information"
            exit 1
            ;;
    esac
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi