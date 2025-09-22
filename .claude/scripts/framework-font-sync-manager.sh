#!/bin/bash
#
# font-sync-manager.sh
# Synchronizes Terminal font settings with Obsidian appearance
# Part of Sprint 35: Obsidian Terminal Integration

set -euo pipefail

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FRAMEWORK_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Import screen detection
source "$SCRIPT_DIR/detect-screen-size.sh" 2>/dev/null || true

# Function to find .obsidian directory
find_obsidian_dir() {
    local current_dir="$PWD"

    while [[ "$current_dir" != "/" ]]; do
        if [[ -d "$current_dir/.obsidian" ]]; then
            echo "$current_dir/.obsidian"
            return 0
        fi
        current_dir="$(dirname "$current_dir")"
    done

    # Fallback to framework location
    if [[ -d "$FRAMEWORK_ROOT/.obsidian" ]]; then
        echo "$FRAMEWORK_ROOT/.obsidian"
        return 0
    fi

    return 1
}

# Read Obsidian appearance settings
read_obsidian_settings() {
    local obsidian_dir=$(find_obsidian_dir)
    local appearance_file="$obsidian_dir/appearance.json"

    if [[ ! -f "$appearance_file" ]]; then
        echo "ERROR: Obsidian appearance.json not found at $appearance_file" >&2
        return 1
    fi

    # Use python3 for JSON parsing (more reliable than jq availability)
    local settings=$(python3 -c "
import json
import sys

try:
    with open('$appearance_file', 'r') as f:
        data = json.load(f)

    base_font = data.get('baseFontSize', 16)
    monospace = data.get('monospaceFontFamily', 'monospace')
    text_font = data.get('textFontFamily', '')

    print(f'{base_font}|{monospace}|{text_font}')
except Exception as e:
    print(f'16|monospace|', file=sys.stderr)
    sys.exit(1)
" 2>/dev/null || echo "16|monospace|")

    IFS='|' read -r BASE_FONT_SIZE MONOSPACE_FONT TEXT_FONT <<< "$settings"

    export BASE_FONT_SIZE MONOSPACE_FONT TEXT_FONT

    echo "📖 Obsidian settings loaded:"
    echo "   Base font size: ${BASE_FONT_SIZE}px"
    echo "   Monospace font: ${MONOSPACE_FONT}"
}

# Calculate Terminal font size based on screen
calculate_terminal_font_size() {
    local base_size=${1:-16}
    local screen_size=${2:-15}

    # Calculate factor based on screen size
    local factor=100
    case "${screen_size}" in
        14) factor=87 ;;   # 87.5% rounded
        15) factor=94 ;;   # 93.75% rounded
        16) factor=100 ;;  # 100%
        17) factor=106 ;;  # 106.25% rounded
        *) factor=100 ;;   # Default to 100%
    esac

    # Apply factor (bash arithmetic)
    local calculated_size=$(( (base_size * factor + 50) / 100 ))

    # Enforce reasonable bounds (11-24px)
    if [[ $calculated_size -lt 11 ]]; then
        calculated_size=11
    elif [[ $calculated_size -gt 24 ]]; then
        calculated_size=24
    fi

    echo "$calculated_size"
}

# Prepare font family string
prepare_font_family() {
    local monospace="${1:-monospace}"
    local text_font="${2:-}"

    # Build font family prioritizing monospace
    local font_family="$monospace"

    # Add text font as fallback if different
    if [[ -n "$text_font" ]] && [[ "$text_font" != "$monospace" ]]; then
        font_family="$font_family, $text_font"
    fi

    # Add system fallbacks
    if [[ "$font_family" != *"SF Mono"* ]]; then
        font_family="$font_family, SF Mono, Monaco"
    fi

    if [[ "$font_family" != *"Consolas"* ]]; then
        font_family="$font_family, Consolas, 'Courier New', monospace"
    fi

    echo "$font_family"
}

