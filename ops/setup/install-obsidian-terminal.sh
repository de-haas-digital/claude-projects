#!/bin/bash
# install-obsidian-terminal.sh
# Complete automated installation for Obsidian Terminal integration with Claude Projects
# Handles environment detection, plugin download, configuration, and validation

set -e

# Script metadata
SCRIPT_VERSION="1.0.0"
SCRIPT_NAME="install-obsidian-terminal.sh"

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# Global variables
FRAMEWORK_ROOT=""
OS=""
OBSIDIAN_DIR=""
CLAUDE_CMD=""
CLAUDE_PATH=""
NPM_PREFIX=""
PLUGIN_DIR=""
HEADLESS_MODE=false
FORCE_INSTALL=false
SKIP_OBSIDIAN=false
SKIP_VALIDATION=false
VERBOSE=false

# Progress tracking
CURRENT_STEP=0
TOTAL_STEPS=7

# Error codes
ERR_PREREQ=1
ERR_DOWNLOAD=2
ERR_PERMISSION=3
ERR_CONFIG=4
ERR_VALIDATION=5

#============================================================================
# Utility Functions
#============================================================================

show_header() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║     ${BOLD}OBSIDIAN TERMINAL INSTALLER${NC}${CYAN}       ║${NC}"
    echo -e "${CYAN}║    ${BOLD}Claude Projects Framework v4.0${NC}${CYAN}      ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    echo ""
}

show_progress() {
    local step=$1
    local message=$2
    CURRENT_STEP=$step
    
    local progress=$((step * 100 / TOTAL_STEPS))
    local filled=$((progress / 2))
    local empty=$((50 - filled))
    
    printf "\r${BLUE}["
    printf "%${filled}s" | tr ' ' '='
    printf "%${empty}s" | tr ' ' ' '
    printf "] %3d%% - %s${NC}" "$progress" "$message"
    
    if [ $step -eq $TOTAL_STEPS ]; then
        echo ""
    fi
}

log_info() {
    echo -e "${GREEN}✓${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}⚠️${NC} $1"
}

log_error() {
    echo -e "${RED}❌${NC} $1"
}

log_debug() {
    if [ "$VERBOSE" = true ]; then
        echo -e "${MAGENTA}[DEBUG]${NC} $1"
    fi
}

handle_error() {
    local error_code=$1
    local error_message=$2
    
    echo ""
    log_error "Installation failed: $error_message"
    
    case $error_code in
        $ERR_PREREQ)
            echo "Prerequisites not met. Please install:"
            echo "  - Node.js 18+"
            echo "  - Git"
            echo "  - npm"
            ;;
        $ERR_DOWNLOAD)
            echo "Failed to download plugin."
            echo "Check internet connection and try again."
            ;;
        $ERR_PERMISSION)
            echo "Permission denied. Check file permissions."
            ;;
        $ERR_CONFIG)
            echo "Configuration failed. Check file permissions and paths."
            ;;
        $ERR_VALIDATION)
            echo "Installation validation failed. Check error messages above."
            ;;
    esac
    
    cleanup_on_error
    exit $error_code
}

cleanup_on_error() {
    log_debug "Cleaning up temporary files..."
    rm -rf "$PLUGIN_DIR/.tmp" 2>/dev/null || true
    rm -f /tmp/terminal-plugin.* 2>/dev/null || true
}

show_usage() {
    cat << EOF
Usage: $SCRIPT_NAME [OPTIONS]

Complete automated installation for Obsidian Terminal integration with Claude Projects.

Options:
  --headless        Run without user interaction
  --force           Force reinstall even if already installed
  --skip-obsidian   Skip Obsidian plugin installation
  --skip-validation Skip validation tests
  --verbose         Show detailed output
  --help           Show this help message

Examples:
  # Interactive installation
  ./$SCRIPT_NAME

  # Headless CI/CD installation
  ./$SCRIPT_NAME --headless

  # Force reinstall
  ./$SCRIPT_NAME --force

EOF
}

