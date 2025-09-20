#!/bin/bash
# Project-level Claude Code wrapper for claude-projects
# This ensures all configuration is project-specific
# Location: ops/setup/claude-code-wrapper.sh

# Project root directory (relative to this script location)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Ensure we're using the correct Claude executable
CLAUDE_BIN="/Users/stephan/.local/bin/claude"

# Check if Claude executable exists
if [ ! -x "$CLAUDE_BIN" ]; then
    echo "Error: Claude Code not found at $CLAUDE_BIN"
    echo "Please ensure Claude Code is installed"
    exit 1
fi

# Project-level environment configuration
export CLAUDE_MD_PATH="$PROJECT_ROOT/CLAUDE.md"
export CLAUDE_PROJECT_ROOT="$PROJECT_ROOT"

# Ensure PATH includes necessary directories
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"
[ -d "$HOME/.npm-global/bin" ] && export PATH="$HOME/.npm-global/bin:$PATH"
[ -d "$HOME/.local/bin" ] && export PATH="$HOME/.local/bin:$PATH"

# macOS specific paths
if [[ "$(uname)" == "Darwin" ]]; then
    [ -d "/opt/homebrew" ] && export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
fi

# Set working directory to project root
cd "$PROJECT_ROOT" || exit 1

# Execute Claude with all passed arguments
exec "$CLAUDE_BIN" "$@"