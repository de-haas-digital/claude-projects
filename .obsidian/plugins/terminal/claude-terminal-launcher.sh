#!/bin/bash

# Claude Terminal Launcher for Obsidian Terminal Plugin
# This script ensures proper execution context for claude-terminal in Obsidian

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Path to the main claude-terminal script
CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"

# Ensure the script is executable
if [ ! -x "$CLAUDE_TERMINAL" ]; then
    chmod +x "$CLAUDE_TERMINAL"
fi

# Set up environment
export CLAUDE_ROOT="/Users/stephan/GitHub/claude-projects"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"

# Execute the claude-terminal script
exec "$CLAUDE_TERMINAL" "$@"