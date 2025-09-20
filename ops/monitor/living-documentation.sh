#!/bin/bash

# Living Documentation Automation System
# Main orchestrator for self-updating documentation

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="${SCRIPT_DIR}/lib"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
LOG_DIR="${PROJECT_ROOT}/.living-docs/logs"
CONFIG_FILE="${PROJECT_ROOT}/.living-docs/config.json"
LOCK_FILE="${PROJECT_ROOT}/.living-docs/living-docs.lock"

# Source library functions
source "${LIB_DIR}/change-detector.sh"
source "${LIB_DIR}/auto-updater.sh"
source "${LIB_DIR}/version-tracker.sh"
source "${LIB_DIR}/rollback-manager.sh"

# Logging
setup_logging() {
    mkdir -p "${LOG_DIR}"
    exec 1> >(tee -a "${LOG_DIR}/living-docs-$(date +%Y%m%d).log")
    exec 2> >(tee -a "${LOG_DIR}/living-docs-$(date +%Y%m%d).log" >&2)
}

# Lock management
acquire_lock() {
    if [[ -f "${LOCK_FILE}" ]]; then
        local lock_pid
        lock_pid=$(cat "${LOCK_FILE}")
        if kill -0 "${lock_pid}" 2>/dev/null; then
            echo "Living documentation is already running (PID: ${lock_pid})"
            exit 1
        else
            echo "Removing stale lock file"
            rm -f "${LOCK_FILE}"
        fi
    fi
    echo $$ > "${LOCK_FILE}"
    trap 'rm -f "${LOCK_FILE}"; exit' INT TERM EXIT
}

# Configuration management
load_config() {
    if [[ ! -f "${CONFIG_FILE}" ]]; then
        create_default_config
    fi
    
    # Read configuration values
    MONITOR_PATHS=$(jq -r '.monitor_paths[]' "${CONFIG_FILE}" 2>/dev/null || echo ".")
    DOC_PATHS=$(jq -r '.doc_paths[]' "${CONFIG_FILE}" 2>/dev/null || echo "docs/")
    UPDATE_INTERVAL=$(jq -r '.update_interval // 300' "${CONFIG_FILE}")
    BACKUP_RETENTION=$(jq -r '.backup_retention // 10' "${CONFIG_FILE}")
    AUTO_COMMIT=$(jq -r '.auto_commit // false' "${CONFIG_FILE}")
    
    export MONITOR_PATHS DOC_PATHS UPDATE_INTERVAL BACKUP_RETENTION AUTO_COMMIT
}

create_default_config() {
    mkdir -p "$(dirname "${CONFIG_FILE}")"
    cat > "${CONFIG_FILE}" << 'EOF'
{
  "monitor_paths": [
    ".",
    "!.git",
    "!node_modules",
    "!.living-docs"
  ],
  "doc_paths": [
    "docs/",
    "README.md",
    "CLAUDE.md"
  ],
  "update_interval": 300,
  "backup_retention": 10,
  "auto_commit": false,
  "triggers": {
    "api_changes": true,
    "config_changes": true,
    "new_features": true,
    "dependency_updates": true
  },
  "update_rules": [
    {
      "pattern": "*.ts",
      "docs": ["docs/api/"],
      "action": "regenerate_api_docs"
    },
    {
      "pattern": "package.json",
      "docs": ["docs/guides/setup.md"],
      "action": "update_dependencies"
    },
    {
      "pattern": "CLAUDE.md",
      "docs": ["docs/architecture/"],
      "action": "update_architecture_docs"
    }
  ]
}
EOF
    echo "Created default configuration at ${CONFIG_FILE}"
}

# Main execution modes
run_continuous() {
    echo "Starting living documentation in continuous mode..."
    echo "Monitor paths: ${MONITOR_PATHS}"
    echo "Documentation paths: ${DOC_PATHS}"
    echo "Update interval: ${UPDATE_INTERVAL} seconds"
    
    # Initial scan
    echo "Performing initial documentation scan..."
    run_single_check
    
    # Continuous monitoring
    while true; do
        sleep "${UPDATE_INTERVAL}"
        run_single_check
    done
}

