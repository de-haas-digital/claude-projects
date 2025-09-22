#!/bin/bash
# Claude Terminal initialization script

# Clear screen for fresh start
clear

# Display welcome banner
echo ""
echo "╭─────────────────────────────────────────────────╮"
echo "│       Claude Projects Framework Terminal       │"
echo "│                                                │"
echo "│  📍 Location: ~/GitHub/claude-projects         │"
PROJ_COUNT=$(ls -d projects/*/ 2>/dev/null | wc -l | tr -d ' ')
echo "│  📚 Projects: $PROJ_COUNT available                            │"
echo "│  💡 Help: Type 'ls projects/' to explore       │"
echo "╰─────────────────────────────────────────────────╯"
echo ""

# Show current directory
echo "Current directory: $(pwd)"
echo ""

# Optional: Show project list
echo "Available projects:"
ls -1 projects/ 2>/dev/null | sed 's/^/  • /'
echo ""