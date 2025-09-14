#!/bin/bash
# post-write-trigger-docs-update.sh
# Automatically trigger documentation updates when key files change

set -euo pipefail

# Hook configuration
HOOK_NAME="post-write-trigger-docs-update"
SIGNAL_DIR="/tmp/claude-docs-signals"

# Create signal directory if it doesn't exist
mkdir -p "$SIGNAL_DIR"

# Get file path from environment
FILE_PATH="${FILE_PATH:-}"
TOOL_NAME="${TOOL_NAME:-}"

# Log hook execution
echo "[$HOOK_NAME] Triggered for file: $FILE_PATH" >&2

# Exit if no file path provided
if [[ -z "$FILE_PATH" ]]; then
    echo "[$HOOK_NAME] No FILE_PATH provided, skipping" >&2
    exit 0
fi

# Documentation trigger patterns
should_trigger_docs_update() {
    local file_path="$1"
    
    # Framework component updates
    if [[ "$file_path" =~ \.claude/agents/ ]]; then
        return 0  # Agent updates need API documentation
    fi
    
    if [[ "$file_path" =~ \.claude/output-styles/ ]]; then
        return 0  # Output styles need user documentation
    fi
    
    if [[ "$file_path" =~ \.claude/commands/ ]]; then
        return 0  # Commands need reference documentation
    fi
    
    # Architecture changes
    if [[ "$file_path" =~ projects/claude-projects-development/.*01-architecture/ ]]; then
        return 0  # Architecture changes need documentation updates
    fi
    
    # Sprint completions
    if [[ "$file_path" =~ projects/claude-projects-development/.*05-sprints/.*retrospective ]]; then
        return 0  # Sprint retrospectives update methodology docs
    fi
    
    # README changes
    if [[ "$file_path" =~ README\.md$ ]]; then
        return 0  # README changes may need documentation sync
    fi
    
    return 1  # No documentation update needed
}

# Detect repository type for appropriate command
detect_repository_type() {
    if [[ -d "projects/claude-projects-development" ]]; then
        echo "development"
    elif [[ -d "docs" && -d ".claude/output-styles" ]]; then
        echo "framework"
    elif [[ -d "projects" && ! -d "projects/claude-projects-development" ]]; then
        echo "user_workspace"
    else
        echo "unknown"
    fi
}

# Generate command trigger based on repository type and file
generate_docs_command() {
    local file_path="$1"
    local repo_type="$2"
    
    # Architecture or methodology changes
    if [[ "$file_path" =~ 01-architecture/ || "$file_path" =~ methodology ]]; then
        if [[ "$repo_type" == "development" ]]; then
            echo "docs:development --section=architecture --update"
        else
            echo "docs:framework --section=api --architecture-update"
        fi
        return
    fi
    
    # Agent updates
    if [[ "$file_path" =~ \.claude/agents/ ]]; then
        echo "docs:framework --section=components --api-update"
        return
    fi
    
    # Output style updates
    if [[ "$file_path" =~ \.claude/output-styles/ ]]; then
        echo "docs:framework --section=components --styles-update"
        return
    fi
    
    # Command updates
    if [[ "$file_path" =~ \.claude/commands/ ]]; then
        echo "docs:framework --section=api --commands-update"
        return
    fi
    
    # Sprint retrospectives
    if [[ "$file_path" =~ retrospective ]]; then
        echo "docs:development --section=methodology --sprint-update"
        return
    fi
    
    # Default: full update for repository type
    case "$repo_type" in
        "development")
            echo "docs:development --update"
            ;;
        "framework")
            echo "docs:framework --update"
            ;;
        "user_workspace")
            echo "workspace:init --refresh"
            ;;
        *)
            echo ""
            ;;
    esac
}

# Main execution
main() {
    # Check if documentation update is needed
    if ! should_trigger_docs_update "$FILE_PATH"; then
        echo "[$HOOK_NAME] File does not require documentation update: $FILE_PATH" >&2
        exit 0
    fi
    
    # Detect repository type
    REPO_TYPE=$(detect_repository_type)
    echo "[$HOOK_NAME] Detected repository type: $REPO_TYPE" >&2
    
    # Generate appropriate command
    DOCS_COMMAND=$(generate_docs_command "$FILE_PATH" "$REPO_TYPE")
    
    if [[ -z "$DOCS_COMMAND" ]]; then
        echo "[$HOOK_NAME] No documentation command generated for file: $FILE_PATH" >&2
        exit 0
    fi
    
    echo "[$HOOK_NAME] Generated command: $DOCS_COMMAND" >&2
    
    # Create command trigger signal (Hook-to-Command Bridge Pattern)
    TRIGGER_FILE="$SIGNAL_DIR/docs-update-$(date +%s).json"
    cat > "$TRIGGER_FILE" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "trigger_file": "$FILE_PATH",
  "repository_type": "$REPO_TYPE",
  "command": "$DOCS_COMMAND",
  "reason": "Automatic documentation update triggered by file change"
}
EOF
    
    echo "[$HOOK_NAME] Created command trigger: $TRIGGER_FILE" >&2
    echo "[$HOOK_NAME] Documentation update command ready for execution" >&2
    
    # Optional: Execute command immediately if in development mode
    if [[ "${CLAUDE_AUTO_DOCS:-false}" == "true" ]]; then
        echo "[$HOOK_NAME] Auto-executing documentation command..." >&2
        # This would execute the command directly, but we'll keep it as signal for safety
        echo "[$HOOK_NAME] Command ready in: $TRIGGER_FILE" >&2
    fi
}

# Execute main function
main "$@"