run_single_check() {
    local start_time
    start_time=$(date +%s)
    
    echo "=== Living Documentation Check - $(date) ==="
    
    # Detect changes
    echo "Detecting changes..."
    local changes
    changes=$(detect_changes)
    
    if [[ -n "${changes}" ]]; then
        echo "Changes detected:"
        echo "${changes}"
        
        # Create backup before updates
        echo "Creating documentation backup..."
        create_backup
        
        # Process updates
        echo "Processing documentation updates..."
        process_updates "${changes}"
        
        # Update version tracking
        echo "Updating version tracking..."
        track_version_update "${changes}"
        
        # Auto-commit if enabled
        if [[ "${AUTO_COMMIT}" == "true" ]]; then
            echo "Auto-committing documentation updates..."
            auto_commit_changes
        fi
        
        echo "Documentation updated successfully"
    else
        echo "No changes detected"
    fi
    
    local end_time
    end_time=$(date +%s)
    echo "Check completed in $((end_time - start_time)) seconds"
    echo ""
}

run_manual_update() {
    echo "Running manual documentation update..."
    
    # Force update all documentation
    echo "Creating backup..."
    create_backup
    
    echo "Forcing documentation regeneration..."
    force_update_all
    
    echo "Updating version tracking..."
    track_manual_update
    
    echo "Manual update completed"
}

run_rollback() {
    local version="${1:-}"
    
    if [[ -z "${version}" ]]; then
        echo "Available backup versions:"
        list_backup_versions
        read -p "Enter version to rollback to: " version
    fi
    
    echo "Rolling back documentation to version ${version}..."
    perform_rollback "${version}"
    echo "Rollback completed"
}

show_status() {
    echo "=== Living Documentation Status ==="
    echo "Project: ${PROJECT_ROOT}"
    echo "Configuration: ${CONFIG_FILE}"
    echo "Logs: ${LOG_DIR}"
    echo ""
    
    echo "Current version:"
    get_current_version
    echo ""
    
    echo "Recent changes:"
    get_recent_changes | head -10
    echo ""
    
    echo "Documentation health:"
    check_documentation_health
}

auto_commit_changes() {
    if git status --porcelain | grep -q "docs/\|README.md\|CLAUDE.md"; then
        git add docs/ README.md CLAUDE.md 2>/dev/null || true
        git commit -m "docs: automated documentation update

Generated by living-documentation system
- Updated: $(date)
- Changes detected and processed automatically" || true
    fi
}

# Help and usage
show_help() {
    cat << 'EOF'
Living Documentation Automation System

USAGE:
    living-documentation.sh [COMMAND] [OPTIONS]

COMMANDS:
    run                 Start continuous documentation monitoring (default)
    check               Run single documentation check
    update              Force manual documentation update
    rollback [VERSION]  Rollback documentation to specific version
    status              Show current system status
    config              Show/edit configuration
    logs                Show recent logs
    help                Show this help message

OPTIONS:
    --config FILE       Use custom configuration file
    --interval SECONDS  Set update interval for continuous mode
    --no-backup         Skip backup creation
    --dry-run           Show what would be updated without making changes

EXAMPLES:
    # Start continuous monitoring
    ./living-documentation.sh run

    # Run single check
    ./living-documentation.sh check

    # Force update all documentation
    ./living-documentation.sh update

    # Rollback to previous version
    ./living-documentation.sh rollback

    # Show status
    ./living-documentation.sh status

CONFIGURATION:
    Configuration file: .living-docs/config.json
    Logs directory: .living-docs/logs/
    Backups directory: .living-docs/backups/

EOF
}

# Main execution
main() {
    local command="${1:-run}"
    shift || true
    
    # Parse options
    while [[ $# -gt 0 ]]; do
        case $1 in
            --config)
                CONFIG_FILE="$2"
                shift 2
                ;;
            --interval)
                UPDATE_INTERVAL="$2"
                shift 2
                ;;
            --no-backup)
                export NO_BACKUP=true
                shift
                ;;
            --dry-run)
                export DRY_RUN=true
                shift
                ;;
            --help)
                show_help
                exit 0
                ;;
            *)
                echo "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
    
    # Setup
    setup_logging
    acquire_lock
    load_config
    
    # Execute command
    case "${command}" in
        run|start)
            run_continuous
            ;;
        check)
            run_single_check
            ;;
        update|force)
            run_manual_update
            ;;
        rollback)
            run_rollback "$@"
            ;;
        status)
            show_status
            ;;
        config)
            echo "Configuration file: ${CONFIG_FILE}"
            if command -v jq >/dev/null 2>&1; then
                jq . "${CONFIG_FILE}"
            else
                cat "${CONFIG_FILE}"
            fi
            ;;
        logs)
            tail -f "${LOG_DIR}/living-docs-$(date +%Y%m%d).log" 2>/dev/null || echo "No logs found"
            ;;
        help|--help|-h)
            show_help
            ;;
        *)
            echo "Unknown command: ${command}"
            show_help
            exit 1
            ;;
    esac
}

# Execute if run directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi