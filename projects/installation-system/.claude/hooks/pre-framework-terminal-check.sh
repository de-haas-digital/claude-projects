#!/bin/bash
# pre-framework-terminal-check.sh
# Classification: Framework (Public)
# Event: PreToolUse
# Purpose: Ensure Obsidian Terminal plugin is installed before installation procedures
# Domain: framework
# Performance: 3-5s
# Exit codes: 0=success, 1=warning, 2=block

set -e  # Exit on error

# Sprint 56 performance compliance - simple validation (no external timeout needed)
# Framework hooks should complete in 3-5 seconds

# Check if we are in an Obsidian workspace (look for .obsidian directory)
OBSIDIAN_DIR=""
CURRENT_DIR="$(pwd)"

# Search upward for .obsidian directory
while [[ "$CURRENT_DIR" != "/" ]]; do
    if [[ -d "$CURRENT_DIR/.obsidian" ]]; then
        OBSIDIAN_DIR="$CURRENT_DIR/.obsidian"
        break
    fi
    CURRENT_DIR="$(dirname "$CURRENT_DIR")"
done

# If no .obsidian directory found, this check is not applicable
if [[ -z "$OBSIDIAN_DIR" ]]; then
    echo "INFO: Not in Obsidian workspace - Terminal plugin check skipped"
    exit 0
fi

# Check if Terminal plugin directory exists
TERMINAL_PLUGIN_DIR="$OBSIDIAN_DIR/plugins/terminal"

if [[ ! -d "$TERMINAL_PLUGIN_DIR" ]]; then
    echo "ERROR: Obsidian Terminal plugin not found"
    echo "LOCATION: Expected at $TERMINAL_PLUGIN_DIR"
    echo ""
    echo "SOLUTION: Install Obsidian Terminal plugin before proceeding:"
    echo "1. Open Obsidian"
    echo "2. Go to Settings > Community Plugins"
    echo "3. Browse and install \"Terminal\" plugin"
    echo "4. Enable the Terminal plugin"
    echo "5. Restart installation process"
    echo ""
    echo "RATIONALE: Terminal integration is MANDATORY for claude-projects framework"
    echo "The framework relies on Terminal plugin for automated installation and validation"
    exit 2  # Block installation
fi

# Check if Terminal plugin is enabled in community-plugins.json
COMMUNITY_PLUGINS_FILE="$OBSIDIAN_DIR/community-plugins.json"
if [[ -f "$COMMUNITY_PLUGINS_FILE" ]]; then
    if ! grep -q "\"terminal\"" "$COMMUNITY_PLUGINS_FILE"; then
        echo "WARNING: Terminal plugin found but may not be enabled"
        echo "LOCATION: Plugin directory exists at $TERMINAL_PLUGIN_DIR"
        echo "SUGGESTION: Ensure Terminal plugin is enabled in Obsidian settings"
        echo ""
        echo "CONTINUING: Plugin directory exists, proceeding with installation"
        exit 0  # Continue but warn
    fi
fi

# Success - Terminal plugin is properly installed
echo "SUCCESS: Obsidian Terminal plugin verified"
echo "LOCATION: $TERMINAL_PLUGIN_DIR"
exit 0