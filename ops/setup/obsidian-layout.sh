#!/bin/bash

# Obsidian Layout Configuration Script
# This script helps configure various Obsidian layout preferences

OBSIDIAN_CONFIG_PATH="/Users/stephan/GitHub/claude-projects/.obsidian"

function show_help() {
    echo "Obsidian Layout Configuration Helper"
    echo ""
    echo "Usage: ./obsidian-layout.sh [command] [options]"
    echo ""
    echo "Commands:"
    echo "  font-size <size>     Set base font size (e.g., 14, 16, 18)"
    echo "  theme <name>         Set theme (obsidian, moonstone, etc.)"
    echo "  terminal-font <size> Set terminal plugin font size"
    echo "  reset                Reset to default settings"
    echo "  list                 Show current settings"
    echo ""
}

function set_font_size() {
    local size=$1
    if [[ -z "$size" ]]; then
        echo "Error: Font size required"
        exit 1
    fi
    
    # Update appearance.json
    if [[ -f "$OBSIDIAN_CONFIG_PATH/appearance.json" ]]; then
        # Using jq if available, otherwise sed
        if command -v jq &> /dev/null; then
            jq ".baseFontSize = $size" "$OBSIDIAN_CONFIG_PATH/appearance.json" > "$OBSIDIAN_CONFIG_PATH/appearance.json.tmp"
            mv "$OBSIDIAN_CONFIG_PATH/appearance.json.tmp" "$OBSIDIAN_CONFIG_PATH/appearance.json"
        else
            echo "Note: jq not found, using basic sed replacement"
            sed -i '' "s/\"baseFontSize\": [0-9]*/\"baseFontSize\": $size/" "$OBSIDIAN_CONFIG_PATH/appearance.json"
        fi
        echo "✓ Set base font size to $size"
    fi
}

function set_theme() {
    local theme=$1
    if [[ -z "$theme" ]]; then
        echo "Error: Theme name required"
        exit 1
    fi
    
    # Update appearance.json
    if [[ -f "$OBSIDIAN_CONFIG_PATH/appearance.json" ]]; then
        if command -v jq &> /dev/null; then
            jq ".theme = \"$theme\"" "$OBSIDIAN_CONFIG_PATH/appearance.json" > "$OBSIDIAN_CONFIG_PATH/appearance.json.tmp"
            mv "$OBSIDIAN_CONFIG_PATH/appearance.json.tmp" "$OBSIDIAN_CONFIG_PATH/appearance.json"
        else
            echo "Note: jq not found, using basic sed replacement"
            sed -i '' "s/\"theme\": \"[^\"]*\"/\"theme\": \"$theme\"/" "$OBSIDIAN_CONFIG_PATH/appearance.json"
        fi
        echo "✓ Set theme to $theme"
    fi
}

function set_terminal_font() {
    local size=$1
    if [[ -z "$size" ]]; then
        echo "Error: Font size required"
        exit 1
    fi
    
    # Update terminal plugin data.json
    if [[ -f "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json" ]]; then
        sed -i '' "s/\"fontSize\": [0-9]*/\"fontSize\": $size/" "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json"
        echo "✓ Set terminal font size to $size"
    else
        echo "Error: Terminal plugin configuration not found"
        exit 1
    fi
}

function list_settings() {
    echo "Current Obsidian Settings:"
    echo "=========================="
    
    if [[ -f "$OBSIDIAN_CONFIG_PATH/appearance.json" ]]; then
        echo ""
        echo "Appearance Settings:"
        if command -v jq &> /dev/null; then
            jq '.' "$OBSIDIAN_CONFIG_PATH/appearance.json"
        else
            cat "$OBSIDIAN_CONFIG_PATH/appearance.json"
        fi
    fi
    
    if [[ -f "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json" ]]; then
        echo ""
        echo "Terminal Font Settings:"
        grep -E "(fontFamily|fontSize|lineHeight)" "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json" | head -5
    fi
    
    if [[ -f "$OBSIDIAN_CONFIG_PATH/snippets/unified-fonts.css" ]]; then
        echo ""
        echo "CSS Snippets Enabled:"
        ls -la "$OBSIDIAN_CONFIG_PATH/snippets/"*.css 2>/dev/null | awk '{print "  - " $NF}'
    fi
}

function reset_settings() {
    echo "Resetting to default settings..."
    
    # Reset appearance.json
    cat > "$OBSIDIAN_CONFIG_PATH/appearance.json" << 'EOF'
{
  "enabledCssSnippets": ["unified-fonts"],
  "baseFontSize": 16,
  "theme": "obsidian"
}
EOF
    
    # Reset terminal font settings
    if [[ -f "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json" ]]; then
        sed -i '' 's/"fontSize": [0-9]*/"fontSize": 16/' "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json"
        sed -i '' 's/"lineHeight": [0-9.]*/"lineHeight": 1.4/' "$OBSIDIAN_CONFIG_PATH/plugins/terminal/data.json"
    fi
    
    echo "✓ Settings reset to defaults"
    echo "  - Base font size: 16"
    echo "  - Theme: obsidian"
    echo "  - Terminal font size: 16"
    echo ""
    echo "Note: Restart Obsidian for changes to take effect"
}

# Main command handler
case "$1" in
    font-size)
        set_font_size "$2"
        ;;
    theme)
        set_theme "$2"
        ;;
    terminal-font)
        set_terminal_font "$2"
        ;;
    reset)
        reset_settings
        ;;
    list)
        list_settings
        ;;
    *)
        show_help
        ;;
esac