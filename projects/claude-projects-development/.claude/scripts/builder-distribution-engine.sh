#!/bin/bash

# Distribution Engine - Central orchestration for framework asset distribution
# Handles automatic distribution of framework components to appropriate domains
# Integrates with MANIFEST rules and existing distribution scripts
# Now supports single-repo mode where distribution is inactive

set -e

# Configuration
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
PROJECTS_DIR="$REPO_ROOT/projects"
SCRIPTS_DIR="$REPO_ROOT/projects/claude-projects-development/.claude/scripts"
LOG_FILE="$REPO_ROOT/projects/claude-projects-development/.claude/logs/distribution-engine.log"
STATE_FILE="$REPO_ROOT/projects/claude-projects-development/.claude/.distribution-state.json"
CONFIG_FILE="$REPO_ROOT/.distribution-config"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Ensure log directory exists
mkdir -p "$(dirname "$LOG_FILE")"
mkdir -p "$REPO_ROOT/.claude/logs"

# Logging function
log_action() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$LOG_FILE"
    echo -e "${BLUE}[DIST-ENGINE]${NC} $message"
}

# Error handling
handle_error() {
    local error_msg="$1"
    log_action "ERROR: $error_msg"
    echo -e "${RED}ERROR: $error_msg${NC}" >&2
    exit 1
}

# Asset classification based on MANIFEST rules
classify_asset() {
    local asset_path="$1"
    local asset_name=$(basename "$asset_path")

    # Universal assets - distribute to ALL domains
    if [[ "$asset_name" == "universal-"* ]] || [[ "$asset_name" == "framework-"* ]]; then
        echo "universal"
        return
    fi

    # Domain-specific assets
    if [[ "$asset_name" == "deep-research-"* ]]; then
        echo "deep-research"
        return
    fi

    if [[ "$asset_name" == "claude-projects-"* ]] || [[ "$asset_name" == "*-builder-"* ]]; then
        echo "claude-projects-development"
        return
    fi

    if [[ "$asset_name" == "lean-canvas-"* ]]; then
        echo "lean-canvas"
        return
    fi

    # Default to private (no distribution)
    echo "private"
}

# Get target domains for asset
get_target_domains() {
    local classification="$1"

    case "$classification" in
        "universal")
            # All domains
            find "$PROJECTS_DIR" -maxdepth 1 -type d -name "*" -not -name ".*" | while read domain_dir; do
                basename "$domain_dir"
            done
            ;;
        "deep-research"|"lean-canvas"|"claude-projects-development")
            # Specific domain only
            echo "$classification"
            ;;
        "private")
            # No distribution
            ;;
        *)
            log_action "Unknown classification: $classification"
            ;;
    esac
}

# Validate asset before distribution
validate_asset() {
    local asset_path="$1"

    # Check if file exists
    if [[ ! -f "$asset_path" ]]; then
        return 1
    fi

    # Check file size (framework standard: <500 lines)
    local line_count=$(wc -l < "$asset_path")
    if [[ $line_count -gt 500 ]]; then
        log_action "WARNING: Asset $asset_path exceeds 500 lines ($line_count)"
        return 2  # Warning, but proceed
    fi

    # Basic syntax check for shell scripts
    if [[ "$asset_path" == *.sh ]]; then
        if ! bash -n "$asset_path" 2>/dev/null; then
            log_action "ERROR: Syntax error in $asset_path"
            return 1
        fi
    fi

    return 0
}

# Update distribution state
update_state() {
    local asset_path="$1"
    local status="$2"
    local targets="$3"

    local asset_name=$(basename "$asset_path")
    local timestamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    local modified_time=$(stat -f "%Sm" -t "%Y-%m-%dT%H:%M:%SZ" "$asset_path" 2>/dev/null || echo "$timestamp")

    # Create state file if it doesn't exist
    if [[ ! -f "$STATE_FILE" ]]; then
        echo '{"last_distribution":"","assets":{}}' > "$STATE_FILE"
    fi

    # Update using simple text manipulation (avoiding jq dependency)
    local temp_file=$(mktemp)
    cat > "$temp_file" << EOF
{
  "last_distribution": "$timestamp",
  "assets": {
    "$asset_name": {
      "last_modified": "$modified_time",
      "last_distributed": "$timestamp",
      "targets": [$targets],
      "status": "$status"
    }
  }
}
EOF

    mv "$temp_file" "$STATE_FILE"
}

