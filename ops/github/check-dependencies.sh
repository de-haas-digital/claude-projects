#!/bin/bash
# Dependency checker for GitHub integration scripts

set -e

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "Checking dependencies for GitHub integration..."
echo ""

MISSING_DEPS=()
OPTIONAL_DEPS=()

# Required dependencies
echo "Required dependencies:"
if command -v gh &> /dev/null; then
    echo -e "${GREEN}✓${NC} gh (GitHub CLI)"
else
    echo -e "${RED}✗${NC} gh (GitHub CLI) - Install with: brew install gh"
    MISSING_DEPS+=("gh")
fi

if command -v git &> /dev/null; then
    echo -e "${GREEN}✓${NC} git"
else
    echo -e "${RED}✗${NC} git - Install with: brew install git"
    MISSING_DEPS+=("git")
fi

if command -v jq &> /dev/null; then
    echo -e "${GREEN}✓${NC} jq (JSON processor)"
else
    echo -e "${RED}✗${NC} jq - Install with: brew install jq"
    MISSING_DEPS+=("jq")
fi

echo ""
echo "Optional dependencies (enhanced functionality):"

if command -v bc &> /dev/null; then
    echo -e "${GREEN}✓${NC} bc (calculator)"
else
    echo -e "${YELLOW}!${NC} bc - Install with: brew install bc"
    OPTIONAL_DEPS+=("bc")
fi

if command -v column &> /dev/null; then
    echo -e "${GREEN}✓${NC} column (formatting)"
else
    echo -e "${YELLOW}!${NC} column - Usually pre-installed"
    OPTIONAL_DEPS+=("column")
fi

echo ""

# Summary
if [ ${#MISSING_DEPS[@]} -eq 0 ]; then
    echo -e "${GREEN}All required dependencies are installed!${NC}"
    echo ""
    echo "You can now use the GitHub integration scripts:"
    echo "  ops/github/sync-issues.sh"
    echo "  ops/github/create-pr.sh"
    echo "  ops/github/sprint-report.sh"
    echo "  ops/github/quality-check.sh"
    echo "  ops/github/setup.sh"
else
    echo -e "${RED}Missing required dependencies!${NC}"
    echo ""
    echo "Install missing dependencies with:"
    echo "  brew install ${MISSING_DEPS[*]}"
    echo ""
    echo "For GitHub CLI, you'll also need to authenticate:"
    echo "  gh auth login"
    exit 1
fi

if [ ${#OPTIONAL_DEPS[@]} -gt 0 ]; then
    echo ""
    echo -e "${YELLOW}Some optional dependencies are missing.${NC}"
    echo "Scripts will work but with reduced functionality."
fi