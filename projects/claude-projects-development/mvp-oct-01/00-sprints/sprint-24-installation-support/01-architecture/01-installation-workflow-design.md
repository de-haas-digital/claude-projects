# Installation Workflow Architecture

## Overview

Enable Claude Code to install claude-projects framework from two GitHub repositories:
- **Public**: `https://github.com/claude-projects/framework` (for all users)
- **Private**: `https://github.com/claude-projects/builder` (for framework builders)

## Installation Approaches

### 1. README-Driven Installation (Recommended)

Each repository contains installation instructions that Claude Code can execute:

```markdown
# In framework/README.md or builder/README.md

## Quick Install with Claude Code

Ask Claude: "Install claude-projects from this repository"

Claude will then:
1. Clone this repository
2. Run the installation script
3. Set up required infrastructure
4. Verify the installation
```

### 2. Installation Script Architecture

```bash
framework/
├── README.md                    # User-facing instructions
├── install.sh                   # Main installation script
├── .claude/
│   ├── install/
│   │   ├── bootstrap.sh        # Bootstrap minimal setup
│   │   ├── detect.sh           # Detect existing setup
│   │   ├── prerequisites.sh    # Check/install prerequisites
│   │   └── verify.sh           # Verify installation
│   └── templates/
│       ├── CLAUDE.md           # Template for user's CLAUDE.md
│       ├── settings.json       # Default settings
│       └── initial-style.md    # Starter output-style
```

## Installation Flow

### Phase 1: Detection & Prerequisites

```bash
# detect.sh - Check existing environment
detect_existing_setup() {
    # Check for existing claude-projects
    if [ -d "$HOME/GitHub/claude-projects" ]; then
        echo "Found existing installation"
        return 0
    fi

    # Check for Obsidian
    if command -v obsidian &> /dev/null; then
        echo "Obsidian detected"
    else
        echo "Obsidian not found - installation required"
    fi

    # Check Claude Code version
    claude --version || echo "Claude Code verification needed"
}
```

### Phase 2: Infrastructure Setup

```bash
# prerequisites.sh - Install required tools
install_infrastructure() {
    # 1. Obsidian Installation
    case "$OSTYPE" in
        darwin*)
            echo "brew install --cask obsidian"
            ;;
        linux*)
            echo "Download from obsidian.md"
            ;;
    esac

    # 2. Create directory structure
    mkdir -p "$HOME/GitHub/claude-projects/{projects,ops,.claude}"

    # 3. Git repository setup
    cd "$HOME/GitHub/claude-projects"
    git init
    git remote add framework https://github.com/claude-projects/framework
    git remote add builder https://github.com/claude-projects/builder  # if authorized
}
```

### Phase 3: Component Deployment

```bash
# bootstrap.sh - Deploy essential components
bootstrap_framework() {
    local INSTALL_DIR="$HOME/GitHub/claude-projects"

    # Deploy core CLAUDE.md
    cp .claude/templates/CLAUDE.md "$INSTALL_DIR/CLAUDE.md"

    # Create minimal .claude structure
    mkdir -p "$INSTALL_DIR/.claude/{agents,hooks,output-styles,commands}"

    # Deploy essential components
    cp .claude/templates/settings.json "$INSTALL_DIR/.claude/settings.json"
    cp .claude/templates/initial-style.md "$INSTALL_DIR/.claude/output-styles/framework.md"

    # Set up Obsidian vault
    setup_obsidian_vault "$INSTALL_DIR"
}
```

### Phase 4: Obsidian Configuration

```bash
# obsidian_setup.sh - Configure Obsidian vault
setup_obsidian_vault() {
    local VAULT_DIR="$1"

    # Create Obsidian configuration
    mkdir -p "$VAULT_DIR/.obsidian/plugins"

    # Install Terminal plugin (for Claude Code integration)
    install_obsidian_plugin "terminal" "$VAULT_DIR"

    # Install Show Hidden Files plugin
    install_obsidian_plugin "show-hidden-files" "$VAULT_DIR"

    # Configure workspace
    create_obsidian_workspace "$VAULT_DIR"
}

install_obsidian_plugin() {
    local PLUGIN_NAME="$1"
    local VAULT_DIR="$2"
    local PLUGIN_DIR="$VAULT_DIR/.obsidian/plugins/$PLUGIN_NAME"

    # Clone or download plugin
    case "$PLUGIN_NAME" in
        "terminal")
            # Download terminal plugin
            mkdir -p "$PLUGIN_DIR"
            # Download main.js, manifest.json, styles.css
            ;;
        "show-hidden-files")
            # Download show-hidden-files plugin
            ;;
    esac
}
```

### Phase 5: Verification

```bash
# verify.sh - Verify installation
verify_installation() {
    local ERRORS=0

    # Check directory structure
    [ -d "$HOME/GitHub/claude-projects" ] || ((ERRORS++))
    [ -f "$HOME/GitHub/claude-projects/CLAUDE.md" ] || ((ERRORS++))
    [ -d "$HOME/GitHub/claude-projects/.claude" ] || ((ERRORS++))

    # Check Claude Code integration
    claude doctor || ((ERRORS++))

    # Check Obsidian vault
    [ -d "$HOME/GitHub/claude-projects/.obsidian" ] || ((ERRORS++))

    if [ $ERRORS -eq 0 ]; then
        echo "✅ Installation verified successfully"
        return 0
    else
        echo "⚠️ Installation has $ERRORS issues"
        return 1
    fi
}
```

## Claude Code Interaction Pattern

### User Experience Flow

1. **User clones repository**:
   ```bash
   git clone https://github.com/claude-projects/framework
   cd framework
   ```

2. **User asks Claude**:
   ```
   "Install claude-projects from this repository"
   ```

3. **Claude reads README.md** and executes:
   ```bash
   # Claude detects install.sh
   chmod +x install.sh
   ./install.sh
   ```

4. **Claude guides through interactive setup**:
   - Checks prerequisites
   - Installs missing components
   - Configures Obsidian
   - Verifies installation

### Builder Repository Extension

For authorized builders with access to private repo:

```bash
# Additional builder-specific components
builder/
├── .claude/
│   ├── agents/          # Advanced builder agents
│   ├── hooks/           # Development hooks
│   └── output-styles/   # Builder-specific styles
```

## Error Recovery

### Common Issues & Solutions

| Issue | Detection | Solution |
|-------|-----------|----------|
| No Obsidian | `command -v obsidian` fails | Provide platform-specific install instructions |
| No Git | `git --version` fails | Install git first |
| Permission denied | Script execution fails | `chmod +x` scripts |
| Existing installation | Directory exists | Offer upgrade vs fresh install |
| Network issues | Git clone fails | Provide offline installation option |

## Security Considerations

1. **Public Repository**:
   - No sensitive information
   - Safe defaults only
   - Clear documentation

2. **Private Repository**:
   - GitHub authentication required
   - Additional verification steps
   - Builder-only components

3. **Installation Script Safety**:
   - No sudo without explicit user consent
   - Confirm before system modifications
   - Rollback capability

## Success Metrics

- [ ] Single command installation works
- [ ] All prerequisites detected/installed
- [ ] Obsidian vault configured correctly
- [ ] Claude Code can use installed framework
- [ ] Verification passes all checks