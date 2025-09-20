# Infrastructure Detection & Installation Design

## Component Detection Strategy

### 1. Environment Detection Matrix

| Component | Detection Method | Required | Installation Method |
|-----------|-----------------|----------|-------------------|
| Claude Code | `claude --version` | Yes | Pre-requisite |
| Git | `git --version` | Yes | Package manager |
| Obsidian | Platform-specific | Recommended | Download/brew |
| GitHub CLI | `gh --version` | Builder only | Package manager |
| Node.js | `node --version` | For plugins & MCP | Package manager |
| Python 3.9+ | `python3 --version` | Consultants | System/pyenv |
| MCP Servers | `.mcp.json` check | Consultants | npm install |
| Claude API Key | Env var check | Consultants | User config |

### 2. Platform-Specific Detection

```bash
#!/bin/bash
# detect.sh - Comprehensive environment detection

detect_platform() {
    case "$OSTYPE" in
        darwin*)
            PLATFORM="macos"
            PACKAGE_MANAGER="brew"
            OBSIDIAN_PATH="/Applications/Obsidian.app"
            ;;
        linux*)
            PLATFORM="linux"
            if command -v apt &>/dev/null; then
                PACKAGE_MANAGER="apt"
            elif command -v yum &>/dev/null; then
                PACKAGE_MANAGER="yum"
            fi
            OBSIDIAN_PATH="$HOME/.local/bin/obsidian"
            ;;
        msys*|cygwin*|mingw*)
            PLATFORM="windows"
            PACKAGE_MANAGER="choco"
            OBSIDIAN_PATH="/c/Program Files/Obsidian/Obsidian.exe"
            ;;
    esac

    echo "Platform: $PLATFORM"
    echo "Package Manager: $PACKAGE_MANAGER"
}
```

### 3. Claude Code Integration Check

```bash
#!/bin/bash
# claude-check.sh - Verify Claude Code setup

check_claude_code() {
    local STATUS=0

    # 1. Check Claude Code installation
    if ! command -v claude &>/dev/null; then
        echo "❌ Claude Code not found"
        echo "   Please install: https://claude.ai/download"
        return 1
    fi

    # 2. Check Claude Code version
    CLAUDE_VERSION=$(claude --version 2>/dev/null)
    echo "✅ Claude Code version: $CLAUDE_VERSION"

    # 3. Run Claude doctor
    echo "Running Claude Code diagnostics..."
    if ! claude doctor &>/dev/null; then
        echo "⚠️ Claude Code configuration issues detected"
        ((STATUS++))
    fi

    # 4. Check API key configuration
    if [ -z "$ANTHROPIC_API_KEY" ] && [ ! -f "$HOME/.claude/config.json" ]; then
        echo "⚠️ Claude Code API key not configured"
        echo "   Run: claude login"
        ((STATUS++))
    fi

    return $STATUS
}
```

### 4. Obsidian Detection & Installation

```bash
#!/bin/bash
# obsidian-setup.sh - Detect and install Obsidian

detect_obsidian() {
    # Platform-specific detection
    case "$PLATFORM" in
        macos)
            if [ -d "/Applications/Obsidian.app" ]; then
                echo "✅ Obsidian found"
                return 0
            fi
            ;;
        linux)
            if command -v obsidian &>/dev/null; then
                echo "✅ Obsidian found"
                return 0
            fi
            ;;
        windows)
            if [ -f "/c/Program Files/Obsidian/Obsidian.exe" ]; then
                echo "✅ Obsidian found"
                return 0
            fi
            ;;
    esac

    echo "❌ Obsidian not found"
    return 1
}

install_obsidian() {
    echo "📦 Installing Obsidian..."

    case "$PLATFORM" in
        macos)
            if command -v brew &>/dev/null; then
                echo "Using Homebrew..."
                brew install --cask obsidian
            else
                echo "Download from: https://obsidian.md/download"
                open "https://obsidian.md/download"
            fi
            ;;
        linux)
            # AppImage installation
            wget -O /tmp/Obsidian.AppImage \
                "https://github.com/obsidianmd/obsidian-releases/releases/download/v1.5.3/Obsidian-1.5.3.AppImage"
            chmod +x /tmp/Obsidian.AppImage
            mv /tmp/Obsidian.AppImage "$HOME/.local/bin/obsidian"
            ;;
        windows)
            echo "Download from: https://obsidian.md/download"
            start "https://obsidian.md/download"
            ;;
    esac
}
```

### 5. Git Repository Detection

```bash
#!/bin/bash
# git-setup.sh - Git repository management

detect_git_setup() {
    local BASE_DIR="$HOME/GitHub/claude-projects"

    # Check if Git is installed
    if ! command -v git &>/dev/null; then
        echo "❌ Git not installed"
        install_git
        return $?
    fi

    # Check existing repository
    if [ -d "$BASE_DIR/.git" ]; then
        echo "✅ Git repository exists"

        # Check remotes
        cd "$BASE_DIR"
        if git remote -v | grep -q "framework"; then
            echo "✅ Framework remote configured"
        else
            echo "➕ Adding framework remote"
            git remote add framework https://github.com/claude-projects/framework
        fi

        if git remote -v | grep -q "builder"; then
            echo "✅ Builder remote configured"
        fi
    else
        echo "➕ Initializing git repository"
        mkdir -p "$BASE_DIR"
        cd "$BASE_DIR"
        git init
        git remote add framework https://github.com/claude-projects/framework
    fi
}

install_git() {
    case "$PACKAGE_MANAGER" in
        brew)
            brew install git
            ;;
        apt)
            sudo apt update && sudo apt install -y git
            ;;
        yum)
            sudo yum install -y git
            ;;
        choco)
            choco install git -y
            ;;
    esac
}
```

