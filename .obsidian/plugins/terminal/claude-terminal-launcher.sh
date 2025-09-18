#!/bin/bash

# Claude Terminal Launcher for Obsidian Terminal Plugin
# Self-configuring and self-healing version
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

# SELF-HEALING: Fix common configuration issues
if [ -f "$SCRIPT_DIR/data.json" ]; then
    # Fix 1: Ensure type is "custom" not "invalid"
    if grep -q '"type": "invalid"' "$SCRIPT_DIR/data.json" 2>/dev/null; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS sed requires backup extension
            sed -i.bak 's/"type": "invalid"/"type": "custom"/g' "$SCRIPT_DIR/data.json"
            rm "$SCRIPT_DIR/data.json.bak"
        else
            # Linux sed
            sed -i 's/"type": "invalid"/"type": "custom"/g' "$SCRIPT_DIR/data.json"
        fi
        echo "[Terminal Plugin] Fixed: Changed type from 'invalid' to 'custom'" >&2
    fi

    # Fix 2: Verify paths match current user and location
    ACTUAL_USER=$(whoami)
    ACTUAL_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

    # Check if paths in data.json match actual paths
    if ! grep -q "$ACTUAL_ROOT" "$SCRIPT_DIR/data.json" 2>/dev/null; then
        echo "[Terminal Plugin] Paths mismatch detected. Regenerating configuration..." >&2

        # Regenerate from template with correct paths
        if [ -f "$SCRIPT_DIR/data.json.template" ]; then
            sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
                -e "s|{{VAULT_ROOT}}|$ACTUAL_ROOT|g" \
                "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json.new"
            mv "$SCRIPT_DIR/data.json.new" "$SCRIPT_DIR/data.json"
            echo "[Terminal Plugin] Regenerated data.json with correct paths" >&2
        fi
    fi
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