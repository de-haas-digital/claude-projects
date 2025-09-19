#!/bin/bash

# Claude Terminal Launcher for Obsidian Terminal Plugin
# Self-configuring and self-healing version
# Works for all users regardless of installation path

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# AUTO-CONFIGURATION: Generate data.json from template if it doesn't exist
if [ ! -f "$SCRIPT_DIR/data.json" ] && [ -f "$SCRIPT_DIR/data.json.template" ]; then
    # Auto-generate data.json with correct paths
    VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

    # Create data.json from template
    sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
        -e "s|{{VAULT_ROOT}}|$VAULT_ROOT|g" \
        "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json"

    # Log auto-configuration for debugging
    echo "[Terminal Plugin] Auto-configured data.json with:" >&2
    echo "  Plugin Dir: $SCRIPT_DIR" >&2
    echo "  Vault Root: $VAULT_ROOT" >&2
    echo "  Please restart Obsidian if Terminal plugin doesn't load properly." >&2
fi

# SELF-HEALING: Fix common configuration issues
if [ -f "$SCRIPT_DIR/data.json" ]; then
    # Critical Fix: Terminal plugin doesn't accept "custom" type with our script
    # It keeps reverting to "invalid". Use "shell" type with /bin/bash instead.
    if grep -q '"type": "invalid"' "$SCRIPT_DIR/data.json" 2>/dev/null || \
       grep -q '"type": "custom"' "$SCRIPT_DIR/data.json" 2>/dev/null; then

        echo "[Terminal Plugin] Fixing configuration to use shell type..." >&2

        # Regenerate with shell type that Terminal plugin accepts
        ACTUAL_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

        cat > "$SCRIPT_DIR/data.json" <<EOF
{
  "addToCommand": true,
  "addToContextMenu": true,
  "createInstanceNearExistingOnes": true,
  "errorNoticeTimeout": 0,
  "exposeInternalModules": true,
  "focusOnNewInstance": true,
  "hideStatusBar": "never",
  "interceptLogging": true,
  "language": "",
  "newInstanceBehavior": "newTab",
  "noticeTimeout": 5,
  "openChangelogOnUpdate": true,
  "pinNewInstance": true,
  "preferredRenderer": "dom",
  "profiles": {
    "claude": {
      "name": "Claude Terminal",
      "executable": "/bin/bash",
      "args": ["-c", "cd $ACTUAL_ROOT && exec $SCRIPT_DIR/claude-terminal"],
      "env": {
        "TERM": "xterm-256color",
        "CLAUDE_ROOT": "$ACTUAL_ROOT"
      },
      "cwd": "$ACTUAL_ROOT",
      "fontFamily": "SF Mono, Monaco, Consolas, monospace",
      "fontSize": 10,
      "lineHeight": 1.4,
      "type": "shell"
    }
  }
}
EOF
        echo "[Terminal Plugin] Regenerated config with shell type (Terminal plugin compatible)" >&2
    fi

    # Fix 2: Verify paths match current user and location
    ACTUAL_USER=$(whoami)
    ACTUAL_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

    # Check if paths in data.json match actual paths
    if ! grep -q "$ACTUAL_ROOT" "$SCRIPT_DIR/data.json" 2>/dev/null; then
        echo "[Terminal Plugin] Paths mismatch detected. Regenerating configuration..." >&2

        # Regenerate from template with correct paths
        if [ -f "$SCRIPT_DIR/data.json.template" ]; then
            sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
                -e "s|{{VAULT_ROOT}}|$ACTUAL_ROOT|g" \
                "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json.new"
            mv "$SCRIPT_DIR/data.json.new" "$SCRIPT_DIR/data.json"
            echo "[Terminal Plugin] Regenerated data.json with correct paths" >&2
        fi
    fi
fi

# Path to the main claude-terminal script
CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"

# Ensure scripts are executable
chmod +x "$CLAUDE_TERMINAL" 2>/dev/null
chmod +x "$SCRIPT_DIR/claude-terminal-launcher.sh" 2>/dev/null
chmod +x "$SCRIPT_DIR/setup-terminal-plugin.sh" 2>/dev/null || true

# Dynamically detect CLAUDE_ROOT by going up 3 levels from .obsidian/plugins/terminal
export CLAUDE_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# Set up PATH with user-specific and common locations
export PATH="$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"

# Execute the claude-terminal script
exec "$CLAUDE_TERMINAL" "$@"