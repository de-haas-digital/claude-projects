#!/bin/bash
# Setup Obsidian Terminal Plugin for Claude Projects
# This script configures the terminal plugin with Claude integration for any user

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
TERMINAL_PLUGIN_DIR=".obsidian/plugins/terminal"
TERMINAL_TEMPLATE_DIR="ops/templates/obsidian-terminal"

echo -e "${BLUE}🚀 Claude Projects - Obsidian Terminal Setup${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check if Obsidian plugin directory exists
if [ ! -d "$PROJECT_ROOT/.obsidian/plugins" ]; then
    echo -e "${YELLOW}⚠️  Obsidian plugins directory not found${NC}"
    echo "Creating .obsidian/plugins directory..."
    mkdir -p "$PROJECT_ROOT/.obsidian/plugins"
fi

# Check if terminal plugin is installed
if [ ! -d "$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR" ]; then
    echo -e "${RED}❌ Terminal plugin not installed${NC}"
    echo ""
    echo "Please install the terminal plugin first:"
    echo "1. Open Obsidian"
    echo "2. Go to Settings → Community Plugins"
    echo "3. Search for 'Terminal'"
    echo "4. Install the plugin by polyipseity"
    echo "5. Run this script again"
    exit 1
fi

# Create template directory if it doesn't exist
mkdir -p "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR"

echo -e "${GREEN}✓${NC} Terminal plugin found"

# Function to detect npm global bin path
detect_npm_global() {
    if command -v npm &>/dev/null; then
        npm config get prefix 2>/dev/null || echo "/usr/local"
    else
        echo "/usr/local"
    fi
}

# Create the terminal initialization script
echo "Creating terminal initialization script..."
cat > "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR/init-claude.sh" << 'EOF'
#!/bin/bash
# Claude Projects Terminal Initialization
# Auto-generated script - Do not edit directly

# Detect user's home directory
USER_HOME="${HOME:-$(eval echo ~$USER)}"

# Basic system paths
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

# Platform-specific paths
if [[ "$(uname)" == "Darwin" ]]; then
    # macOS - Check for Homebrew
    [ -d "/opt/homebrew" ] && export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
    [ -d "/usr/local/Homebrew" ] && export PATH="/usr/local/bin:$PATH"
elif [[ "$(uname)" == "Linux" ]]; then
    # Linux - Add snap if available
    [ -d "/snap/bin" ] && export PATH="/snap/bin:$PATH"
fi

# User-specific paths
[ -d "$USER_HOME/.local/bin" ] && export PATH="$USER_HOME/.local/bin:$PATH"
[ -d "$USER_HOME/bin" ] && export PATH="$USER_HOME/bin:$PATH"

# Development tools
[ -d "$USER_HOME/.npm-global/bin" ] && export PATH="$USER_HOME/.npm-global/bin:$PATH"
[ -d "$USER_HOME/.bun/bin" ] && export PATH="$USER_HOME/.bun/bin:$PATH"
[ -d "$USER_HOME/.cargo/bin" ] && export PATH="$USER_HOME/.cargo/bin:$PATH"
[ -d "$USER_HOME/go/bin" ] && export PATH="$USER_HOME/go/bin:$PATH"

# Node.js - Check multiple possible locations
if [ -d "$USER_HOME/.nvm" ]; then
    # Try to find default node version
    DEFAULT_NODE=$(ls -1 "$USER_HOME/.nvm/versions/node" 2>/dev/null | tail -1)
    [ -n "$DEFAULT_NODE" ] && export PATH="$USER_HOME/.nvm/versions/node/$DEFAULT_NODE/bin:$PATH"
fi

# Check for npm and add global bin
if command -v npm &>/dev/null; then
    NPM_PREFIX=$(npm config get prefix 2>/dev/null)
    [ -n "$NPM_PREFIX" ] && [ -d "$NPM_PREFIX/bin" ] && export PATH="$NPM_PREFIX/bin:$PATH"
fi

# Project directory - try multiple locations
if [ -d "$USER_HOME/GitHub/claude-projects" ]; then
    cd "$USER_HOME/GitHub/claude-projects"
elif [ -d "$USER_HOME/claude-projects" ]; then
    cd "$USER_HOME/claude-projects"
elif [ -d "$(pwd)/claude-projects" ]; then
    cd "$(pwd)/claude-projects"
else
    cd "$USER_HOME"
fi

# Display startup info
echo "🚀 Claude Projects Terminal"
echo "📁 $(pwd)"
echo "👤 $USER@$(hostname -s)"
echo ""

# Try to find and start Claude
CLAUDE_FOUND=false
for cmd in claude claude-code claude-cli; do
    if command -v "$cmd" &>/dev/null; then
        CLAUDE_FOUND=true
        echo "Starting $cmd..."
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        exec "$cmd"
        break
    fi
done

if [ "$CLAUDE_FOUND" = false ]; then
    echo "💡 Claude not found. Install with one of:"
    echo "   npm install -g @anthropic-ai/claude-code"
    echo "   npm install -g claude-cli"
    echo ""
    echo "Starting bash shell..."
    exec /bin/bash
fi
EOF

chmod +x "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR/init-claude.sh"

