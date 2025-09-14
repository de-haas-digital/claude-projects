#!/bin/bash
# post-architecture-docs-sync.sh  
# Specialized hook for architecture changes that need cross-repository documentation sync

set -euo pipefail

HOOK_NAME="post-architecture-docs-sync"
SIGNAL_DIR="/tmp/claude-docs-signals"
FILE_PATH="${FILE_PATH:-}"

# Create signal directory
mkdir -p "$SIGNAL_DIR"

# Log hook execution
echo "[$HOOK_NAME] Architecture documentation sync triggered for: $FILE_PATH" >&2

# Check if this is an architecture file
is_architecture_file() {
    local file_path="$1"
    
    # Architecture decision records
    if [[ "$file_path" =~ adr-.*\.md$ ]]; then
        return 0
    fi
    
    # Architecture documentation
    if [[ "$file_path" =~ 01-architecture/ ]]; then
        return 0
    fi
    
    # Sprint architecture documentation  
    if [[ "$file_path" =~ architecture.*\.md$ ]]; then
        return 0
    fi
    
    # System architecture changes
    if [[ "$file_path" =~ system.*architecture ]]; then
        return 0
    fi
    
    return 1
}

# Determine what documentation needs updating
determine_sync_scope() {
    local file_path="$1"
    
    # ADR changes need both repositories updated
    if [[ "$file_path" =~ adr-.*\.md$ ]]; then
        echo "both_repositories"
        return
    fi
    
    # Sprint architecture affects both
    if [[ "$file_path" =~ sprint.*architecture ]]; then
        echo "both_repositories" 
        return
    fi
    
    # Internal architecture stays in development
    if [[ "$file_path" =~ projects/claude-projects-development/ ]]; then
        echo "development_only"
        return
    fi
    
    # Default: development repository
    echo "development_primary"
}

# Create documentation sync commands
create_sync_commands() {
    local sync_scope="$1"
    local file_path="$2"
    local timestamp="$(date +%s)"
    
    case "$sync_scope" in
        "both_repositories")
            # Update both repositories
            cat > "$SIGNAL_DIR/docs-sync-dev-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "trigger_file": "$file_path",
  "repository_target": "development",
  "command": "docs:development --section=architecture --adr-sync",
  "reason": "Architecture change requires development documentation sync",
  "priority": "high"
}
EOF

            cat > "$SIGNAL_DIR/docs-sync-framework-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME", 
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "trigger_file": "$file_path",
  "repository_target": "framework",
  "command": "docs:framework --section=api --architecture-update",
  "reason": "Architecture change affects public API documentation",
  "priority": "medium"
}
EOF
            echo "Created sync commands for both repositories"
            ;;
            
        "development_only")
            cat > "$SIGNAL_DIR/docs-sync-dev-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "trigger_file": "$file_path", 
  "repository_target": "development",
  "command": "docs:development --section=architecture --internal-update",
  "reason": "Internal architecture documentation update",
  "priority": "high"
}
EOF
            echo "Created sync command for development repository"
            ;;
            
        "development_primary")
            cat > "$SIGNAL_DIR/docs-sync-dev-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "trigger_file": "$file_path",
  "repository_target": "development", 
  "command": "docs:development --section=architecture --update",
  "reason": "Architecture documentation update in development repository",
  "priority": "medium"
}
EOF
            echo "Created primary sync command for development repository"
            ;;
    esac
}

# Main execution
main() {
    if [[ -z "$FILE_PATH" ]]; then
        echo "[$HOOK_NAME] No FILE_PATH provided, skipping" >&2
        exit 0
    fi
    
    # Check if this requires architecture documentation sync
    if ! is_architecture_file "$FILE_PATH"; then
        echo "[$HOOK_NAME] File is not architecture-related, skipping: $FILE_PATH" >&2
        exit 0
    fi
    
    # Determine sync scope
    SYNC_SCOPE=$(determine_sync_scope "$FILE_PATH")
    echo "[$HOOK_NAME] Architecture sync scope: $SYNC_SCOPE" >&2
    
    # Create appropriate sync commands
    create_sync_commands "$SYNC_SCOPE" "$FILE_PATH"
    
    echo "[$HOOK_NAME] Architecture documentation sync commands created" >&2
    echo "[$HOOK_NAME] Commands available in: $SIGNAL_DIR/" >&2
    
    # Log important architecture changes
    if [[ "$SYNC_SCOPE" == "both_repositories" ]]; then
        echo "[$HOOK_NAME] IMPORTANT: Architecture change affects both repositories" >&2
        echo "[$HOOK_NAME] Review public API impact before deployment" >&2
    fi
}

# Execute main function
main "$@"