# Execute distribution using existing scripts
execute_distribution() {
    local asset_path="$1"
    local classification="$2"

    local success=true
    local distributed_targets=""

    case "$classification" in
        "universal")
            log_action "Distributing universal asset: $(basename "$asset_path")"

            # Use existing framework distribution script
            if [[ -x "$SCRIPTS_DIR/distribute-framework-agents.sh" ]] && [[ "$asset_path" == *"/agents/"* ]]; then
                if "$SCRIPTS_DIR/distribute-framework-agents.sh" >> "$LOG_FILE" 2>&1; then
                    log_action "Successfully distributed framework agents"
                    distributed_targets="\"all-domains\""
                else
                    log_action "Failed to distribute framework agents"
                    success=false
                fi
            fi

            # Use existing hub distribution script
            if [[ -x "$REPO_ROOT/projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh" ]]; then
                if "$REPO_ROOT/projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh" >> "$LOG_FILE" 2>&1; then
                    log_action "Successfully distributed to hub"
                    distributed_targets="\"hub\",\"all-domains\""
                else
                    log_action "Failed to distribute to hub"
                    success=false
                fi
            fi
            ;;

        "deep-research"|"lean-canvas"|"claude-projects-development")
            log_action "Distributing domain-specific asset: $(basename "$asset_path") -> $classification"

            # Domain-specific distribution logic
            local target_dir="$PROJECTS_DIR/$classification/.claude"
            if [[ -d "$target_dir" ]]; then
                local asset_type=""
                case "$asset_path" in
                    *"/agents/"*) asset_type="agents" ;;
                    *"/hooks/"*) asset_type="hooks" ;;
                    *"/output-styles/"*) asset_type="output-styles" ;;
                    *"/commands/"*) asset_type="commands" ;;
                esac

                if [[ -n "$asset_type" ]]; then
                    mkdir -p "$target_dir/$asset_type"
                    if cp "$asset_path" "$target_dir/$asset_type/"; then
                        log_action "Successfully copied to $classification/$asset_type/"
                        distributed_targets="\"$classification\""
                    else
                        log_action "Failed to copy to $classification/$asset_type/"
                        success=false
                    fi
                fi
            fi
            ;;

        "private")
            log_action "Private asset, no distribution: $(basename "$asset_path")"
            distributed_targets=""
            ;;
    esac

    # Update state
    local status="success"
    if [[ "$success" != true ]]; then
        status="failed"
    fi

    update_state "$asset_path" "$status" "$distributed_targets"

    return $([ "$success" = true ] && echo 0 || echo 1)
}

# Main distribution function
distribute_asset() {
    local asset_path="$1"
    local mode="${2:-auto}"

    log_action "Starting distribution for: $asset_path (mode: $mode)"

    # Validate asset
    if ! validate_asset "$asset_path"; then
        handle_error "Asset validation failed: $asset_path"
    fi

    # Classify asset
    local classification=$(classify_asset "$asset_path")
    log_action "Asset classification: $classification"

    # Skip if private
    if [[ "$classification" == "private" ]]; then
        log_action "Skipping private asset"
        return 0
    fi

    # Execute distribution
    if execute_distribution "$asset_path" "$classification"; then
        log_action "Distribution completed successfully"
        return 0
    else
        log_action "Distribution completed with errors"
        return 1
    fi
}

# Command line interface
main() {
    # Check for single-repo mode
    if [[ -f "$CONFIG_FILE" ]]; then
        local repo_mode=$(grep '"mode"' "$CONFIG_FILE" | cut -d'"' -f4)
        local enabled=$(grep '"enabled"' "$CONFIG_FILE" | cut -d':' -f2 | tr -d ' ,"')

        if [[ "$repo_mode" == "single-repo" ]] || [[ "$enabled" == "false" ]]; then
            echo -e "${GREEN}📦 Distribution Engine: Single-repo mode active${NC}"
            echo -e "${YELLOW}   All assets remain in current repository${NC}"
            echo -e "${BLUE}   Distribution skipped (preserved for future use)${NC}"
            exit 0
        fi
    fi

    local asset_path=""
    local mode="auto"

    while [[ $# -gt 0 ]]; do
        case $1 in
            --asset)
                asset_path="$2"
                shift 2
                ;;
            --mode)
                mode="$2"
                shift 2
                ;;
            --help)
                echo "Distribution Engine - Framework Asset Distribution"
                echo ""
                echo "Usage: $0 --asset <path> [--mode <auto|manual>]"
                echo ""
                echo "Options:"
                echo "  --asset <path>    Path to asset to distribute"
                echo "  --mode <mode>     Distribution mode (auto|manual)"
                echo "  --help            Show this help"
                exit 0
                ;;
            *)
                handle_error "Unknown option: $1"
                ;;
        esac
    done

    if [[ -z "$asset_path" ]]; then
        handle_error "Asset path is required. Use --asset <path>"
    fi

    distribute_asset "$asset_path" "$mode"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi