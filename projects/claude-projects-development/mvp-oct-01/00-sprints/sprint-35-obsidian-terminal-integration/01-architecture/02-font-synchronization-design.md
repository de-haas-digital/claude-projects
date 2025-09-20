# Font Synchronization Design

## Executive Summary

Implement intelligent font synchronization between Obsidian's appearance settings and Terminal plugin configuration, with adaptive sizing based on screen dimensions.

## Problem Statement

Current issues:
- Terminal font size is hard-coded at 16px
- No synchronization with Obsidian's baseFontSize
- Poor readability on 14" screens (text too large)
- Font family doesn't match Obsidian's monospace settings

## Solution Architecture

### 1. Dynamic Font Calculation Engine

**Core Algorithm**:
```javascript
function calculateTerminalFontSize(obsidianBaseFontSize, screenDiagonal) {
  // Screen size factors (empirically determined)
  const screenFactors = {
    14: 0.875,  // 87.5% - Smaller for compact screens
    15: 0.9375, // 93.75% - Slightly smaller
    16: 1.0,    // 100% - Standard
    17: 1.0625  // 106.25% - Slightly larger
  };

  // Get factor or interpolate
  let factor = screenFactors[Math.round(screenDiagonal)] || 1.0;

  // Apply factor to Obsidian base font size
  let terminalFontSize = Math.round(obsidianBaseFontSize * factor);

  // Enforce reasonable bounds
  return Math.max(11, Math.min(24, terminalFontSize));
}
```

### 2. Screen Detection System

**Implementation**:
```bash
#!/bin/bash
# detect-screen-size.sh

# macOS screen detection
get_screen_info() {
  # Use system_profiler to get display information
  local display_info=$(system_profiler SPDisplaysDataType 2>/dev/null)

  # Extract resolution
  local resolution=$(echo "$display_info" | grep -E "Resolution:" | head -1)
  local width=$(echo "$resolution" | grep -oE "[0-9]+" | head -1)
  local height=$(echo "$resolution" | grep -oE "[0-9]+" | tail -1)

  # Extract physical size (if available)
  local display_inches=$(echo "$display_info" | grep -E "Display Inches:" | grep -oE "[0-9]+")

  # If not available, calculate from resolution and typical PPI
  if [[ -z "$display_inches" ]]; then
    # Detect Retina/HiDPI
    local ppi=220  # Typical for MacBook Pro Retina
    if [[ "$width" -lt 2000 ]]; then
      ppi=110  # Non-Retina
    fi

    # Calculate diagonal in inches
    local diagonal_pixels=$(echo "sqrt($width^2 + $height^2)" | bc -l)
    display_inches=$(echo "scale=1; $diagonal_pixels / $ppi" | bc -l)
  fi

  echo "$display_inches"
}

SCREEN_SIZE=$(get_screen_info)
echo "Detected screen size: ${SCREEN_SIZE} inches"
```

### 3. Font Family Synchronization

**Mapping Strategy**:
```javascript
function synchronizeFontFamily(obsidianSettings) {
  // Priority order for Terminal fonts
  const fontPriority = [
    obsidianSettings.monospaceFontFamily,
    obsidianSettings.textFontFamily,
    "SF Mono, Monaco, Consolas, 'Courier New', monospace"  // Fallback
  ];

  // Clean and format font string
  return fontPriority
    .filter(f => f && f.length > 0)
    .map(f => f.split(',').map(font => font.trim()))
    .flat()
    .filter((f, i, arr) => arr.indexOf(f) === i)  // Remove duplicates
    .join(', ');
}
```

### 4. Configuration Synchronizer

**Component**: `font-sync-manager.sh`

```bash
#!/bin/bash

# Read Obsidian appearance settings
read_obsidian_settings() {
  local appearance_file=".obsidian/appearance.json"

  if [[ ! -f "$appearance_file" ]]; then
    echo "ERROR: Obsidian appearance.json not found" >&2
    return 1
  fi

  # Extract font settings using jq or python
  BASE_FONT_SIZE=$(jq -r '.baseFontSize // 16' "$appearance_file")
  MONOSPACE_FONT=$(jq -r '.monospaceFontFamily // "monospace"' "$appearance_file")
  TEXT_FONT=$(jq -r '.textFontFamily // ""' "$appearance_file")

  export BASE_FONT_SIZE MONOSPACE_FONT TEXT_FONT
}

# Calculate Terminal font size
calculate_terminal_font_size() {
  local base_size=$1
  local screen_size=$2

  # Calculate factor based on screen size
  local factor=1.0
  case "${screen_size%.*}" in
    14) factor=0.875 ;;
    15) factor=0.9375 ;;
    16) factor=1.0 ;;
    *) factor=1.0 ;;
  esac

  # Apply factor
  echo "scale=0; $base_size * $factor / 1" | bc
}

# Update Terminal configuration
update_terminal_config() {
  local font_size=$1
  local font_family=$2
  local config_file=".obsidian/plugins/terminal/data.json"

  # Backup existing config
  cp "$config_file" "${config_file}.backup"

  # Update using jq
  jq --arg size "$font_size" --arg family "$font_family" '
    .profiles.claude.fontSize = ($size | tonumber) |
    .profiles.claude.fontFamily = $family
  ' "$config_file" > "${config_file}.tmp" && mv "${config_file}.tmp" "$config_file"
}

# Main synchronization flow
main() {
  echo "🔄 Synchronizing Terminal font settings..."

  # Read Obsidian settings
  read_obsidian_settings || exit 1

  # Detect screen size
  SCREEN_SIZE=$(get_screen_info)
  echo "📱 Screen size: ${SCREEN_SIZE} inches"
  echo "📝 Obsidian base font size: ${BASE_FONT_SIZE}px"

  # Calculate Terminal font size
  TERMINAL_FONT_SIZE=$(calculate_terminal_font_size "$BASE_FONT_SIZE" "$SCREEN_SIZE")
  echo "🖥️ Calculated Terminal font size: ${TERMINAL_FONT_SIZE}px"

  # Prepare font family
  TERMINAL_FONT_FAMILY="${MONOSPACE_FONT:-SF Mono, Monaco, Consolas, monospace}"
  echo "🔤 Font family: ${TERMINAL_FONT_FAMILY}"

  # Update configuration
  update_terminal_config "$TERMINAL_FONT_SIZE" "$TERMINAL_FONT_FAMILY"

  echo "✅ Terminal font settings synchronized successfully"
}

main "$@"
```

