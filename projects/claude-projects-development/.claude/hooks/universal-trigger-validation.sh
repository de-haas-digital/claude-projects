#!/bin/bash
# post-universal-validation-trigger.sh
# Classification: Framework Quality
# Event: PostToolUse
# Purpose: Universal validation trigger for critical framework components
# Exit codes: 0=success (non-blocking, signals only)

set -e

# Environment variables from Claude Code
FILE_PATH="${FILE_PATH:-}"
TOOL_NAME="${TOOL_NAME:-}"
TOOL_PARAMETERS="${TOOL_PARAMETERS:-}"

# Only process if we have a file path
if [[ -z "$FILE_PATH" ]]; then
    exit 0
fi

# Create signals directory if it doesn't exist
mkdir -p /tmp/claude-validation-signals

# Function to create validation signal
create_validation_signal() {
    local file_path="$1"
    local component_type="$2"
    local timestamp="$3"

    # Check for duplicate signals within 5 seconds (using file modification time)
    local base_filename=$(basename "$file_path")
    local cutoff_time=$((timestamp - 5))

    # Look for existing signal files for this component
    local existing_signals=$(find /tmp/claude-validation-signals -name "${base_filename}-*.json" -type f 2>/dev/null || true)

    if [[ -n "$existing_signals" ]]; then
        # Check if any existing signal is newer than cutoff
        for signal_file in $existing_signals; do
            if [[ -f "$signal_file" ]]; then
                local signal_timestamp=$(stat -f %m "$signal_file" 2>/dev/null || echo 0)
                if [[ $signal_timestamp -gt $cutoff_time ]]; then
                    echo "⚠️ Duplicate signal suppressed for $file_path (within 5 seconds)"
                    exit 0
                fi
            fi
        done
    fi

    # Create unique signal file with nanosecond precision
    local nano_timestamp=$(date +%s%N 2>/dev/null || echo "${timestamp}$(date +%f)")
    local signal_file="/tmp/claude-validation-signals/${base_filename}-${nano_timestamp}.json"

    # Create validation signal
    cat > "$signal_file" << EOF
{
  "timestamp": "$timestamp",
  "nano_timestamp": "$nano_timestamp",
  "file_path": "$file_path",
  "component_type": "$component_type",
  "tool_name": "$TOOL_NAME",
  "validation_required": true,
  "signal_type": "framework_component_modified"
}
EOF

    echo "✅ Created validation signal: $(basename "$signal_file")"
    echo "   Component: $component_type"
    echo "   File: $(basename "$file_path")"
}

# Get current timestamp
TIMESTAMP=$(date +%s)

# Check if file is a critical framework component
case "$FILE_PATH" in
    *".claude/agents/"*.md)
        echo "🤖 Subagent modified: $(basename "$FILE_PATH")"
        create_validation_signal "$FILE_PATH" "subagent" "$TIMESTAMP"
        ;;

    *".claude/output-styles/"*.md)
        echo "🎯 Output-style modified: $(basename "$FILE_PATH")"
        create_validation_signal "$FILE_PATH" "output-style" "$TIMESTAMP"
        ;;

    *".claude/hooks/"*.sh)
        echo "🪝 Hook modified: $(basename "$FILE_PATH")"
        create_validation_signal "$FILE_PATH" "hook" "$TIMESTAMP"
        ;;

    *".claude/commands/"*.md)
        echo "⚡ Command modified: $(basename "$FILE_PATH")"
        create_validation_signal "$FILE_PATH" "command" "$TIMESTAMP"
        ;;

    *".claude/settings.json")
        echo "⚙️ Settings configuration modified"
        create_validation_signal "$FILE_PATH" "configuration" "$TIMESTAMP"
        ;;

    *)
        # Not a critical framework component - no validation needed
        exit 0
        ;;
esac

# Clean up old signal files (older than 1 hour)
find /tmp/claude-validation-signals -name "*.json" -type f -mmin +60 -delete 2>/dev/null || true

echo "📋 Validation signal created successfully"
exit 0