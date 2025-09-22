#!/bin/bash

# Distribution Mode Switcher
# Toggles between single-repo and multi-repo distribution modes

set -e

# Configuration
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
CONFIG_FILE="$REPO_ROOT/.distribution-config"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo -e "${RED}Error: jq is not installed${NC}"
    echo "Install with: brew install jq (macOS) or apt-get install jq (Linux)"
    exit 1
fi

# Get mode from argument
MODE=$1

if [[ -z "$MODE" ]]; then
    echo -e "${YELLOW}Distribution Mode Switcher${NC}"
    echo ""
    echo "Usage: $0 [single-repo|multi-repo]"
    echo ""
    echo "Modes:"
    echo "  single-repo   - All assets stay in one repository (default)"
    echo "  multi-repo    - Assets distributed to separate repositories"
    echo ""

    if [[ -f "$CONFIG_FILE" ]]; then
        CURRENT_MODE=$(jq -r '.mode' "$CONFIG_FILE")
        ENABLED=$(jq -r '.enabled' "$CONFIG_FILE")
        echo -e "Current mode: ${GREEN}$CURRENT_MODE${NC} (enabled: $ENABLED)"
    else
        echo -e "Current mode: ${YELLOW}Not configured${NC}"
    fi
    exit 0
fi

# Switch modes
case $MODE in
    single-repo)
        echo -e "${BLUE}Switching to single-repository mode...${NC}"

        # Create or update config
        cat > "$CONFIG_FILE" << 'EOF'
{
  "mode": "single-repo",
  "enabled": false,
  "repository_name": "claude-projects",
  "future_repositories": {
    "framework": "claude-projects",
    "development": "claude-projects-development",
    "projects": "claude-projects-projects"
  },
  "distribution_rules": "See MANIFEST_*.md files for distribution rules when splitting",
  "note": "Distribution engine is inactive in single-repo mode. Set mode to 'multi-repo' and enabled to true when ready to split."
}
EOF

        echo -e "${GREEN}✅ Single-repo mode activated${NC}"
        echo ""
        echo "In this mode:"
        echo "  • All assets remain in the current repository"
        echo "  • No distribution occurs"
        echo "  • Push everything to a single 'claude-projects' repository"
        ;;

    multi-repo)
        echo -e "${BLUE}Switching to multi-repository mode...${NC}"
        echo ""
        echo "This will enable distribution to separate repositories."
        echo "You'll need to configure the repository paths."
        echo ""

        # Check current config
        if [[ -f "$CONFIG_FILE" ]]; then
            CURRENT_FRAMEWORK=$(jq -r '.future_repositories.framework // "claude-projects"' "$CONFIG_FILE")
            CURRENT_DEVELOPMENT=$(jq -r '.future_repositories.development // "claude-projects-development"' "$CONFIG_FILE")
            CURRENT_PROJECTS=$(jq -r '.future_repositories.projects // "claude-projects-projects"' "$CONFIG_FILE")
        else
            CURRENT_FRAMEWORK="claude-projects"
            CURRENT_DEVELOPMENT="claude-projects-development"
            CURRENT_PROJECTS="claude-projects-projects"
        fi

        echo "Repository names (press Enter to keep defaults):"
        read -p "Framework repo [$CURRENT_FRAMEWORK]: " FRAMEWORK
        FRAMEWORK=${FRAMEWORK:-$CURRENT_FRAMEWORK}

        read -p "Development repo [$CURRENT_DEVELOPMENT]: " DEVELOPMENT
        DEVELOPMENT=${DEVELOPMENT:-$CURRENT_DEVELOPMENT}

        read -p "Projects repo [$CURRENT_PROJECTS]: " PROJECTS
        PROJECTS=${PROJECTS:-$CURRENT_PROJECTS}

        # Create config
        cat > "$CONFIG_FILE" << EOF
{
  "mode": "multi-repo",
  "enabled": true,
  "repository_name": "$FRAMEWORK",
  "repositories": {
    "framework": "$FRAMEWORK",
    "development": "$DEVELOPMENT",
    "projects": "$PROJECTS"
  },
  "distribution_rules": "See MANIFEST_*.md files for asset distribution rules",
  "note": "Distribution engine is active. Assets will be distributed according to MANIFEST rules."
}
EOF

        echo -e "${GREEN}✅ Multi-repo mode activated${NC}"
        echo ""
        echo "Configured repositories:"
        echo "  • Framework: $FRAMEWORK"
        echo "  • Development: $DEVELOPMENT"
        echo "  • Projects: $PROJECTS"
        echo ""
        echo -e "${YELLOW}Note: You'll need to set up git remotes for each repository${NC}"
        ;;

    *)
        echo -e "${RED}Error: Unknown mode '$MODE'${NC}"
        echo "Valid modes: single-repo, multi-repo"
        exit 1
        ;;
esac

echo ""
echo "Next steps:"
if [[ "$MODE" == "single-repo" ]]; then
    echo "1. Commit all changes locally"
    echo "2. Push to your single 'claude-projects' repository"
else
    echo "1. Set up git remotes for each repository"
    echo "2. Run the distribution engine to distribute assets"
    echo "3. Push to respective repositories"
fi