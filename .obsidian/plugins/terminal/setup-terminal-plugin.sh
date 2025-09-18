#!/bin/bash

# Terminal Plugin Manual Setup Script (OPTIONAL)
#
# NOTE: This script is NO LONGER REQUIRED!
# The Terminal plugin now auto-configures itself on first run.
# This script is kept for manual configuration or troubleshooting only.
#
# The plugin follows the Installation Architecture principle:
# "Generate everything on-demand based on the user's environment"
#
# To use the Terminal plugin, just:
# 1. Clone the repository
# 2. Open in Obsidian
# 3. The plugin auto-configures itself!

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Go up to vault root
VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

echo "Terminal Plugin Setup for Claude Projects"
echo "=========================================="
echo ""
echo "Vault detected at: $VAULT_ROOT"
echo "Plugin directory: $SCRIPT_DIR"
echo ""

# Check if template exists
if [ ! -f "$SCRIPT_DIR/data.json.template" ]; then
    echo "Error: data.json.template not found!"
    echo "Please ensure you have the latest version from the repository."
    exit 1
fi

# Backup existing data.json if it exists
if [ -f "$SCRIPT_DIR/data.json" ]; then
    echo "Backing up existing data.json to data.json.backup..."
    cp "$SCRIPT_DIR/data.json" "$SCRIPT_DIR/data.json.backup"
fi

# Generate data.json from template
echo "Generating data.json with your specific paths..."
sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
    -e "s|{{VAULT_ROOT}}|$VAULT_ROOT|g" \
    "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json"

# Make scripts executable
echo "Making scripts executable..."
chmod +x "$SCRIPT_DIR/claude-terminal"
chmod +x "$SCRIPT_DIR/claude-terminal-launcher.sh"
chmod +x "$SCRIPT_DIR/setup-terminal-plugin.sh"

echo ""
echo "✅ Setup complete!"
echo ""
echo "The Terminal plugin is now configured for your system."
echo "Please restart Obsidian for the changes to take effect."
echo ""
echo "Your paths:"
echo "  - Vault: $VAULT_ROOT"
echo "  - Launcher: $SCRIPT_DIR/claude-terminal-launcher.sh"
echo ""
echo "To use: Open Obsidian and use the Terminal plugin to launch Claude."