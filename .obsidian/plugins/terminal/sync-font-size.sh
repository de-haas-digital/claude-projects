#!/bin/bash

# Intelligent Font Sync for Obsidian Terminal Plugin
# Syncs Terminal font size and font family with Obsidian settings
# Sprint 33: Enhanced to include font family sync

set -e

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Function to read Obsidian font size
get_obsidian_font_size() {
    local appearance_file="$VAULT_ROOT/.obsidian/appearance.json"

    if [ ! -f "$appearance_file" ]; then
        echo "16"  # Default Obsidian font size
        return
    fi

    # Extract baseFontSize from appearance.json
    local font_size=$(grep -o '"baseFontSize"[[:space:]]*:[[:space:]]*[0-9]*' "$appearance_file" | grep -o '[0-9]*$')

    if [ -z "$font_size" ]; then
        echo "16"  # Default if not found
    else
        echo "$font_size"
    fi
}

# Function to read Obsidian font family
get_obsidian_font_family() {
    local appearance_file="$VAULT_ROOT/.obsidian/appearance.json"

    if [ ! -f "$appearance_file" ]; then
        echo "Courier New,JetBrains Mono,SF Mono,Monaco,Menlo,Consolas,monospace"  # Default
        return
    fi

    # Extract textFontFamily from appearance.json (for Terminal we want monospace)
    local font_family=$(grep '"textFontFamily"' "$appearance_file" | sed 's/.*"textFontFamily"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')

    if [ -z "$font_family" ]; then
        echo "Courier New,JetBrains Mono,SF Mono,Monaco,Menlo,Consolas,monospace"  # Default
    else
        echo "$font_family"
    fi
}

# Function to calculate Terminal font size (6 points smaller)
calculate_terminal_font_size() {
    local obsidian_size="$1"
    echo $((obsidian_size - 6))
}

# Function to update Terminal plugin data.json
update_terminal_settings() {
    local new_size="$1"
    local new_font="$2"
    local data_file="$SCRIPT_DIR/data.json"
    local temp_file="$SCRIPT_DIR/data.json.tmp"

    if [ ! -f "$data_file" ]; then
        echo "Error: data.json not found" >&2
        return 1
    fi

    # Create backup
    cp "$data_file" "$data_file.backup.$(date +%Y%m%d_%H%M%S)"

    # Read the file and update both fontSize and fontFamily using Python for proper JSON handling
    python3 -c "
import json
import sys

with open('$data_file', 'r') as f:
    data = json.load(f)

# Update font size and family in the claude profile
if 'profiles' in data and 'claude' in data['profiles']:
    data['profiles']['claude']['fontSize'] = $new_size
    data['profiles']['claude']['fontFamily'] = '$new_font'

with open('$temp_file', 'w') as f:
    json.dump(data, f, indent=2)
"

    if [ $? -eq 0 ] && [ -f "$temp_file" ]; then
        mv "$temp_file" "$data_file"
        echo "✓ Updated Terminal font size to $new_size"
        echo "✓ Updated Terminal font family"
        return 0
    else
        rm -f "$temp_file"
        echo "Error: Failed to update settings" >&2
        return 1
    fi
}

# Function to update the template as well
update_template_settings() {
    local new_size="$1"
    local new_font="$2"
    local template_file="$SCRIPT_DIR/data.json.template"

    if [ -f "$template_file" ]; then
        # Create backup
        cp "$template_file" "$template_file.backup"

        # Update both fontSize and fontFamily
        python3 -c "
import json
import sys

try:
    with open('$template_file', 'r') as f:
        data = json.load(f)

    # Update font size and family in the claude profile
    if 'profiles' in data and 'claude' in data['profiles']:
        data['profiles']['claude']['fontSize'] = $new_size
        data['profiles']['claude']['fontFamily'] = '$new_font'

    with open('$template_file', 'w') as f:
        json.dump(data, f, indent=2)
    print('✓ Updated template font settings')
except:
    print('Note: Template update skipped')
"
    fi
}

# Function to update launcher script
update_launcher_font_size() {
    local new_size="$1"
    local launcher_file="$SCRIPT_DIR/claude-terminal-launcher.sh"

    if [ -f "$launcher_file" ]; then
        sed -i.backup -E "s/(\"fontSize\":[[:space:]]*)[0-9]+/\1$new_size/" "$launcher_file"
        echo "✓ Updated launcher font size to $new_size"
    fi
}

# Main execution
main() {
    echo "🔄 Syncing Terminal font settings with Obsidian..."

    # Get current Obsidian font size
    obsidian_size=$(get_obsidian_font_size)
    echo "  Obsidian font size: $obsidian_size"

    # Get Obsidian font family
    obsidian_font=$(get_obsidian_font_family)
    echo "  Obsidian font family detected"

    # Calculate Terminal font size (6 points smaller)
    terminal_size=$(calculate_terminal_font_size "$obsidian_size")
    echo "  Terminal font size: $terminal_size (6 points smaller)"

    # Update all configuration files
    update_terminal_settings "$terminal_size" "$obsidian_font"
    update_template_settings "$terminal_size" "$obsidian_font"
    update_launcher_font_size "$terminal_size"

    echo ""
    echo "✅ Font sync complete!"
    echo "   Note: You may need to restart the Terminal in Obsidian for changes to take effect."
}

# Run main function
main "$@"