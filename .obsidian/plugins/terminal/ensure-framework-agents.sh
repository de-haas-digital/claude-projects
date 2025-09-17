#!/bin/bash

# Function to ensure framework-level agents are available in the selected domain
# This is called by claude-terminal after domain selection

ensure_framework_agents() {
    local domain_path="$1"
    local domain_name=$(basename "$domain_path")

    # Source of framework agents (master repository)
    local FRAMEWORK_AGENTS_SOURCE="$CLAUDE_ROOT/.claude/agents"
    local TARGET_AGENTS_DIR="$domain_path/.claude/agents"

    # Colors (inherit from parent script or define)
    local GREEN=${GREEN:-'\033[0;32m'}
    local YELLOW=${YELLOW:-'\033[1;33m'}
    local NC=${NC:-'\033[0m'}

    # Ensure target directory exists
    mkdir -p "$TARGET_AGENTS_DIR"

    # Find and copy framework-level agents
    local copied=0
    for agent in "$FRAMEWORK_AGENTS_SOURCE"/framework-*.md; do
        if [ -f "$agent" ]; then
            local agent_name=$(basename "$agent")
            local target="$TARGET_AGENTS_DIR/$agent_name"

            # Only copy if it doesn't exist or source is newer
            if [ ! -f "$target" ] || [ "$agent" -nt "$target" ]; then
                cp "$agent" "$target"
                echo -e "  ${GREEN}✓ Updated framework agent: $agent_name${NC}"
                ((copied++))
            fi
        fi
    done

    if [ $copied -gt 0 ]; then
        echo -e "${GREEN}✓ Framework agents updated ($copied)${NC}"
    fi

    return 0
}

# Export function if sourced
if [ "${BASH_SOURCE[0]}" != "${0}" ]; then
    export -f ensure_framework_agents
fi