# Update Terminal configuration
update_terminal_config() {
    local font_size="$1"
    local font_family="$2"
    local obsidian_dir=$(find_obsidian_dir)
    local config_file="$obsidian_dir/plugins/terminal/data.json"

    if [[ ! -f "$config_file" ]]; then
        echo "ERROR: Terminal configuration not found at $config_file" >&2
        echo "       Please ensure Terminal plugin is installed" >&2
        return 1
    fi

    # Backup existing config
    cp "$config_file" "${config_file}.backup.$(date +%Y%m%d_%H%M%S)"
    echo "📋 Backed up existing configuration"

    # Update configuration using python3
    python3 -c "
import json
import sys

try:
    with open('$config_file', 'r') as f:
        config = json.load(f)

    # Update claude profile if it exists, or any profile
    if 'profiles' in config:
        for profile_name in ['claude', list(config['profiles'].keys())[0] if config['profiles'] else None]:
            if profile_name and profile_name in config['profiles']:
                config['profiles'][profile_name]['fontSize'] = $font_size
                config['profiles'][profile_name]['fontFamily'] = '$font_family'
                break

    # Write updated config
    with open('$config_file', 'w') as f:
        json.dump(config, f, indent=2)

    print('✅ Configuration updated successfully')
except Exception as e:
    print(f'ERROR: Failed to update configuration: {e}', file=sys.stderr)
    sys.exit(1)
" || return 1

    return 0
}

# Validate configuration
validate_config() {
    local obsidian_dir=$(find_obsidian_dir)
    local config_file="$obsidian_dir/plugins/terminal/data.json"

    if [[ ! -f "$config_file" ]]; then
        echo "❌ Terminal configuration missing"
        return 1
    fi

    # Validate JSON syntax
    if python3 -c "import json; json.load(open('$config_file'))" 2>/dev/null; then
        echo "✅ Configuration syntax valid"
        return 0
    else
        echo "❌ Configuration has invalid JSON"
        return 1
    fi
}

# Main synchronization flow
main() {
    echo "🔄 Synchronizing Terminal font settings..."
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Read Obsidian settings
    if ! read_obsidian_settings; then
        echo "❌ Failed to read Obsidian settings"
        exit 1
    fi

    # Detect screen size
    echo ""
    echo "🖥️  Detecting screen size..."
    SCREEN_SIZE=$(get_macos_screen_info 2>/dev/null || echo "15")
    echo "   Screen category: ${SCREEN_SIZE} inches"

    # Calculate Terminal font size
    TERMINAL_FONT_SIZE=$(calculate_terminal_font_size "$BASE_FONT_SIZE" "$SCREEN_SIZE")

    echo ""
    echo "📊 Font calculations:"
    echo "   Obsidian base: ${BASE_FONT_SIZE}px"
    local screen_factor
    case "$SCREEN_SIZE" in
        14) screen_factor="87.5%" ;;
        15) screen_factor="93.75%" ;;
        16) screen_factor="100%" ;;
        17) screen_factor="106.25%" ;;
        *) screen_factor="100%" ;;
    esac
    echo "   Screen factor: $screen_factor"
    echo "   Terminal size: ${TERMINAL_FONT_SIZE}px"

    # Prepare font family
    TERMINAL_FONT_FAMILY=$(prepare_font_family "$MONOSPACE_FONT" "$TEXT_FONT")
    echo "   Font family: ${TERMINAL_FONT_FAMILY%%,*}..."

    # Update configuration
    echo ""
    if update_terminal_config "$TERMINAL_FONT_SIZE" "$TERMINAL_FONT_FAMILY"; then
        # Validate the update
        echo ""
        if validate_config; then
            echo ""
            echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
            echo "✅ Terminal font settings synchronized successfully!"
            echo ""
            echo "📝 Summary:"
            echo "   • Screen: ${SCREEN_SIZE}\" category"
            echo "   • Terminal font: ${TERMINAL_FONT_SIZE}px"
            echo "   • Font family: Synced with Obsidian"
            echo ""
            echo "💡 Restart Obsidian Terminal to apply changes"
        else
            echo "⚠️  Configuration updated but validation failed"
            exit 1
        fi
    else
        echo "❌ Failed to update Terminal configuration"
        exit 1
    fi
}

# Show help
show_help() {
    cat << EOF
Terminal Font Sync Manager
━━━━━━━━━━━━━━━━━━━━━━━━━

Synchronizes Obsidian Terminal font settings with Obsidian's appearance settings,
automatically adjusting for screen size.

Usage: $0 [OPTIONS]

Options:
  -h, --help     Show this help message
  -v, --validate Only validate current configuration
  -d, --debug    Show debug information

Examples:
  $0              # Synchronize Terminal fonts
  $0 --validate   # Check current configuration
  $0 --debug      # Show detailed information

Screen Size Factors:
  14" screens: 87.5% of Obsidian base font
  15" screens: 93.75% of Obsidian base font
  16" screens: 100% of Obsidian base font
  17" screens: 106.25% of Obsidian base font

EOF
}

# Parse arguments
case "${1:-}" in
    -h|--help)
        show_help
        exit 0
        ;;
    -v|--validate)
        validate_config
        exit $?
        ;;
    -d|--debug)
        set -x
        main
        ;;
    *)
        main
        ;;
esac