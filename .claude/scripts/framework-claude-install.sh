#!/bin/bash

# Claude Agent Installation System
# Install framework agents into domains with version tracking

set -e

# Configuration
CLAUDE_ROOT="${CLAUDE_ROOT:-$HOME/GitHub/claude-projects}"
AGENT_REGISTRY="$CLAUDE_ROOT/.claude/agents"
CURRENT_DIR=$(pwd)

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Functions

show_usage() {
    echo "Claude Agent Installer"
    echo ""
    echo "Usage:"
    echo "  claude-install <agent-name>              Install agent to current domain"
    echo "  claude-install <agent-name> --domain <d> Install to specific domain"
    echo "  claude-install --list                    List available agents"
    echo "  claude-install --installed               Show installed agents"
    echo "  claude-install --check-updates           Check for updates"
    echo ""
    echo "Examples:"
    echo "  claude-install framework-slide-consultant"
    echo "  claude-install framework-slide-consultant --domain deep-research"
}

list_available() {
    echo -e "${BLUE}Available Framework Agents:${NC}"
    echo ""

    for agent in "$AGENT_REGISTRY"/framework-*.md; do
        if [ -f "$agent" ]; then
            agent_name=$(basename "$agent" .md)

            # Try to extract description from agent
            description=$(grep "^description:" "$agent" 2>/dev/null | head -1 | sed 's/description: //' || echo "No description")

            echo -e "  ${GREEN}•${NC} $agent_name"
            echo -e "    ${YELLOW}$description${NC}"
        fi
    done

    echo ""
    echo -e "${BLUE}Install with: claude-install <agent-name>${NC}"
}

detect_domain() {
    # Try to detect domain from current path
    if [[ "$CURRENT_DIR" == *"/projects/"* ]]; then
        # Extract domain name from path
        domain_path="${CURRENT_DIR#*/projects/}"
        domain_name="${domain_path%%/*}"
        echo "$domain_name"
    else
        echo ""
    fi
}

get_agent_metadata() {
    local agent_file="$1"

    if [ ! -f "$agent_file" ]; then
        echo "{}"
        return
    fi

    # Extract version from agent file if available
    version=$(grep "^version:" "$agent_file" 2>/dev/null | head -1 | sed 's/version: //' || echo "1.0.0")

    echo "{\"version\": \"$version\"}"
}

install_agent() {
    local agent_name="$1"
    local target_domain="$2"

    # Validate agent name
    if [[ ! "$agent_name" == framework-* ]]; then
        echo -e "${YELLOW}Note: Only framework-level agents can be installed globally${NC}"
    fi

    # Source agent path
    local source_agent="$AGENT_REGISTRY/${agent_name}.md"

    if [ ! -f "$source_agent" ]; then
        echo -e "${RED}Error: Agent not found: $agent_name${NC}"
        echo "Use 'claude-install --list' to see available agents"
        exit 1
    fi

    # Determine target directory
    local target_base="$CLAUDE_ROOT/projects/$target_domain"
    local target_dir="$target_base/.claude/agents"

    if [ ! -d "$target_base" ]; then
        echo -e "${RED}Error: Domain not found: $target_domain${NC}"
        exit 1
    fi

    # Create target directory
    mkdir -p "$target_dir"

    # Check if already installed
    if [ -f "$target_dir/${agent_name}.md" ]; then
        echo -e "${YELLOW}Agent already installed. Updating...${NC}"
    fi

    # Copy agent
    cp "$source_agent" "$target_dir/"

    # Update installation manifest
    local manifest="$target_base/.claude/installed.json"
    local timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

    # Create or update manifest
    if [ -f "$manifest" ]; then
        # Update existing manifest (simplified - in production would use jq)
        echo -e "${YELLOW}Note: Installation tracked (manifest update pending full implementation)${NC}"
    else
        # Create new manifest
        cat > "$manifest" << EOF
{
  "agents": {
    "$agent_name": {
      "version": "1.0.0",
      "installed": "$timestamp",
      "source": "$source_agent"
    }
  },
  "last_updated": "$timestamp"
}
EOF
    fi

    echo -e "${GREEN}✓ Agent installed successfully!${NC}"
    echo ""
    echo -e "Agent: ${BLUE}$agent_name${NC}"
    echo -e "Domain: ${BLUE}$target_domain${NC}"
    echo -e "Location: ${BLUE}$target_dir${NC}"
    echo ""
    echo -e "${BLUE}The agent is now available in Claude Code when working in this domain${NC}"
}

list_installed() {
    local domain="$1"

    if [ -z "$domain" ]; then
        domain=$(detect_domain)
    fi

    if [ -z "$domain" ]; then
        echo -e "${RED}Error: Cannot detect domain from current directory${NC}"
        exit 1
    fi

    local agent_dir="$CLAUDE_ROOT/projects/$domain/.claude/agents"

    echo -e "${BLUE}Installed Agents in $domain:${NC}"
    echo ""

    if [ -d "$agent_dir" ]; then
        for agent in "$agent_dir"/framework-*.md; do
            if [ -f "$agent" ]; then
                agent_name=$(basename "$agent" .md)
                echo -e "  ${GREEN}•${NC} $agent_name"
            fi
        done
    else
        echo -e "  ${YELLOW}No agents installed${NC}"
    fi

    echo ""
}

check_updates() {
    echo -e "${BLUE}Checking for updates...${NC}"
    echo -e "${YELLOW}Update checking not yet implemented${NC}"
    echo -e "This will compare installed versions with registry versions"
}

# Main logic

case "$1" in
    --list)
        list_available
        ;;
    --installed)
        list_installed
        ;;
    --check-updates)
        check_updates
        ;;
    --help|-h|"")
        show_usage
        ;;
    *)
        # Install agent
        agent_name="$1"

        # Check for domain flag
        if [ "$2" == "--domain" ] && [ -n "$3" ]; then
            target_domain="$3"
        else
            target_domain=$(detect_domain)

            if [ -z "$target_domain" ]; then
                echo -e "${RED}Error: Cannot detect domain from current directory${NC}"
                echo "Please specify domain with --domain flag or navigate to a domain directory"
                exit 1
            fi
        fi

        echo -e "${BLUE}Installing $agent_name to $target_domain...${NC}"
        echo ""

        install_agent "$agent_name" "$target_domain"
        ;;
esac