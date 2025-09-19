#!/bin/bash
# post-framework-terminal-config-validate.sh
# Classification: Framework (Public)
# Event: PostToolUse
# Purpose: Verify Terminal configuration after setup procedures
# Domain: framework
# Performance: 5-10s
# Exit codes: 0=success, 1=warning, 2=block

set -e  # Exit on error

# Sprint 56 performance compliance - comprehensive validation (5-10 seconds)
# Framework hooks should complete efficiently

# Find .obsidian directory
OBSIDIAN_DIR=""
CURRENT_DIR="$(pwd)"

while [[ "$CURRENT_DIR" != "/" ]]; do
    if [[ -d "$CURRENT_DIR/.obsidian" ]]; then
        OBSIDIAN_DIR="$CURRENT_DIR/.obsidian"
        break
    fi
    CURRENT_DIR="$(dirname "$CURRENT_DIR")"
done

# If no .obsidian directory found, skip validation
if [[ -z "$OBSIDIAN_DIR" ]]; then
    echo "INFO: Not in Obsidian workspace - Terminal config validation skipped"
    exit 0
fi

TERMINAL_PLUGIN_DIR="$OBSIDIAN_DIR/plugins/terminal"

# Check if Terminal plugin exists (should have been validated by pre-hook)
if [[ ! -d "$TERMINAL_PLUGIN_DIR" ]]; then
    echo "WARNING: Terminal plugin directory missing during post-validation"
    echo "EXPECTED: $TERMINAL_PLUGIN_DIR"
    echo "SUGGESTION: Run pre-installation validation first"
    exit 1  # Warning but continue
fi

# Validation 1: Check data.json exists and is valid JSON
DATA_JSON="$TERMINAL_PLUGIN_DIR/data.json"
VALIDATION_ERRORS=0

echo "VALIDATING: Terminal plugin configuration..."

if [[ ! -f "$DATA_JSON" ]]; then
    echo "ERROR: Terminal data.json not found"
    echo "LOCATION: Expected at $DATA_JSON"
    VALIDATION_ERRORS=$((VALIDATION_ERRORS + 1))
else
    # Validate JSON syntax using python (more universally available than jq)
    if ! python3 -m json.tool "$DATA_JSON" >/dev/null 2>&1; then
        echo "ERROR: Terminal data.json contains invalid JSON"
        echo "LOCATION: $DATA_JSON"
        VALIDATION_ERRORS=$((VALIDATION_ERRORS + 1))
    else
        echo "SUCCESS: data.json exists and contains valid JSON"

        # Check for essential configuration keys using python
        if python3 -c "import json; data=json.load(open('$DATA_JSON')); exit(0 if 'profiles' in data else 1)" 2>/dev/null; then
            echo "SUCCESS: profiles configuration found"
        else
            echo "WARNING: profiles configuration missing from data.json"
            echo "SUGGESTION: May need profile setup for optimal functionality"
        fi

        # Check for shell configuration
        if python3 -c "import json; data=json.load(open('$DATA_JSON')); exit(0 if 'defaultProfile' in data else 1)" 2>/dev/null; then
            echo "SUCCESS: defaultProfile setting found"
        else
            echo "INFO: defaultProfile not set (will use system default)"
        fi
    fi
fi

# Validation 2: Check launcher script (if it exists)
LAUNCHER_SCRIPT="$TERMINAL_PLUGIN_DIR/launcher.sh"
if [[ -f "$LAUNCHER_SCRIPT" ]]; then
    if [[ -x "$LAUNCHER_SCRIPT" ]]; then
        echo "SUCCESS: launcher script is executable"
    else
        echo "WARNING: launcher script exists but is not executable"
        echo "LOCATION: $LAUNCHER_SCRIPT"
        echo "SUGGESTION: chmod +x $LAUNCHER_SCRIPT"
    fi
else
    echo "INFO: launcher script not found (not required for all setups)"
fi

# Validation 3: Check font settings (common configuration issue)
if [[ -f "$DATA_JSON" ]] && python3 -m json.tool "$DATA_JSON" >/dev/null 2>&1; then
    FONT_SIZE=$(python3 -c "import json; data=json.load(open('$DATA_JSON')); print(data.get('fontSize', 'default'))" 2>/dev/null || echo "default")
    FONT_FAMILY=$(python3 -c "import json; data=json.load(open('$DATA_JSON')); print(data.get('fontFamily', 'default'))" 2>/dev/null || echo "default")

    if [[ "$FONT_SIZE" != "default" ]] && [[ "$FONT_SIZE" != "null" ]] && [[ -n "$FONT_SIZE" ]]; then
        echo "SUCCESS: font size configured ($FONT_SIZE)"
    else
        echo "INFO: font size using system default"
    fi

    if [[ "$FONT_FAMILY" != "default" ]] && [[ "$FONT_FAMILY" != "null" ]] && [[ -n "$FONT_FAMILY" ]]; then
        echo "SUCCESS: font family configured ($FONT_FAMILY)"
    else
        echo "INFO: font family using system default"
    fi
fi

# Validation 4: Check plugin is enabled
COMMUNITY_PLUGINS_FILE="$OBSIDIAN_DIR/community-plugins.json"
if [[ -f "$COMMUNITY_PLUGINS_FILE" ]]; then
    if grep -q "\"terminal\"" "$COMMUNITY_PLUGINS_FILE"; then
        echo "SUCCESS: Terminal plugin is enabled in community-plugins.json"
    else
        echo "WARNING: Terminal plugin may not be enabled"
        echo "SUGGESTION: Enable Terminal plugin in Obsidian settings"
        VALIDATION_ERRORS=$((VALIDATION_ERRORS + 1))
    fi
else
    echo "INFO: community-plugins.json not found (may be first-time setup)"
fi

# Final validation result
if [[ $VALIDATION_ERRORS -gt 0 ]]; then
    echo ""
    echo "VALIDATION SUMMARY: $VALIDATION_ERRORS configuration issues found"
    echo "RECOMMENDATION: Address warnings above for optimal Terminal functionality"
    echo "STATUS: Proceeding with installation (non-blocking issues)"
    exit 1  # Warning but allow continuation
else
    echo ""
    echo "VALIDATION SUMMARY: Terminal configuration is properly set up"
    echo "STATUS: All checks passed"
    exit 0  # Success
fi