#============================================================================
# Phase 1: Environment Detection
#============================================================================

detect_environment() {
    show_progress 1 "Detecting environment..."
    
    # Detect framework root
    FRAMEWORK_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
    log_debug "Framework root: $FRAMEWORK_ROOT"
    
    # Detect operating system
    detect_os
    
    # Detect Obsidian installation
    detect_obsidian
    
    # Detect Claude Code installation
    detect_claude
    
    # Detect npm installation
    detect_npm
    
    log_info "Environment detection complete"
}

detect_os() {
    case "$(uname -s)" in
        Darwin*) OS="macOS" ;;
        Linux*)  OS="Linux" ;;
        MINGW*|CYGWIN*|MSYS*) OS="Windows" ;;
        *) OS="Unknown" ;;
    esac
    log_debug "Operating System: $OS"
}

detect_obsidian() {
    local obsidian_paths=(
        "$HOME/Library/Application Support/obsidian"
        "$HOME/.config/obsidian"
        "$APPDATA/obsidian"
        "$FRAMEWORK_ROOT/.obsidian"
    )
    
    for path in "${obsidian_paths[@]}"; do
        if [[ -d "$path" ]] || [[ -f "$path" ]]; then
            OBSIDIAN_DIR="$path"
            log_debug "Obsidian directory: $OBSIDIAN_DIR"
            return 0
        fi
    done
    
    OBSIDIAN_DIR="$FRAMEWORK_ROOT/.obsidian"
    log_debug "Using vault-specific Obsidian directory: $OBSIDIAN_DIR"
    return 0
}

detect_claude() {
    local claude_commands=("claude" "claude-code" "@anthropic-ai/claude-code")
    
    for cmd in "${claude_commands[@]}"; do
        if command -v "$cmd" &>/dev/null; then
            CLAUDE_CMD="$cmd"
            CLAUDE_PATH=$(command -v "$cmd")
            log_debug "Claude command: $CLAUDE_CMD at $CLAUDE_PATH"
            return 0
        fi
    done
    
    log_debug "Claude not found in PATH"
    return 1
}

detect_npm() {
    if command -v npm &>/dev/null; then
        NPM_PREFIX=$(npm config get prefix 2>/dev/null || echo "/usr/local")
        log_debug "npm prefix: $NPM_PREFIX"
        return 0
    fi
    log_debug "npm not found"
    return 1
}

#============================================================================
# Phase 2: Prerequisites Check
#============================================================================

