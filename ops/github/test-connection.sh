#!/bin/bash
# Test GitHub MCP connection and basic operations
# This script helps verify GitHub integration is working

set -e

echo "================================================"
echo "GitHub Integration Test for Claude Projects"
echo "================================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
OWNER="stephanj"  # Update with your GitHub username
REPO="claude-projects"  # Update with your repository name

echo "Testing connection to: $OWNER/$REPO"
echo ""

# Test 1: Check GitHub CLI installation
echo "1. Checking GitHub CLI installation..."
if command -v gh &> /dev/null; then
    echo -e "${GREEN}✓${NC} GitHub CLI (gh) is installed"
    gh --version
else
    echo -e "${RED}✗${NC} GitHub CLI not found. Install with: brew install gh"
    echo "   Visit: https://cli.github.com/manual/installation"
    exit 1
fi
echo ""

# Test 2: Check authentication
echo "2. Checking GitHub authentication..."
if gh auth status &> /dev/null; then
    echo -e "${GREEN}✓${NC} Authenticated to GitHub"
    gh auth status
else
    echo -e "${YELLOW}!${NC} Not authenticated. Run: gh auth login"
    echo "   This will guide you through the authentication process"
    exit 1
fi
echo ""

# Test 3: Check repository access
echo "3. Checking repository access..."
if gh repo view "$OWNER/$REPO" --json name &> /dev/null; then
    echo -e "${GREEN}✓${NC} Repository accessible"
    echo "   Repository: $(gh repo view "$OWNER/$REPO" --json nameWithOwner -q .nameWithOwner)"
    echo "   Description: $(gh repo view "$OWNER/$REPO" --json description -q .description)"
else
    echo -e "${RED}✗${NC} Cannot access repository $OWNER/$REPO"
    echo "   Check repository exists and you have access"
    exit 1
fi
echo ""

# Test 4: List recent issues
echo "4. Fetching recent issues..."
ISSUES=$(gh issue list --repo "$OWNER/$REPO" --limit 5 --json number,title,state)
if [ -n "$ISSUES" ] && [ "$ISSUES" != "[]" ]; then
    echo -e "${GREEN}✓${NC} Issues accessible"
    echo "   Recent issues:"
    gh issue list --repo "$OWNER/$REPO" --limit 5
else
    echo -e "${YELLOW}!${NC} No issues found (this might be normal for a new repo)"
fi
echo ""

# Test 5: List recent PRs
echo "5. Fetching recent pull requests..."
PRS=$(gh pr list --repo "$OWNER/$REPO" --limit 5 --json number,title,state)
if [ -n "$PRS" ] && [ "$PRS" != "[]" ]; then
    echo -e "${GREEN}✓${NC} Pull requests accessible"
    echo "   Recent PRs:"
    gh pr list --repo "$OWNER/$REPO" --limit 5
else
    echo -e "${YELLOW}!${NC} No pull requests found (this might be normal)"
fi
echo ""

# Test 6: Check branch protection
echo "6. Checking default branch..."
DEFAULT_BRANCH=$(gh repo view "$OWNER/$REPO" --json defaultBranchRef -q .defaultBranchRef.name)
echo -e "${GREEN}✓${NC} Default branch: $DEFAULT_BRANCH"
echo ""

# Test 7: Check permissions
echo "7. Checking your permissions..."
# This is a workaround since gh doesn't directly show permissions
if gh api "repos/$OWNER/$REPO" --jq '.permissions' &> /dev/null; then
    PERMS=$(gh api "repos/$OWNER/$REPO" --jq '.permissions')
    echo -e "${GREEN}✓${NC} Permissions retrieved"
    echo "   Your permissions: $PERMS"
else
    echo -e "${YELLOW}!${NC} Could not retrieve permissions (might need different access)"
fi
echo ""

# Summary
echo "================================================"
echo "Test Summary"
echo "================================================"
echo -e "${GREEN}GitHub integration is ready!${NC}"
echo ""
echo "Next steps:"
echo "1. Try creating an issue: gh issue create --repo $OWNER/$REPO"
echo "2. List issues: gh issue list --repo $OWNER/$REPO"
echo "3. Create a PR: gh pr create --repo $OWNER/$REPO"
echo "4. Use MCP GitHub server in Claude Code for automation"
echo ""
echo "For Claude Code MCP usage, try:"
echo '  mcp__github__list_issues(owner: "'$OWNER'", repo: "'$REPO'")'
echo ""

# Create a test issue (optional - commented out for safety)
# echo "Would you like to create a test issue? (y/n)"
# read -r response
# if [[ "$response" == "y" ]]; then
#     gh issue create --repo "$OWNER/$REPO" \
#         --title "Test: GitHub Integration Working" \
#         --body "This is a test issue created by the GitHub integration test script." \
#         --label "test"
#     echo -e "${GREEN}✓${NC} Test issue created!"
# fi