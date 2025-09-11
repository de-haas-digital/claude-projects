#!/bin/zsh
# ZSH startup file for Claude Projects Terminal
# This file is automatically executed when the terminal starts

# Check if init script exists before sourcing
if [ -f "/Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/init-claude-terminal.sh" ]; then
    source /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/init-claude-terminal.sh
else
    echo "Error: init-claude-terminal.sh not found"
    echo "Starting standard zsh shell instead..."
    exec /bin/zsh
fi