check_prerequisites() {
    show_progress 2 "Checking prerequisites..."
    
    local errors=()
    
    # Node.js version check
    if command -v node &>/dev/null; then
        local required_major=18
        local current_version=$(node --version | sed 's/v//' | cut -d. -f1)
        
        if [[ $current_version -lt $required_major ]]; then
            errors+=("Node.js $required_major+ required (found v$current_version)")
        fi
    else
        errors+=("Node.js is not installed")
    fi
    
    # Git availability
    if ! command -v git &>/dev/null; then
        errors+=("Git is not installed")
    fi
    
    # Framework structure
    local required_dirs=("projects" ".claude")
    for dir in "${required_dirs[@]}"; do
        if [[ ! -d "$FRAMEWORK_ROOT/$dir" ]]; then
            errors+=("Missing required directory: $dir")
        fi
    done
    
    # Report errors
    if [[ ${#errors[@]} -gt 0 ]]; then
        log_error "Prerequisites check failed:"
        for error in "${errors[@]}"; do
            echo "  ❌ $error"
        done
        handle_error $ERR_PREREQ "Prerequisites not met"
    fi
    
    log_info "Prerequisites check passed"
}

#============================================================================
# Phase 3: Plugin Installation
#============================================================================

install_terminal_plugin() {
    if [ "$SKIP_OBSIDIAN" = true ]; then
    PLUGIN_DIR="$FRAMEWORK_ROOT/.obsidian/plugins/terminal"
        log_info "Skipping Obsidian plugin installation"
        return 0
    fi
    
    show_progress 3 "Installing Terminal plugin..."
    
    PLUGIN_DIR="$FRAMEWORK_ROOT/.obsidian/plugins/terminal"
    
    # Create plugin directory
    mkdir -p "$PLUGIN_DIR"
    
    # Download plugin files
    download_plugin
    
    # Verify installation
    verify_plugin
    
    # Enable plugin
    enable_plugin
    
    log_info "Terminal plugin installed and enabled"
}

download_plugin() {
    local PLUGIN_REPO="https://github.com/polyipseity/obsidian-terminal"
    
    log_debug "Downloading Terminal plugin from GitHub..."
    
    # Try to download from releases first
    local release_url="$PLUGIN_REPO/releases/latest"
    local download_url
    
    if command -v curl &>/dev/null; then
        download_url=$(curl -sL "$release_url" | grep -o 'https://[^"]*terminal[^"]*\.zip' | head -1)
    fi
    
    if [[ -n "$download_url" ]]; then
        log_debug "Downloading from: $download_url"
        curl -L "$download_url" -o /tmp/terminal-plugin.zip
        unzip -o /tmp/terminal-plugin.zip -d "$PLUGIN_DIR"
        rm /tmp/terminal-plugin.zip
    else
        # Fallback: download individual files
        download_plugin_files
    fi
}

download_plugin_files() {
    log_debug "Downloading individual plugin files..."
    
    local base_url="https://raw.githubusercontent.com/polyipseity/obsidian-terminal/main"
    local files=("manifest.json" "main.js" "styles.css")
    
    for file in "${files[@]}"; do
        log_debug "Downloading $file..."
        curl -L "$base_url/$file" -o "$PLUGIN_DIR/$file" || true
    done
}

verify_plugin() {
    local required_files=("manifest.json" "main.js")
    
    for file in "${required_files[@]}"; do
        if [[ ! -f "$PLUGIN_DIR/$file" ]]; then
            handle_error $ERR_DOWNLOAD "Plugin file missing: $file"
        fi
    done
    
    # Verify manifest.json is valid JSON
    if command -v python3 &>/dev/null; then
        if ! python3 -m json.tool "$PLUGIN_DIR/manifest.json" &>/dev/null; then
            handle_error $ERR_DOWNLOAD "Invalid manifest.json"
        fi
    fi
    
    log_debug "Plugin files verified"
}

enable_plugin() {
    local plugins_config="$FRAMEWORK_ROOT/.obsidian/community-plugins.json"
    
    if [[ -f "$plugins_config" ]]; then
        # Add terminal to enabled plugins using Python
        if command -v python3 &>/dev/null; then
            python3 << EOF
import json
try:
    with open('$plugins_config', 'r') as f:
        plugins = json.load(f)
    if not isinstance(plugins, list):
        plugins = []
    if 'terminal' not in plugins:
        plugins.append('terminal')
    with open('$plugins_config', 'w') as f:
        json.dump(plugins, f, indent=2)
except:
    with open('$plugins_config', 'w') as f:
        json.dump(['terminal'], f, indent=2)
EOF
        fi
    else
        # Create new config
        echo '["terminal"]' > "$plugins_config"
    fi
    
    log_debug "Plugin enabled in community-plugins.json"
}

#============================================================================
# Phase 4: Configuration Generation
#============================================================================

generate_configurations() {
    show_progress 4 "Generating configurations..."
    
    # Configure hidden files visibility
    configure_hidden_files
    
    # Create domain selector script
    create_domain_selector
    
    # Generate terminal profile
    create_terminal_profile
    
    # Setup MCP configuration
    create_mcp_config
    
    # Generate output-style configurations
    generate_output_styles
    
    log_info "Configurations generated"
}

configure_hidden_files() {
    local app_json="$FRAMEWORK_ROOT/.obsidian/app.json"
    
    log_debug "Configuring Obsidian to show hidden files..."
    
    if [[ ! -f "$app_json" ]]; then
        # Create with defaults
        cat > "$app_json" << 'EOF'
{
  "showUnsupportedFiles": true,
  "userIgnoreFilters": [],
  "alwaysUpdateLinks": true,
  "attachmentFolderPath": "./attachments",
  "showLineNumber": true,
  "showIndentGuide": true
}
EOF
        log_debug "Created app.json with hidden files enabled"
    else
        # Update existing file
        if command -v python3 &>/dev/null; then
            python3 << EOF
import json
try:
    with open('$app_json', 'r') as f:
        config = json.load(f)
    config['showUnsupportedFiles'] = True
    with open('$app_json', 'w') as f:
        json.dump(config, f, indent=2)
except:
    # Create new file if parsing fails
    config = {"showUnsupportedFiles": True}
    with open('$app_json', 'w') as f:
        json.dump(config, f, indent=2)
EOF
            log_debug "Updated app.json to show hidden files"
        fi
    fi
}

create_domain_selector() {
    cat > "$PLUGIN_DIR/claude-domain-selector.sh" << 'SELECTOR_EOF'
#!/bin/bash
# claude-domain-selector.sh
# Interactive domain selector with automatic output-style loading

set -e

# Configuration
CLAUDE_PROJECTS_ROOT="${CLAUDE_PROJECTS_ROOT:-$HOME/GitHub/claude-projects}"
CLAUDE_CMD=""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

show_header() {
    cat << 'EOF'
╔════════════════════════════════════════╗
║      PROJECTS with claude code         ║
║         Domain Selector v1.0           ║
╚════════════════════════════════════════╝
EOF
}

detect_domains() {
    local domains=()
    local projects_dir="$CLAUDE_PROJECTS_ROOT/projects"
    
    if [[ ! -d "$projects_dir" ]]; then
        echo "projects"
        return
    fi
    
    for dir in "$projects_dir"/*; do
        if [[ -d "$dir" && -f "$dir/CLAUDE.md" ]]; then
            domain_name=$(basename "$dir")
            domains+=("$domain_name")
        fi
    done
    
    printf '%s\n' "${domains[@]}"
}

get_output_style() {
    local domain=$1
    local claude_md="$CLAUDE_PROJECTS_ROOT/projects/$domain/CLAUDE.md"
    
    if [[ -f "$claude_md" ]]; then
        style=$(grep -E "^\*\*Style:\*\*" "$claude_md" | sed 's/\*\*Style:\*\*//' | xargs || echo "")
        echo "${style:-$domain}"
    else
        echo "$domain"
    fi
}

setup_claude_path() {
    local claude_locations=(
        "/usr/local/bin/claude"
        "$HOME/.npm-global/bin/claude"
        "$HOME/.local/bin/claude"
        "/opt/homebrew/bin/claude"
        "$(npm config get prefix 2>/dev/null)/bin/claude"
    )
    
    for location in "${claude_locations[@]}"; do
        if [[ -x "$location" ]]; then
            CLAUDE_CMD="$location"
            return 0
        fi
    done
    
    if command -v claude &>/dev/null; then
        CLAUDE_CMD="claude"
        return 0
    fi
    
    return 1
}

display_menu() {
    clear
    show_header
    echo ""
    
    local domains
    readarray -t domains < <(detect_domains)
    
    echo "Available Domains:"
    echo "──────────────────"
    
    local i=1
    for domain in "${domains[@]}"; do
        if [[ "$domain" != "projects" ]]; then
            style=$(get_output_style "$domain")
            printf "  %d) %-30s [%s]\n" "$i" "$domain" "$style"
            ((i++))
        fi
    done
    
    echo ""
    echo "  Enter) Framework Root"
    echo "  Q)     Quit"
    echo ""
    echo -n "Select domain (1-$((i-1))): "
}

launch_claude_with_style() {
    local domain=$1
    local style=$2
    
    # Set working directory
    if [[ -n "$domain" ]]; then
        cd "$CLAUDE_PROJECTS_ROOT/projects/$domain"
    else
        cd "$CLAUDE_PROJECTS_ROOT"
    fi
    
    # Create temporary settings if needed
    if [[ -n "$style" ]]; then
        mkdir -p .claude
        cat > .claude/settings.local.json <<EOF
{
    "outputStyle": "$style"
}
EOF
    fi
    
    # Launch Claude Code
    echo "Launching Claude Code..."
    echo "Domain: ${domain:-Framework Root}"
    echo "Style: ${style:-default}"
    echo "──────────────────────────"
    
    exec "$CLAUDE_CMD"
}

main() {
    # Setup environment
    setup_claude_path || {
        echo -e "${RED}Error: Claude Code not found${NC}"
        echo "Install with: npm install -g @anthropic-ai/claude-code"
        exit 1
    }
    
    # Interactive selection loop
    while true; do
        display_menu
        
        local domains
        readarray -t domains < <(detect_domains)
        
        read -r selection
        
        case "$selection" in
            q|Q)
                echo "Goodbye!"
                exit 0
                ;;
            "")
                launch_claude_with_style "" "claude-projects"
                ;;
            [1-9]|[1-9][0-9])
                local filtered_domains=()
                for domain in "${domains[@]}"; do
                    if [[ "$domain" != "projects" ]]; then
                        filtered_domains+=("$domain")
                    fi
                done
                
                if [[ $selection -le ${#filtered_domains[@]} ]]; then
                    domain="${filtered_domains[$((selection-1))]}"
                    style=$(get_output_style "$domain")
                    launch_claude_with_style "$domain" "$style"
                else
                    echo "Invalid selection"
                    sleep 1
                fi
                ;;
            *)
                echo "Invalid selection"
                sleep 1
                ;;
        esac
    done
}

# Run main function
main "$@"
SELECTOR_EOF
    
    chmod +x "$PLUGIN_DIR/claude-domain-selector.sh"
    log_debug "Created domain selector script"
}

create_terminal_profile() {
    cat > "$PLUGIN_DIR/data.json" << EOF
{
  "profiles": {
    "claudeTerminal": {
      "name": "Claude Terminal",
      "executable": "$PLUGIN_DIR/claude-domain-selector.sh",
      "platforms": {
        "darwin": true,
        "linux": true,
        "win32": false
      },
      "terminalOptions": {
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
        "cursorBlink": true,
        "scrollback": 10000,
        "allowTransparency": false
      },
      "args": [],
      "restoreHistory": true,
      "type": "integrated"
    }
  },
  "defaultProfile": "claudeTerminal"
}
EOF
    
    log_debug "Created terminal profile configuration"
}

create_mcp_config() {
    local mcp_config="$FRAMEWORK_ROOT/.mcp.json"
    
    if [[ ! -f "$mcp_config" ]]; then
        cat > "$mcp_config" << 'EOF'
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
    }
  }
}
EOF
        log_debug "Created MCP configuration"
    else
        log_debug "MCP configuration already exists"
    fi
}

