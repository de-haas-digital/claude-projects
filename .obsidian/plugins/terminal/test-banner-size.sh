#!/bin/bash

# Test script for banner size detection

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Function to detect terminal width and choose appropriate banner size
get_banner_size() {
    local term_width=$(tput cols 2>/dev/null || echo 80)

    # Check configuration file first
    local config_size=""
    if [ -f "$SCRIPT_DIR/terminal-config.json" ]; then
        config_size=$(grep '"banner_size"' "$SCRIPT_DIR/terminal-config.json" 2>/dev/null | sed 's/.*"banner_size"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')
    fi

    # Check environment variable (overrides config)
    if [ -n "$CLAUDE_BANNER_SIZE" ]; then
        echo "$CLAUDE_BANNER_SIZE"
    elif [ -n "$config_size" ] && [ "$config_size" != "auto" ]; then
        echo "$config_size"
    # Auto-detect based on terminal width
    elif [ $term_width -lt 60 ]; then
        echo "tiny"
    elif [ $term_width -lt 80 ]; then
        echo "small"
    elif [ $term_width -lt 100 ]; then
        echo "medium"
    else
        echo "large"
    fi
}

echo "Terminal Configuration Test"
echo "==========================="
echo "Current terminal width: $(tput cols 2>/dev/null || echo 'unknown') columns"
echo ""
echo "Configuration file setting: $(grep '"banner_size"' "$SCRIPT_DIR/terminal-config.json" 2>/dev/null | sed 's/.*"banner_size"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/' || echo 'not found')"
echo "Environment variable: ${CLAUDE_BANNER_SIZE:-not set}"
echo ""
echo "Auto-detected banner size: $(get_banner_size)"
echo ""
echo "Size thresholds:"
echo "  tiny:   < 60 columns"
echo "  small:  60-79 columns"
echo "  medium: 80-99 columns"
echo "  large:  100+ columns"