### 6. Plugin Detection System

```bash
#!/bin/bash
# plugin-detect.sh - Obsidian plugin detection

detect_obsidian_plugins() {
    local VAULT_DIR="$1"
    local REQUIRED_PLUGINS=("terminal" "show-hidden-files")
    local MISSING_PLUGINS=()

    echo "🔍 Checking Obsidian plugins..."

    for plugin in "${REQUIRED_PLUGINS[@]}"; do
        if [ -d "$VAULT_DIR/.obsidian/plugins/$plugin" ]; then
            echo "✅ Plugin found: $plugin"
        else
            echo "❌ Plugin missing: $plugin"
            MISSING_PLUGINS+=("$plugin")
        fi
    done

    if [ ${#MISSING_PLUGINS[@]} -gt 0 ]; then
        echo "Installing missing plugins..."
        for plugin in "${MISSING_PLUGINS[@]}"; do
            install_obsidian_plugin "$plugin" "$VAULT_DIR"
        done
    fi
}

install_obsidian_plugin() {
    local PLUGIN_NAME="$1"
    local VAULT_DIR="$2"
    local PLUGIN_DIR="$VAULT_DIR/.obsidian/plugins/$PLUGIN_NAME"

    mkdir -p "$PLUGIN_DIR"

    case "$PLUGIN_NAME" in
        "terminal")
            # Download Terminal plugin from GitHub
            echo "📥 Downloading Terminal plugin..."
            wget -q -O "$PLUGIN_DIR/main.js" \
                "https://raw.githubusercontent.com/polyipseity/obsidian-terminal/main/main.js"
            wget -q -O "$PLUGIN_DIR/manifest.json" \
                "https://raw.githubusercontent.com/polyipseity/obsidian-terminal/main/manifest.json"
            wget -q -O "$PLUGIN_DIR/styles.css" \
                "https://raw.githubusercontent.com/polyipseity/obsidian-terminal/main/styles.css"
            ;;
        "show-hidden-files")
            # Download Show Hidden Files plugin
            echo "📥 Downloading Show Hidden Files plugin..."
            # Similar download commands
            ;;
    esac

    echo "✅ Installed: $PLUGIN_NAME"
}
```

## Comprehensive Detection Flow

```bash
#!/bin/bash
# main-detect.sh - Main detection orchestrator

run_infrastructure_detection() {
    echo "🔍 Claude Projects Infrastructure Detection"
    echo "==========================================="

    local ISSUES=0

    # 1. Platform detection
    detect_platform

    # 2. Claude Code check (critical)
    if ! check_claude_code; then
        echo "⚠️ Critical: Claude Code setup required"
        ((ISSUES++))
    fi

    # 3. Git check (critical)
    if ! detect_git_setup; then
        echo "⚠️ Critical: Git setup required"
        ((ISSUES++))
    fi

    # 4. Obsidian check (recommended)
    if ! detect_obsidian; then
        echo "ℹ️ Recommended: Obsidian for visual editing"
        read -p "Install Obsidian? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            install_obsidian
        fi
    fi

    # 5. GitHub CLI check (builder only)
    if [ "$INSTALL_TYPE" = "builder" ]; then
        if ! command -v gh &>/dev/null; then
            echo "ℹ️ GitHub CLI required for builder tools"
            install_github_cli
        fi
    fi

    # 6. Directory structure check
    check_directory_structure

    # Summary
    echo ""
    echo "==========================================="
    if [ $ISSUES -eq 0 ]; then
        echo "✅ All infrastructure components ready"
    else
        echo "⚠️ $ISSUES infrastructure issues need attention"
    fi

    return $ISSUES
}
```

## Installation Decision Tree

```mermaid
graph TD
    A[Start Installation] --> B{Claude Code Installed?}
    B -->|No| C[Stop - Prerequisite]
    B -->|Yes| D{Git Installed?}
    D -->|No| E[Install Git]
    E --> F{Platform?}
    F -->|macOS| G[brew install git]
    F -->|Linux| H[apt/yum install git]
    F -->|Windows| I[choco install git]
    D -->|Yes| J{Framework exists?}
    J -->|No| K[Create structure]
    J -->|Yes| L{Obsidian installed?}
    L -->|No| M[Offer installation]
    L -->|Yes| N{Plugins installed?}
    N -->|No| O[Install plugins]
    N -->|Yes| P[Installation complete]
```

## Error Handling

```bash
# error-handler.sh
handle_detection_error() {
    local COMPONENT="$1"
    local ERROR_CODE="$2"

    case "$COMPONENT" in
        "claude")
            echo "❌ Claude Code is required"
            echo "📝 Installation guide: https://claude.ai/download"
            exit 1
            ;;
        "git")
            echo "⚠️ Git installation failed"
            echo "📝 Manual installation required"
            provide_git_instructions
            ;;
        "obsidian")
            echo "ℹ️ Obsidian installation optional"
            echo "📝 You can install it later from: https://obsidian.md"
            ;;
        "plugins")
            echo "⚠️ Plugin installation failed"
            echo "📝 Manual plugin setup needed"
            provide_plugin_instructions
            ;;
    esac
}
```

## Verification Matrix

| Component | Check Method | Success Criteria |
|-----------|-------------|------------------|
| Claude Code | `claude doctor` | Exit code 0 |
| Git | `git status` | Repository initialized |
| Obsidian | File exists | Application found |
| Plugins | Directory exists | Plugin files present |
| Structure | `ls -la` | All directories created |
| Permissions | `test -w` | Write access confirmed |