generate_output_styles() {
    local projects_dir="$FRAMEWORK_ROOT/projects"
    
    if [[ ! -d "$projects_dir" ]]; then
        log_debug "No projects directory found, skipping output-style generation"
        return
    fi
    
    for domain_dir in "$projects_dir"/*; do
        if [[ -d "$domain_dir" && -f "$domain_dir/CLAUDE.md" ]]; then
            local domain=$(basename "$domain_dir")
            local style=$(grep "**Style:**" "$domain_dir/CLAUDE.md" | sed 's/.*\*\*Style:\*\*//' | xargs || echo "")
            
            if [[ -n "$style" ]]; then
                mkdir -p "$domain_dir/.claude"
                cat > "$domain_dir/.claude/settings.local.json" << EOF
{
  "outputStyle": "$style"
}
EOF
                log_debug "Generated output-style config for $domain: $style"
            fi
        fi
    done
}

#============================================================================
# Phase 5: PATH Configuration
#============================================================================

configure_paths() {
    show_progress 5 "Configuring paths..."
    
    # Update shell configurations
    update_shell_config
    
    # Create launcher scripts
    create_launchers
    
    log_info "Path configuration complete"
}

update_shell_config() {
    local shell_configs=(
        "$HOME/.zshrc"
        "$HOME/.bashrc"
        "$HOME/.profile"
        "$HOME/.zprofile"
    )
    
    for config in "${shell_configs[@]}"; do
        if [[ -f "$config" ]]; then
            if ! grep -q "CLAUDE_PROJECTS_ROOT" "$config"; then
                cat >> "$config" << EOF

# Claude Projects Configuration
export CLAUDE_PROJECTS_ROOT="$FRAMEWORK_ROOT"
export PATH="\$HOME/.local/bin:\$PATH"
EOF
                log_debug "Updated $config"
            fi
        fi
    done
}

