#!/bin/bash

# Distribution script for framework-level agents
# Copies framework-* agents to all domain .claude directories

set -e

REPO_ROOT="/Users/stephan/GitHub/claude-projects"
SOURCE_DIR="$REPO_ROOT/.claude/agents"
PROJECTS_DIR="$REPO_ROOT/projects"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
ORANGE='\033[38;5;208m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
echo -e "${ORANGE}🚀 Framework Agent Distribution${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
echo ""

# Find all framework-level agents
echo -e "${YELLOW}📋 Scanning for framework-level agents...${NC}"
framework_agents=()
for agent in "$SOURCE_DIR"/framework-*.md; do
    if [ -f "$agent" ]; then
        framework_agents+=("$agent")
        echo -e "   Found: $(basename "$agent")"
    fi
done

if [ ${#framework_agents[@]} -eq 0 ]; then
    echo -e "${YELLOW}No framework-level agents found to distribute${NC}"
    exit 0
fi

echo ""
echo -e "${BLUE}📦 Found ${#framework_agents[@]} framework agent(s) to distribute${NC}"
echo ""

# Function to distribute to a domain
distribute_to_domain() {
    local domain=$1
    local domain_claude="$PROJECTS_DIR/$domain/.claude"

    echo -e "${YELLOW}📁 Processing domain: $domain${NC}"

    # Check if domain exists
    if [ ! -d "$PROJECTS_DIR/$domain" ]; then
        echo -e "   ⚠️  Domain directory not found, skipping"
        return
    fi

    # Create agents directory if needed
    mkdir -p "$domain_claude/agents"

    # Copy each framework agent
    local copied=0
    for agent in "${framework_agents[@]}"; do
        local agent_name=$(basename "$agent")
        local target="$domain_claude/agents/$agent_name"

        # Copy the agent
        cp "$agent" "$target"
        echo -e "   ${GREEN}✓${NC} Copied: $agent_name"
        ((copied++))
    done

    echo -e "   ${GREEN}✅ Distributed $copied framework agent(s)${NC}"
}

# Get list of domains (all directories in projects/)
echo -e "${YELLOW}🔍 Finding domains to distribute to...${NC}"
domains=()
for dir in "$PROJECTS_DIR"/*; do
    if [ -d "$dir" ]; then
        domain=$(basename "$dir")
        domains+=("$domain")
    fi
done

echo -e "Found ${#domains[@]} domain(s)"
echo ""

# Distribute to each domain
for domain in "${domains[@]}"; do
    distribute_to_domain "$domain"
    echo ""
done

# Summary
echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Distribution Complete!${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "Framework agents distributed to ${#domains[@]} domain(s):"
for agent in "${framework_agents[@]}"; do
    echo -e "  • $(basename "$agent")"
done
echo ""

# Verification step
echo -e "${YELLOW}🔍 Verifying distribution...${NC}"
for domain in "${domains[@]}"; do
    domain_claude="$PROJECTS_DIR/$domain/.claude/agents"
    if [ -d "$domain_claude" ]; then
        count=$(ls -1 "$domain_claude"/framework-*.md 2>/dev/null | wc -l)
        if [ "$count" -gt 0 ]; then
            echo -e "  ${GREEN}✓${NC} $domain: $count framework agent(s)"
        else
            echo -e "  ${YELLOW}⚠${NC} $domain: No framework agents found"
        fi
    fi
done

echo ""
echo -e "${BLUE}💡 Tip: Framework agents are now available in all domains${NC}"
echo -e "   They can be invoked using the Task tool with subagent_type${NC}"