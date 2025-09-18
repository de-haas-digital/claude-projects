#!/bin/bash

# Terminal Plugin Installation Checker
# Run this to detect and fix Terminal plugin configuration issues
# Designed for Claude Code to use during framework installation

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Terminal Plugin Installation Checker${NC}"
echo "======================================"
echo ""

# Get script location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Track issues found
ISSUES_FOUND=0
ISSUES_FIXED=0

# Check 1: Obsidian installation
echo -e "${YELLOW}Check 1: Obsidian Installation${NC}"
if [ -d "$VAULT_ROOT/.obsidian" ]; then
    echo -e "${GREEN}✓ Obsidian directory found${NC}"
else
    echo -e "${RED}✗ Obsidian directory not found at $VAULT_ROOT/.obsidian${NC}"
    echo "  Please open this folder in Obsidian first"
    ((ISSUES_FOUND++))
fi
echo ""

# Check 2: Terminal plugin installation
echo -e "${YELLOW}Check 2: Terminal Plugin Installation${NC}"
if [ -d "$SCRIPT_DIR" ]; then
    echo -e "${GREEN}✓ Terminal plugin directory found${NC}"
else
    echo -e "${RED}✗ Terminal plugin not installed${NC}"
    echo "  Install via: Obsidian Settings → Community Plugins → Terminal"
    ((ISSUES_FOUND++))
fi
echo ""

# Check 3: data.json existence and validity
echo -e "${YELLOW}Check 3: Configuration File (data.json)${NC}"
if [ -f "$SCRIPT_DIR/data.json" ]; then
    echo -e "${GREEN}✓ data.json exists${NC}"

    # Check for common issues
    if grep -q '"type": "invalid"' "$SCRIPT_DIR/data.json" 2>/dev/null; then
        echo -e "${RED}  ✗ Found 'type': 'invalid' - fixing...${NC}"
        if [[ "$OSTYPE" == "darwin"* ]]; then
            sed -i.bak 's/"type": "invalid"/"type": "custom"/g' "$SCRIPT_DIR/data.json"
            rm "$SCRIPT_DIR/data.json.bak"
        else
            sed -i 's/"type": "invalid"/"type": "custom"/g' "$SCRIPT_DIR/data.json"
        fi
        echo -e "${GREEN}  ✓ Fixed: Changed to 'type': 'custom'${NC}"
        ((ISSUES_FIXED++))
    else
        echo -e "${GREEN}  ✓ Type field is correct${NC}"
    fi
else
    echo -e "${YELLOW}✗ data.json not found - generating...${NC}"
    if [ -f "$SCRIPT_DIR/data.json.template" ]; then
        sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
            -e "s|{{VAULT_ROOT}}|$VAULT_ROOT|g" \
            "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json"
        echo -e "${GREEN}✓ Generated data.json from template${NC}"
        ((ISSUES_FIXED++))
    else
        echo -e "${RED}✗ No template found - cannot auto-generate${NC}"
        ((ISSUES_FOUND++))
    fi
fi
echo ""

# Check 4: Correct paths for current user
echo -e "${YELLOW}Check 4: Path Configuration${NC}"
ACTUAL_USER=$(whoami)
ACTUAL_ROOT="$VAULT_ROOT"

if [ -f "$SCRIPT_DIR/data.json" ]; then
    if grep -q "$ACTUAL_ROOT" "$SCRIPT_DIR/data.json" 2>/dev/null; then
        echo -e "${GREEN}✓ Paths match current installation${NC}"
    else
        echo -e "${YELLOW}✗ Paths don't match - regenerating...${NC}"
        if [ -f "$SCRIPT_DIR/data.json.template" ]; then
            sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
                -e "s|{{VAULT_ROOT}}|$ACTUAL_ROOT|g" \
                "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json.new"
            mv "$SCRIPT_DIR/data.json.new" "$SCRIPT_DIR/data.json"
            echo -e "${GREEN}✓ Regenerated with correct paths${NC}"
            ((ISSUES_FIXED++))
        fi
    fi

    echo -e "  Current user: ${BLUE}$ACTUAL_USER${NC}"
    echo -e "  Vault root: ${BLUE}$ACTUAL_ROOT${NC}"
fi
echo ""

# Check 5: Script permissions
echo -e "${YELLOW}Check 5: Script Permissions${NC}"
SCRIPTS=("claude-terminal" "claude-terminal-launcher.sh" "setup-terminal-plugin.sh" "check-installation.sh")
PERMS_FIXED=0

for script in "${SCRIPTS[@]}"; do
    if [ -f "$SCRIPT_DIR/$script" ]; then
        if [ -x "$SCRIPT_DIR/$script" ]; then
            echo -e "${GREEN}  ✓ $script is executable${NC}"
        else
            chmod +x "$SCRIPT_DIR/$script"
            echo -e "${YELLOW}  ✓ Made $script executable${NC}"
            ((PERMS_FIXED++))
        fi
    fi
done

if [ $PERMS_FIXED -gt 0 ]; then
    ((ISSUES_FIXED++))
fi
echo ""

# Check 6: Claude binary availability
echo -e "${YELLOW}Check 6: Claude Binary${NC}"
if command -v claude &> /dev/null; then
    CLAUDE_PATH=$(which claude)
    echo -e "${GREEN}✓ Claude found at: $CLAUDE_PATH${NC}"
else
    # Check common locations
    FOUND_CLAUDE=false
    for path in "$HOME/.local/share/claude/versions/"*/claude "$HOME/.local/bin/claude" "/usr/local/bin/claude" "/opt/homebrew/bin/claude"; do
        if [ -f "$path" ] && [ -x "$path" ]; then
            echo -e "${GREEN}✓ Claude found at: $path${NC}"
            FOUND_CLAUDE=true
            break
        fi
    done

    if [ "$FOUND_CLAUDE" = false ]; then
        echo -e "${RED}✗ Claude binary not found${NC}"
        echo "  Please ensure Claude Code is installed"
        ((ISSUES_FOUND++))
    fi
fi
echo ""

# Summary
echo -e "${BLUE}======================================"
echo -e "Installation Check Summary${NC}"
echo -e "${BLUE}======================================${NC}"

if [ $ISSUES_FOUND -eq 0 ] && [ $ISSUES_FIXED -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed! Terminal plugin is properly configured.${NC}"
elif [ $ISSUES_FOUND -eq 0 ] && [ $ISSUES_FIXED -gt 0 ]; then
    echo -e "${GREEN}✓ Fixed $ISSUES_FIXED issue(s). Terminal plugin should now work.${NC}"
    echo -e "${YELLOW}  Please restart Obsidian to apply changes.${NC}"
else
    echo -e "${YELLOW}⚠ Found $ISSUES_FOUND issue(s) that need manual attention.${NC}"
    if [ $ISSUES_FIXED -gt 0 ]; then
        echo -e "${GREEN}  Automatically fixed $ISSUES_FIXED issue(s).${NC}"
    fi
fi
echo ""

# Exit with appropriate code
if [ $ISSUES_FOUND -gt 0 ]; then
    exit 1
else
    exit 0
fi