create_launchers() {
    mkdir -p "$HOME/.local/bin"
    
    # Claude terminal launcher
    cat > "$HOME/.local/bin/claude-terminal" << EOF
#!/bin/bash
cd "$FRAMEWORK_ROOT"
exec "$CLAUDE_CMD"
EOF
    chmod +x "$HOME/.local/bin/claude-terminal"
    
    log_debug "Created launcher scripts"
}

#============================================================================
# Phase 6: Template Creation
#============================================================================

create_templates() {
    show_progress 6 "Creating templates..."
    
    local template_dir="$FRAMEWORK_ROOT/templates/obsidian-terminal"
    mkdir -p "$template_dir"
    
    # Create data.json template
    cat > "$template_dir/data.json.template" << 'EOF'
{
  "profiles": {
    "claudeTerminal": {
      "name": "Claude Terminal",
      "executable": "{PLUGIN_DIR}/claude-domain-selector.sh",
      "platforms": {
        "darwin": true,
        "linux": true,
        "win32": false
      },
      "terminalOptions": {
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
      "args": [],
      "restoreHistory": true,
      "rightClickAction": "copyPaste",
      "successExitCodes": [
        "0",
        "SIGINT", 
        "SIGTERM"
      ],
      "type": "integrated",
      "useWin32Conhost": false
    }
  },
  "defaultProfile": "claudeTerminal"
}
EOF
    
    log_info "Templates created"
}

#============================================================================
# Phase 7: Validation
#============================================================================

validate_installation() {
    if [ "$SKIP_VALIDATION" = true ]; then
        log_info "Skipping validation"
        return 0
    fi
    
    show_progress 7 "Validating installation..."
    
    local validation_results=()
    local validation_passed=true
    
    # Test plugin installation
    if [[ -f "$PLUGIN_DIR/manifest.json" ]]; then
        validation_results+=("✅ Plugin installed")
    else
        validation_results+=("❌ Plugin not found")
        validation_passed=false
    fi
    
    # Test Claude execution
    if [[ -n "$CLAUDE_CMD" ]] && "$CLAUDE_CMD" --version &>/dev/null; then
        validation_results+=("✅ Claude Code works")
    else
        validation_results+=("❌ Claude Code not working")
        validation_passed=false
    fi
    
    # Test domain selector
    if [[ -x "$PLUGIN_DIR/claude-domain-selector.sh" ]]; then
        validation_results+=("✅ Domain selector ready")
    else
        validation_results+=("❌ Domain selector not executable")
        validation_passed=false
    fi
    
    # Test configurations
    local configs_ok=true
    [[ -f "$PLUGIN_DIR/data.json" ]] || configs_ok=false
    [[ -f "$FRAMEWORK_ROOT/.mcp.json" ]] || configs_ok=false
    [[ -f "$FRAMEWORK_ROOT/.obsidian/app.json" ]] || configs_ok=false
    
    if $configs_ok; then
        validation_results+=("✅ Configurations created")
    else
        validation_results+=("❌ Configurations missing")
        validation_passed=false
    fi
    
    # Test hidden files configuration
    validate_hidden_files_config
    
    # Report results
    echo ""
    echo "Validation Results:"
    for result in "${validation_results[@]}"; do
        echo "  $result"
    done
    
    if ! $validation_passed; then
        handle_error $ERR_VALIDATION "Installation validation failed"
    fi
    
    log_info "Validation complete"
}

validate_hidden_files_config() {
    local app_json="$FRAMEWORK_ROOT/.obsidian/app.json"
    
    if [[ -f "$app_json" ]]; then
        if grep -q '"showUnsupportedFiles".*true' "$app_json"; then
            validation_results+=("✅ Hidden files enabled")
        else
            validation_results+=("❌ Hidden files NOT enabled")
            validation_passed=false
        fi
    else
        validation_results+=("⚠️  app.json not found")
    fi
    
    # Check if critical hidden directories exist
    local hidden_dirs=(".claude" ".obsidian")
    for dir in "${hidden_dirs[@]}"; do
        if [[ -d "$FRAMEWORK_ROOT/$dir" ]]; then
            log_debug "$dir/ directory exists"
        else
            validation_results+=("❌ $dir/ directory missing")
            validation_passed=false
        fi
    done
}

#============================================================================
# Success Reporting
#============================================================================

report_success() {
    echo ""
    cat << 'SUCCESS'
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ Installation Complete!

Obsidian Terminal has been successfully configured with Claude Projects integration.

Next Steps:
1. Open Obsidian
2. Enable the Terminal plugin (if not auto-enabled)
3. Open terminal with Ctrl/Cmd + `
4. Select "Claude Terminal" profile
5. Choose your domain and start coding!

⚠️  IMPORTANT: Restart Obsidian for all changes to take effect

Quick Test:
  Open Obsidian and look for:
  - .claude/ directory (framework components)
  - .obsidian/ directory (Obsidian settings)
  - .mcp.json (MCP configuration)

Documentation:
  https://github.com/claude-projects/framework

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SUCCESS
}

#============================================================================
# Command Line Parsing
#============================================================================

parse_arguments() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --headless)
                HEADLESS_MODE=true
                shift
                ;;
            --force)
                FORCE_INSTALL=true
                shift
                ;;
            --skip-obsidian)
                SKIP_OBSIDIAN=true
                shift
                ;;
            --skip-validation)
                SKIP_VALIDATION=true
                shift
                ;;
            --verbose)
                VERBOSE=true
                shift
                ;;
            --help)
                show_usage
                exit 0
                ;;
            *)
                echo "Unknown option: $1"
                show_usage
                exit 1
                ;;
        esac
    done
}

#============================================================================
# Main Function
#============================================================================

main() {
    # Parse command line arguments
    parse_arguments "$@"
    
    # Show header unless in headless mode
    if [ "$HEADLESS_MODE" = false ]; then
        show_header
    fi
    
    # Check if already installed and not forcing
    if [ "$FORCE_INSTALL" = false ] && [[ -f "$FRAMEWORK_ROOT/.obsidian/plugins/terminal/claude-domain-selector.sh" ]]; then
        log_warn "Installation already detected. Use --force to reinstall."
        exit 0
    fi
    
    # Execute installation phases
    detect_environment
    check_prerequisites
    install_terminal_plugin
    generate_configurations
    configure_paths
    create_templates
    validate_installation
    
    # Report success
    report_success
}

# Set up error handling
trap 'handle_error $? "Unexpected error occurred"' ERR

# Run main function with all arguments
main "$@"
