#!/bin/bash

# Claude Terminal Launcher for Obsidian Terminal Plugin
# Self-configuring version - automatically sets up data.json if missing
# Works for all users regardless of installation path

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# AUTO-CONFIGURATION: Generate data.json from template if it doesn't exist
if [ ! -f "$SCRIPT_DIR/data.json" ] && [ -f "$SCRIPT_DIR/data.json.template" ]; then
    # Auto-generate data.json with correct paths
    VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

    # Create data.json from template
    sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
        -e "s|{{VAULT_ROOT}}|$VAULT_ROOT|g" \
        "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json"

    # Log auto-configuration for debugging
    echo "[Terminal Plugin] Auto-configured data.json with:" >&2
    echo "  Plugin Dir: $SCRIPT_DIR" >&2
    echo "  Vault Root: $VAULT_ROOT" >&2
    echo "  Please restart Obsidian if Terminal plugin doesn't load properly." >&2
fi

# Path to the main claude-terminal script
CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"

# Ensure scripts are executable
chmod +x "$CLAUDE_TERMINAL" 2>/dev/null
chmod +x "$SCRIPT_DIR/claude-terminal-launcher.sh" 2>/dev/null
chmod +x "$SCRIPT_DIR/setup-terminal-plugin.sh" 2>/dev/null || true

# Dynamically detect CLAUDE_ROOT by going up 3 levels from .obsidian/plugins/terminal
export CLAUDE_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Set up PATH with user-specific and common locations
export PATH="$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"

# Execute the claude-terminal script
exec "$CLAUDE_TERMINAL" "$@"