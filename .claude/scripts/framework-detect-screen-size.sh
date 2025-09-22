#!/bin/bash
#
# detect-screen-size.sh
# Detects display size for optimal Terminal font calculations
# Part of Sprint 35: Obsidian Terminal Integration

set -euo pipefail

# Function to get screen info on macOS
get_macos_screen_info() {
    local display_info resolution width height display_inches

    # Get display information
    display_info=$(system_profiler SPDisplaysDataType 2>/dev/null || echo "")

    if [[ -z "$display_info" ]]; then
        echo "14" # Default to 14" if detection fails
        return
    fi

    # Extract resolution
    resolution=$(echo "$display_info" | grep -E "Resolution:" | head -1 || echo "")

    if [[ -n "$resolution" ]]; then
        width=$(echo "$resolution" | grep -oE "[0-9]+" | head -1 || echo "2560")
        height=$(echo "$resolution" | grep -oE "[0-9]+" | sed -n '2p' || echo "1600")
    else
        # Default MacBook Pro 14" resolution
        width=2560
        height=1600
    fi

    # Try to extract display inches directly (not always available)
    display_inches=$(echo "$display_info" | grep -E "Display Inches:|Main Display:" | grep -oE "[0-9]+\.?[0-9]*-inch" | grep -oE "[0-9]+\.?[0-9]*" | head -1 || echo "")

    # If not available, calculate from resolution and typical PPI
    if [[ -z "$display_inches" ]]; then
        # Detect based on common resolutions
        case "${width}x${height}" in
            "3024x1964"|"3024x1890") display_inches="14.2" ;;  # MacBook Pro 14" (2021+)
            "2880x1800") display_inches="15.4" ;;              # MacBook Pro 15" Retina
            "3072x1920") display_inches="16.2" ;;              # MacBook Pro 16" (2021+)
            "3456x2234") display_inches="16.2" ;;              # MacBook Pro 16" M2
            "2560x1600") display_inches="13.3" ;;              # MacBook Pro 13" or Air
            "2560x1664") display_inches="13.6" ;;              # MacBook Air M2
            *)
                # Calculate diagonal using typical Retina PPI (220-227)
                local ppi=220
                if [[ "$width" -lt 2000 ]]; then
                    ppi=110  # Non-Retina
                fi

                # Calculate diagonal in inches using Pythagorean theorem
                if command -v bc &>/dev/null; then
                    local diagonal_pixels=$(echo "sqrt($width^2 + $height^2)" | bc -l)
                    display_inches=$(echo "scale=1; $diagonal_pixels / $ppi" | bc -l)
                else
                    # Fallback without bc
                    display_inches="14"  # Safe default
                fi
                ;;
        esac
    fi

    # Round to nearest standard size
    if command -v bc &>/dev/null; then
        local inches_int=$(echo "scale=0; $display_inches / 1" | bc)
        case "$inches_int" in
            13) echo "14" ;;  # Round 13" up to 14" category
            14) echo "14" ;;
            15) echo "15" ;;
            16|17) echo "16" ;;
            *) echo "15" ;;  # Default to medium size
        esac
    else
        echo "${display_inches%.*}"  # Remove decimal part
    fi
}

# Function to get screen info on Linux
get_linux_screen_info() {
    if command -v xrandr &>/dev/null; then
        # Parse xrandr output for screen dimensions
        local dimensions=$(xrandr | grep -oE "[0-9]+mm x [0-9]+mm" | head -1)
        if [[ -n "$dimensions" ]]; then
            local width_mm=$(echo "$dimensions" | grep -oE "^[0-9]+" || echo "300")
            local height_mm=$(echo "$dimensions" | grep -oE "x [0-9]+" | grep -oE "[0-9]+" || echo "200")

            # Calculate diagonal in inches
            if command -v bc &>/dev/null; then
                local diagonal_mm=$(echo "sqrt($width_mm^2 + $height_mm^2)" | bc -l)
                local diagonal_inches=$(echo "scale=1; $diagonal_mm / 25.4" | bc -l)
                echo "${diagonal_inches%.*}"
            else
                echo "15"  # Default
            fi
        else
            echo "15"  # Default
        fi
    else
        echo "15"  # Default if xrandr not available
    fi
}

# Main detection logic
main() {
    case "$(uname -s)" in
        Darwin)
            get_macos_screen_info
            ;;
        Linux)
            get_linux_screen_info
            ;;
        *)
            echo "15"  # Default for unknown systems
            ;;
    esac
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main
fi