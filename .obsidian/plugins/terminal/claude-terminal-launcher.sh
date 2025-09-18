#!/bin/bash

# Claude Terminal Launcher for Obsidian Terminal Plugin
# This script ensures proper execution context for claude-terminal in Obsidian
# DYNAMIC VERSION - Works for all users regardless of installation path

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Path to the main claude-terminal script
CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"

# Ensure the script is executable
if [ ! -x "$CLAUDE_TERMINAL" ]; then
    chmod +x "$CLAUDE_TERMINAL"
fi

# Dynamically detect CLAUDE_ROOT by going up 3 levels from .obsidian/plugins/terminal
export CLAUDE_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Set up PATH with user-specific and common locations
export PATH="$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"

# Execute the claude-terminal script
exec "$CLAUDE_TERMINAL" "$@"