# Copy the initialization script to the terminal plugin directory
cp "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR/init-claude.sh" "$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR/init-claude.sh"

echo -e "${GREEN}✓${NC} Created initialization script"

# Backup existing data.json if it exists
if [ -f "$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR/data.json" ]; then
    cp "$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR/data.json" "$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR/data.json.backup.$(date +%Y%m%d_%H%M%S)"
    echo -e "${GREEN}✓${NC} Backed up existing configuration"
fi

# Create or update the terminal profile configuration
echo "Updating terminal profiles..."

# Get the initialization script path relative to the vault root
INIT_SCRIPT_PATH="$PROJECT_ROOT/$TERMINAL_PLUGIN_DIR/init-claude.sh"

# Create the profile configuration
cat > "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR/claude-profile.json" << EOF
{
  "claude-projects": {
    "args": [],
    "executable": "$INIT_SCRIPT_PATH",
    "name": "Claude Projects",
    "platforms": {
      "darwin": true,
      "linux": true,
      "win32": false
    },
    "pythonExecutable": "python3",
    "restoreHistory": true,
    "rightClickAction": "copyPaste",
    "successExitCodes": [
      "0",
      "SIGINT",
      "SIGTERM"
    ],
    "terminalOptions": {
      "documentOverride": null,
      "theme": {
        "foreground": "#e0e0e0",
        "background": "#1a1b26",
        "cursor": "#7aa2f7",
        "cursorAccent": "#1a1b26",
        "selection": "#364A82",
        "black": "#15161E",
        "red": "#f7768e",
        "green": "#9ece6a",
        "yellow": "#e0af68",
        "blue": "#7aa2f7",
        "magenta": "#bb9af7",
        "cyan": "#7dcfff",
        "white": "#a9b1d6",
        "brightBlack": "#414868",
        "brightRed": "#f7768e",
        "brightGreen": "#9ece6a",
        "brightYellow": "#e0af68",
        "brightBlue": "#7aa2f7",
        "brightMagenta": "#bb9af7",
        "brightCyan": "#7dcfff",
        "brightWhite": "#c0caf5"
      },
      "fontSize": 14,
      "fontFamily": "'SF Mono', 'Monaco', 'Inconsolata', 'Fira Code', monospace",
      "fontWeight": "normal",
      "fontWeightBold": "bold",
      "letterSpacing": 0,
      "lineHeight": 1.2,
      "cursorBlink": true,
      "cursorStyle": "block",
      "cursorWidth": 1,
      "scrollback": 10000,
      "scrollOnUserInput": true,
      "smoothScrollDuration": 0,
      "allowTransparency": false,
      "altClickMovesCursor": true,
      "rightClickSelectsWord": true,
      "minimumContrastRatio": 4.5
    },
    "type": "integrated",
    "useWin32Conhost": false
  }
}
EOF

echo -e "${GREEN}✓${NC} Created profile configuration"

# Create installation instructions
cat > "$PROJECT_ROOT/$TERMINAL_TEMPLATE_DIR/README.md" << 'EOF'
# Obsidian Terminal Configuration for Claude Projects

This directory contains the terminal configuration for integrating Claude with Obsidian.

## Installation

### Automatic Setup

Run the setup script from the project root:
```bash
./ops/setup/setup-obsidian-terminal.sh
```

### Manual Setup

1. **Install Terminal Plugin**
   - Open Obsidian
   - Go to Settings → Community Plugins
   - Search for "Terminal" by polyipseity
   - Install and enable the plugin

2. **Copy Configuration Files**
   ```bash
   cp ops/templates/obsidian-terminal/init-claude.sh .obsidian/plugins/terminal/
   ```

3. **Add Profile to Terminal**
   - Open `.obsidian/plugins/terminal/data.json`
   - Add the claude-projects profile from `claude-profile.json` to the profiles section

## Usage

1. Open Obsidian
2. Open a terminal (Ctrl/Cmd + `)
3. Select "Claude Projects" profile
4. Claude will start automatically

## Customization

Edit `init-claude.sh` to customize:
- Startup directory
- PATH additions
- Claude command preferences

## Troubleshooting

- **Claude not found**: Install with `npm install -g @anthropic-ai/claude-code`
- **Terminal hangs**: Check that init-claude.sh is executable
- **Profile not showing**: Restart Obsidian after configuration
EOF

echo -e "${GREEN}✓${NC} Created documentation"

# Display next steps
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Setup Complete!${NC}"
echo ""
echo "Next steps:"
echo "1. Open Obsidian"
echo "2. Open the Terminal plugin settings"
echo "3. Import the profile from: $TERMINAL_TEMPLATE_DIR/claude-profile.json"
echo "   - Or manually add it to the profiles in data.json"
echo "4. Select 'Claude Projects' profile when opening terminal"
echo ""
echo "Files created:"
echo "  - $TERMINAL_PLUGIN_DIR/init-claude.sh"
echo "  - $TERMINAL_TEMPLATE_DIR/claude-profile.json"
echo "  - $TERMINAL_TEMPLATE_DIR/README.md"
echo ""
echo "To share with other users, they can run:"
echo "  ./ops/setup/setup-obsidian-terminal.sh"