#!/bin/bash

# GitHub Issue Synchronization Script
# Purpose: Automate bidirectional synchronization between GitHub Issues and local sprint backlogs
# Usage: ./sync-issues.sh [direction] [sprint-path] [options]

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
GITHUB_AGENT="github-issue-sync"
ORCHESTRATOR_AGENT="github-orchestrator"

# Default values
DIRECTION="${1:-bidirectional}"
SPRINT_PATH="${2:-}"
DRY_RUN="${3:-false}"
VERBOSE="${4:-false}"

# Logging setup
LOG_DIR="$PROJECT_ROOT/logs/github"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/sync-issues-$(date +%Y%m%d-%H%M%S).log"

log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

error() {
    log "ERROR" "$*"
    exit 1
}

info() {
    log "INFO" "$*"
}

debug() {
    if [[ "$VERBOSE" == "true" ]]; then
        log "DEBUG" "$*"
    fi
}

# Function to detect current sprint path if not provided
detect_sprint_path() {
    if [[ -z "$SPRINT_PATH" ]]; then
        local current_sprint_dir="$PROJECT_ROOT/projects/cpd/claude-projects-mvp/sprints"
        if [[ -d "$current_sprint_dir" ]]; then
            # Find the latest sprint directory
            SPRINT_PATH=$(find "$current_sprint_dir" -name "sprint-*" -type d | sort -V | tail -1)
            if [[ -n "$SPRINT_PATH" ]]; then
                info "Auto-detected sprint path: $SPRINT_PATH"
            else
                error "No sprint directories found in $current_sprint_dir"
            fi
        else
            error "Sprint directory not found: $current_sprint_dir"
        fi
    fi
    
    if [[ ! -d "$SPRINT_PATH" ]]; then
        error "Sprint path does not exist: $SPRINT_PATH"
    fi
}

# Function to validate GitHub connectivity
validate_github_connectivity() {
    info "Validating GitHub connectivity..."
    
    # Test MCP GitHub server connectivity
    if command -v claude >/dev/null 2>&1; then
        debug "Testing MCP GitHub server via Claude Code..."
        if claude test-mcp-connection github >/dev/null 2>&1; then
            info "MCP GitHub server connection: OK"
            return 0
        else
            log "WARN" "MCP GitHub server connection failed, checking GitHub CLI fallback..."
        fi
    fi
    
    # Test GitHub CLI as fallback
    if command -v gh >/dev/null 2>&1; then
        debug "Testing GitHub CLI authentication..."
        if gh auth status >/dev/null 2>&1; then
            info "GitHub CLI authentication: OK"
            return 0
        else
            error "GitHub CLI authentication failed. Please run: gh auth login"
        fi
    else
        error "Neither MCP GitHub server nor GitHub CLI available. Please install and configure GitHub access."
    fi
}

# Function to backup current state
backup_state() {
    local backup_dir="$SPRINT_PATH/github/backups"
    mkdir -p "$backup_dir"
    
    local backup_timestamp=$(date +%Y%m%d-%H%M%S)
    local backup_file="$backup_dir/pre-sync-backup-$backup_timestamp.tar.gz"
    
    info "Creating backup before synchronization..."
    debug "Backup location: $backup_file"
    
    # Backup BACKLOG.md and github/ directory
    tar -czf "$backup_file" -C "$SPRINT_PATH" BACKLOG.md github/ 2>/dev/null || {
        log "WARN" "Backup creation failed, but continuing with sync..."
    }
    
    # Keep only last 10 backups
    find "$backup_dir" -name "pre-sync-backup-*.tar.gz" -type f | sort | head -n -10 | xargs -r rm
}

# Function to prepare sync environment
prepare_sync_environment() {
    local github_dir="$SPRINT_PATH/github"
    mkdir -p "$github_dir"
    
    # Initialize sync tracking files if they don't exist
    local sync_log="$github_dir/sync-log.json"
    local conflicts="$github_dir/conflicts.json"
    local mapping="$github_dir/mapping.json"
    local last_sync="$github_dir/last-sync.json"
    
    [[ ! -f "$sync_log" ]] && echo '{"sync_history": []}' > "$sync_log"
    [[ ! -f "$conflicts" ]] && echo '{"unresolved_conflicts": []}' > "$conflicts"
    [[ ! -f "$mapping" ]] && echo '{"github_to_local": {}, "local_to_github": {}}' > "$mapping"
    [[ ! -f "$last_sync" ]] && echo '{"last_sync_timestamp": null, "direction": null, "status": "never_synced"}' > "$last_sync"
    
    info "Sync environment prepared: $github_dir"
}