### 5. Real-Time Synchronization Hook

**Hook**: `post-obsidian-settings-change.sh`

```bash
#!/bin/bash
# Triggered when Obsidian settings change

# Check if font-related settings changed
SETTINGS_CHANGED=$(git diff .obsidian/appearance.json | grep -E "fontSize|FontFamily")

if [[ -n "$SETTINGS_CHANGED" ]]; then
  echo "Font settings changed, synchronizing Terminal..."
  /Users/stephan/GitHub/claude-projects/.claude/scripts/font-sync-manager.sh
fi
```

### 6. Integration with Installation System

**Installation Flow Integration**:
1. During installation, detect screen size
2. Read Obsidian font preferences
3. Calculate optimal Terminal font size
4. Generate Terminal configuration with synchronized settings
5. Validate font rendering

**Validation Checks**:
```bash
# Validate font synchronization
validate_font_sync() {
  local obsidian_size=$(jq -r '.baseFontSize' .obsidian/appearance.json)
  local terminal_size=$(jq -r '.profiles.claude.fontSize' .obsidian/plugins/terminal/data.json)
  local screen_size=$(get_screen_info)

  # Check if Terminal size is appropriate for screen
  local expected_factor=1.0
  [[ "${screen_size%.*}" == "14" ]] && expected_factor=0.875

  local expected_size=$(echo "$obsidian_size * $expected_factor" | bc)
  local tolerance=2  # Allow ±2px variance

  if (( terminal_size >= expected_size - tolerance && terminal_size <= expected_size + tolerance )); then
    echo "✅ Font synchronization valid"
    return 0
  else
    echo "❌ Font synchronization mismatch"
    echo "   Expected: ${expected_size}px (±${tolerance}px)"
    echo "   Actual: ${terminal_size}px"
    return 1
  fi
}
```

## Implementation Plan

### Phase 1: Core Components
1. Implement screen detection utility
2. Create font calculation algorithm
3. Build configuration synchronizer

### Phase 2: Integration
1. Add font sync to installation flow
2. Create validation hooks
3. Integrate with settings monitoring

### Phase 3: Testing Matrix

| Screen Size | Obsidian Size | Expected Terminal | Test Status |
|------------|---------------|------------------|------------|
| 14" | 16px | 14px | Pending |
| 14" | 18px | 16px | Pending |
| 15" | 16px | 15px | Pending |
| 16" | 16px | 16px | Pending |
| 16" | 14px | 14px | Pending |

### Phase 4: User Experience
1. Add font sync status to validation report
2. Create manual sync command
3. Document font customization options

## Configuration Options

**User Preferences** (`.claude/settings.json`):
```json
{
  "terminal": {
    "font": {
      "sync": true,              // Enable auto-sync
      "sizeOffset": 0,          // User adjustment (-2 to +2)
      "minSize": 11,            // Minimum font size
      "maxSize": 20,            // Maximum font size
      "family": "auto"          // "auto" or specific font
    }
  }
}
```

## Success Metrics

- **Readability**: 95% users report improved readability
- **Synchronization**: Font updates within 2 seconds of Obsidian change
- **Accuracy**: Screen detection accurate to ±0.5 inches
- **Compatibility**: Works on all MacBook models (2019+)

## Known Limitations

1. **Screen Detection**: May need manual override for external displays
2. **Font Availability**: Some fonts may not render identically
3. **Live Updates**: Requires Obsidian restart for some changes
4. **Multi-Display**: Uses primary display for calculations

## Future Enhancements

1. **Per-Display Profiles**: Different settings for different monitors
2. **Zoom Support**: Respect Obsidian's zoom level
3. **Theme Integration**: Adjust contrast based on theme
4. **Accessibility Mode**: High contrast and larger sizes
5. **Font Preview**: Show font changes before applying