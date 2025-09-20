#!/bin/bash
# universal-auto-distribute.sh
# Automatically distributes framework components to appropriate domains
# Triggers on: Write/Edit operations on framework components

set -e

# Check if we're modifying a framework component
MODIFIED_FILE="${1:-$PWD}"

# Skip if in 99-research directory (user content)
if [[ "$MODIFIED_FILE" == *"/99-research/"* ]]; then
    exit 0
fi

# Detect component type from path
COMPONENT_TYPE=""
if [[ "$MODIFIED_FILE" == *"/.claude/agents/"* ]]; then
    COMPONENT_TYPE="agent"
elif [[ "$MODIFIED_FILE" == *"/.claude/hooks/"* ]]; then
    COMPONENT_TYPE="hook"
elif [[ "$MODIFIED_FILE" == *"/.claude/output-styles/"* ]]; then
    COMPONENT_TYPE="output-style"
elif [[ "$MODIFIED_FILE" == *"/.claude/commands/"* ]]; then
    COMPONENT_TYPE="command"
fi

# Skip if not a framework component
if [ -z "$COMPONENT_TYPE" ]; then
    exit 0
fi

# Find distribution engine
DIST_ENGINE="/Users/stephan/GitHub/claude-projects/.claude/scripts/distribution-engine.sh"
if [ ! -f "$DIST_ENGINE" ]; then
    # Distribution engine not available yet
    exit 0
fi

# Get component filename
COMPONENT_FILE=$(basename "$MODIFIED_FILE")

# Extract domain from filename or manifest
DOMAIN=""
case "$COMPONENT_TYPE" in
    agent|hook|output-style)
        # Try to extract domain from filename (e.g., deep-research-validator.md)
        if [[ "$COMPONENT_FILE" == deep-research-* ]]; then
            DOMAIN="deep-research"
        elif [[ "$COMPONENT_FILE" == claude-projects-* ]]; then
            DOMAIN="claude-projects-development"
        elif [[ "$COMPONENT_FILE" == framework-* ]]; then
            DOMAIN="framework"
        elif [[ "$COMPONENT_FILE" == universal-* ]]; then
            DOMAIN="universal"
        fi
        ;;
    command)
        # Commands are typically in subdirectories by domain
        PARENT_DIR=$(basename $(dirname "$MODIFIED_FILE"))
        if [[ "$PARENT_DIR" != "commands" ]]; then
            DOMAIN="$PARENT_DIR"
        fi
        ;;
esac

# Skip if domain couldn't be determined
if [ -z "$DOMAIN" ]; then
    exit 0
fi

# Check if this is a development context
if [[ "$PWD" == *"/claude-projects-development"* ]]; then
    # In development context - trigger distribution
    echo "🔄 Auto-distributing $COMPONENT_TYPE to $DOMAIN domain..."

    # Create distribution state file
    STATE_FILE="/tmp/claude-distribution-state/auto-dist-$(date +%s).json"
    mkdir -p $(dirname "$STATE_FILE")

    cat > "$STATE_FILE" << EOF
{
    "trigger": "universal-auto-distribute",
    "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
    "component": {
        "type": "$COMPONENT_TYPE",
        "file": "$COMPONENT_FILE",
        "path": "$MODIFIED_FILE",
        "domain": "$DOMAIN"
    },
    "action": "distribute"
}
EOF

    # Execute distribution in background
    (
        sleep 2  # Brief delay to allow current operation to complete
        bash "$DIST_ENGINE" distribute "$COMPONENT_TYPE" "$MODIFIED_FILE" "$DOMAIN" 2>/dev/null
    ) &

    echo "✅ Distribution scheduled for $COMPONENT_FILE → $DOMAIN"
fi

exit 0