# Function to execute synchronization via Claude Code agent
execute_sync() {
    info "Starting $DIRECTION synchronization..."
    debug "Sprint path: $SPRINT_PATH"
    debug "Dry run: $DRY_RUN"
    
    local sync_command="Synchronize GitHub issues with local sprint backlog"
    local sync_options=""
    
    # Build sync options based on parameters
    case "$DIRECTION" in
        "import")
            sync_options="direction: GitHub to local, mode: import_only"
            ;;
        "export")
            sync_options="direction: local to GitHub, mode: export_only"
            ;;
        "bidirectional")
            sync_options="direction: bidirectional, mode: full_sync"
            ;;
        *)
            error "Invalid direction: $DIRECTION. Use: import, export, or bidirectional"
            ;;
    esac
    
    if [[ "$DRY_RUN" == "true" ]]; then
        sync_options="$sync_options, dry_run: true"
    fi
    
    # Execute sync via github-orchestrator (which will delegate to github-issue-sync)
    if command -v claude >/dev/null 2>&1; then
        info "Executing sync via Claude Code agents..."
        
        local sync_result
        sync_result=$(claude -a "$ORCHESTRATOR_AGENT" \
            "$sync_command. Sprint path: $SPRINT_PATH. Options: $sync_options" 2>&1) || {
                error "Synchronization failed. See log for details: $LOG_FILE"
            }
        
        debug "Sync result: $sync_result"
        
        # Parse sync results and update log
        local sync_timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
        local sync_entry="{
            \"timestamp\": \"$sync_timestamp\",
            \"direction\": \"$DIRECTION\",
            \"dry_run\": $DRY_RUN,
            \"status\": \"completed\",
            \"result_summary\": \"$sync_result\"
        }"
        
        # Update sync log
        local sync_log="$SPRINT_PATH/github/sync-log.json"
        jq ".sync_history += [$sync_entry]" "$sync_log" > "$sync_log.tmp" && mv "$sync_log.tmp" "$sync_log"
        
        # Update last sync timestamp
        local last_sync="$SPRINT_PATH/github/last-sync.json"
        jq ".last_sync_timestamp = \"$sync_timestamp\" | .direction = \"$DIRECTION\" | .status = \"completed\"" \
            "$last_sync" > "$last_sync.tmp" && mv "$last_sync.tmp" "$last_sync"
        
        info "Synchronization completed successfully"
        echo "$sync_result"
        
    else
        error "Claude Code CLI not available. Cannot execute synchronization."
    fi
}

# Function to generate sync report
generate_sync_report() {
    info "Generating synchronization report..."
    
    local report_file="$LOG_DIR/sync-report-$(date +%Y%m%d-%H%M%S).md"
    local sync_log="$SPRINT_PATH/github/sync-log.json"
    local conflicts="$SPRINT_PATH/github/conflicts.json"
    
    if command -v claude >/dev/null 2>&1; then
        # Generate report via issue-sync-reporter output style
        claude -o issue-sync-reporter \
            "Generate sync report for sprint at $SPRINT_PATH. Include latest sync results, conflicts, and recommendations." \
            > "$report_file" 2>/dev/null || {
                log "WARN" "Failed to generate detailed report via Claude Code"
            }
    fi
    
    # Fallback: basic report
    if [[ ! -f "$report_file" ]] || [[ ! -s "$report_file" ]]; then
        cat > "$report_file" << EOF
# GitHub Issue Sync Report
Generated: $(date)
Sprint Path: $SPRINT_PATH
Direction: $DIRECTION
Dry Run: $DRY_RUN

## Sync History
$(jq -r '.sync_history | length' "$sync_log" 2>/dev/null || echo "0") total synchronizations

## Current Conflicts
$(jq -r '.unresolved_conflicts | length' "$conflicts" 2>/dev/null || echo "0") unresolved conflicts

## Log File
Full details: $LOG_FILE
EOF
    fi
    
    info "Sync report generated: $report_file"
    
    # Display summary if not in dry run
    if [[ "$DRY_RUN" != "true" ]]; then
        echo
        echo "=== SYNC SUMMARY ==="
        cat "$report_file"
        echo "===================="
    fi
}

# Function to cleanup and finalize
cleanup() {
    debug "Performing cleanup..."
    
    # Compress old log files (keep last 30 days)
    find "$LOG_DIR" -name "sync-issues-*.log" -mtime +30 -exec gzip {} \;
    
    # Remove compressed logs older than 90 days
    find "$LOG_DIR" -name "sync-issues-*.log.gz" -mtime +90 -delete
    
    info "Cleanup completed"
}

# Function to display usage
usage() {
    cat << EOF
GitHub Issue Synchronization Script

USAGE:
    $0 [direction] [sprint-path] [dry-run] [verbose]

PARAMETERS:
    direction     Sync direction: import, export, or bidirectional (default: bidirectional)
    sprint-path   Path to sprint directory (default: auto-detect latest sprint)
    dry-run       Execute without making changes: true or false (default: false)
    verbose       Enable verbose logging: true or false (default: false)

EXAMPLES:
    $0                                          # Full bidirectional sync of latest sprint
    $0 import                                   # Import GitHub issues to local backlog
    $0 export /path/to/sprint-9                # Export local backlog to GitHub
    $0 bidirectional /path/to/sprint-9 true    # Dry run of full sync
    $0 bidirectional "" false true             # Full sync with verbose logging

REQUIREMENTS:
    - Claude Code CLI with MCP GitHub server OR GitHub CLI (gh)
    - github-orchestrator and github-issue-sync agents installed
    - Appropriate GitHub repository permissions
    - Sprint directory with BACKLOG.md file

ENVIRONMENT:
    LOG_DIR          Directory for log files (default: PROJECT_ROOT/logs/github)
    GITHUB_REPO      GitHub repository (detected from git remote)
    GITHUB_TOKEN     GitHub authentication token (if using direct API)

For more information, see: docs/guides/github-integration.md
EOF
}

# Main execution
main() {
    info "Starting GitHub Issue Synchronization"
    info "Parameters: direction=$DIRECTION, sprint-path=$SPRINT_PATH, dry-run=$DRY_RUN, verbose=$VERBOSE"
    
    # Handle help requests
    if [[ "$DIRECTION" == "help" ]] || [[ "$DIRECTION" == "--help" ]] || [[ "$DIRECTION" == "-h" ]]; then
        usage
        exit 0
    fi
    
    # Validate environment
    detect_sprint_path
    validate_github_connectivity
    
    # Setup and execute
    backup_state
    prepare_sync_environment
    execute_sync
    generate_sync_report
    cleanup
    
    info "GitHub Issue Synchronization completed successfully"
}

# Trap for cleanup on exit
trap cleanup EXIT

# Execute main function
main "$@"