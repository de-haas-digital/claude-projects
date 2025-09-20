# Obsidian Plugin Automation Design

## Obsidian Integration Architecture

### 1. Vault Configuration Structure

```
claude-projects/                  # This IS the Obsidian vault
├── .obsidian/
│   ├── app.json                  # Core Obsidian settings
│   ├── appearance.json           # Theme settings
│   ├── community-plugins.json    # Enabled plugins list
│   ├── core-plugins.json         # Core plugins config
│   ├── workspace.json            # Workspace layout
│   └── plugins/
│       ├── terminal/             # Terminal plugin for Claude
│       │   ├── main.js
│       │   ├── manifest.json
│       │   ├── styles.css
│       │   └── data.json        # Terminal config
│       └── show-hidden-files/    # Show .claude directory
│           ├── main.js
│           ├── manifest.json
│           └── styles.css
```

### 2. Automated Plugin Installation

```bash
#!/bin/bash
# obsidian-plugin-installer.sh

PLUGIN_REGISTRY=(
    "terminal|polyipseity/obsidian-terminal|Terminal integration for Claude Code"
    "show-hidden-files|x3ns/obsidian-show-hidden-files|Show .claude directories"
)

install_plugin_from_github() {
    local PLUGIN_ID="$1"
    local GITHUB_REPO="$2"
    local VAULT_DIR="$3"
    local PLUGIN_DIR="$VAULT_DIR/.obsidian/plugins/$PLUGIN_ID"

    echo "📦 Installing $PLUGIN_ID..."

    # Create plugin directory
    mkdir -p "$PLUGIN_DIR"

    # Get latest release
    local LATEST_RELEASE=$(curl -s "https://api.github.com/repos/$GITHUB_REPO/releases/latest" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')

    # Download plugin files
    local BASE_URL="https://github.com/$GITHUB_REPO/releases/download/$LATEST_RELEASE"

    # Download main files
    curl -L -o "$PLUGIN_DIR/main.js" "$BASE_URL/main.js"
    curl -L -o "$PLUGIN_DIR/manifest.json" "$BASE_URL/manifest.json"

    # Download styles if exists
    if curl -L --fail -o "$PLUGIN_DIR/styles.css" "$BASE_URL/styles.css" 2>/dev/null; then
        echo "  ✅ Styles downloaded"
    fi

    echo "  ✅ Plugin installed: $PLUGIN_ID"
}
```

### 3. Terminal Plugin Configuration

```bash
#!/bin/bash
# configure-terminal-plugin.sh

configure_terminal_plugin() {
    local VAULT_DIR="$1"
    local TERMINAL_CONFIG="$VAULT_DIR/.obsidian/plugins/terminal/data.json"

    # Create Terminal plugin configuration
    cat > "$TERMINAL_CONFIG" << 'EOF'
{
  "defaultProfile": "claude-code",
  "profiles": {
    "claude-code": {
      "name": "Claude Code",
      "command": "claude",
      "args": [],
      "env": {},
      "cwd": "{{vault}}",
      "icon": "terminal",
      "color": "#00D4FF"
    },
    "bash": {
      "name": "Bash",
      "command": "/bin/bash",
      "args": ["--login"],
      "env": {},
      "cwd": "{{vault}}",
      "icon": "terminal"
    }
  },
  "shortcuts": [
    {
      "name": "Open Claude Code",
      "command": "claude",
      "icon": "bot"
    },
    {
      "name": "Git Status",
      "command": "git status",
      "icon": "git-branch"
    }
  ],
  "appearance": {
    "fontSize": 14,
    "fontFamily": "monospace",
    "theme": "dark"
  }
}
EOF

    echo "✅ Terminal plugin configured for Claude Code"
}
```

### 4. Community Plugins Registration

```bash
#!/bin/bash
# register-plugins.sh

register_community_plugins() {
    local VAULT_DIR="$1"
    local PLUGINS_JSON="$VAULT_DIR/.obsidian/community-plugins.json"

    # Create or update community-plugins.json
    cat > "$PLUGINS_JSON" << 'EOF'
[
  "terminal",
  "show-hidden-files"
]
EOF

    echo "✅ Community plugins registered"
}
```

### 5. Workspace Configuration

```bash
#!/bin/bash
# configure-workspace.sh

setup_obsidian_workspace() {
    local VAULT_DIR="$1"
    local WORKSPACE_CONFIG="$VAULT_DIR/.obsidian/workspace.json"

    # Create default workspace with Claude Projects layout
    cat > "$WORKSPACE_CONFIG" << 'EOF'
{
  "main": {
    "id": "claude-projects-workspace",
    "type": "split",
    "children": [
      {
        "id": "file-explorer",
        "type": "leaf",
        "state": {
          "type": "file-explorer",
          "state": {}
        }
      },
      {
        "id": "main-editor",
        "type": "leaf",
        "state": {
          "type": "markdown",
          "state": {
            "file": "CLAUDE.md",
            "mode": "source"
          }
        }
      },
      {
        "id": "terminal-pane",
        "type": "leaf",
        "state": {
          "type": "terminal:terminal",
          "state": {
            "profile": "claude-code"
          }
        }
      }
    ],
    "direction": "vertical"
  },
  "left": {
    "id": "sidebar-left",
    "type": "sidebar",
    "collapsed": false,
    "children": [
      {
        "id": "file-tree",
        "type": "tabs",
        "children": [
          {
            "id": "file-explorer-tab",
            "type": "leaf",
            "state": {
              "type": "file-explorer",
              "state": {}
            }
          }
        ]
      }
    ]
  },
  "active": "main-editor"
}
EOF

    echo "✅ Workspace configured"
}
```

### 6. App Settings Configuration

```bash
#!/bin/bash
# configure-app-settings.sh

configure_obsidian_settings() {
    local VAULT_DIR="$1"

    # Configure app.json
    cat > "$VAULT_DIR/.obsidian/app.json" << 'EOF'
{
  "showHiddenFiles": true,
  "alwaysUpdateLinks": true,
  "showLineNumber": true,
  "useTab": false,
  "tabSize": 2,
  "vimMode": false,
  "showFrontmatter": true,
  "defaultViewMode": "source",
  "livePreview": true,
  "attachmentFolderPath": "./assets",
  "strictLineBreaks": false,
  "readableLineLength": false
}
EOF

    # Configure appearance.json
    cat > "$VAULT_DIR/.obsidian/appearance.json" << 'EOF'
{
  "theme": "obsidian",
  "cssTheme": "",
  "translucency": false,
  "enabledCssSnippets": [],
  "baseFontSize": 16,
  "accentColor": "#00D4FF"
}
EOF

    # Configure core-plugins.json
    cat > "$VAULT_DIR/.obsidian/core-plugins.json" << 'EOF'
[
  "file-explorer",
  "global-search",
  "switcher",
  "graph",
  "backlink",
  "page-preview",
  "note-composer",
  "command-palette",
  "editor-status",
  "markdown-importer",
  "outline",
  "word-count",
  "file-recovery"
]
EOF

    echo "✅ Obsidian settings configured"
}
```

### 7. Main Installation Orchestrator

```bash
#!/bin/bash
# install-obsidian-vault.sh

setup_complete_obsidian_vault() {
    local BASE_DIR="$HOME/GitHub/claude-projects"

    echo "🎯 Setting up Obsidian vault for Claude Projects"

    # 1. Create vault structure
    mkdir -p "$BASE_DIR/.obsidian/plugins"

    # 2. Install required plugins
    for plugin_info in "${PLUGIN_REGISTRY[@]}"; do
        IFS='|' read -r plugin_id github_repo description <<< "$plugin_info"
        install_plugin_from_github "$plugin_id" "$github_repo" "$BASE_DIR"
    done

    # 3. Configure Terminal plugin
    configure_terminal_plugin "$BASE_DIR"

    # 4. Register community plugins
    register_community_plugins "$BASE_DIR"

    # 5. Setup workspace
    setup_obsidian_workspace "$BASE_DIR"

    # 6. Configure app settings
    configure_obsidian_settings "$BASE_DIR"

    # 7. Create initial notes structure
    create_initial_notes "$BASE_DIR"

    echo "✅ Obsidian vault setup complete"

    # 8. Open vault in Obsidian (if installed)
    open_vault_in_obsidian "$BASE_DIR"
}

create_initial_notes() {
    local VAULT_DIR="$1"

    # Create welcome note
    cat > "$VAULT_DIR/Welcome.md" << 'EOF'
# Welcome to Claude Projects

Your Claude Projects framework is now installed and configured!

## Quick Start

1. Open Terminal in Obsidian (Ctrl/Cmd + \`)
2. Type `claude` to start Claude Code
3. Explore the `.claude/` directory for components

## Key Directories

- `.claude/` - Framework components
- `projects/` - Your domain projects
- `ops/` - Operational tools

## Next Steps

- [ ] Create your first project
- [ ] Explore output styles
- [ ] Configure hooks

For help, visit the [[CLAUDE|framework documentation]].
EOF

    echo "✅ Initial notes created"
}

open_vault_in_obsidian() {
    local VAULT_DIR="$1"

    if command -v obsidian &>/dev/null; then
        echo "📂 Opening vault in Obsidian..."
        case "$OSTYPE" in
            darwin*)
                open "obsidian://open?vault=claude-projects&path=Welcome.md"
                ;;
            linux*)
                xdg-open "obsidian://open?vault=claude-projects&path=Welcome.md"
                ;;
            msys*|cygwin*|mingw*)
                start "obsidian://open?vault=claude-projects&path=Welcome.md"
                ;;
        esac
    else
        echo "ℹ️ Open Obsidian and add vault: $VAULT_DIR"
    fi
}
```

### 8. Plugin Verification

```bash
#!/bin/bash
# verify-plugins.sh

verify_obsidian_setup() {
    local VAULT_DIR="$1"
    local ISSUES=0

    echo "🔍 Verifying Obsidian setup..."

    # Check vault structure
    if [ ! -d "$VAULT_DIR/.obsidian" ]; then
        echo "❌ .obsidian directory missing"
        ((ISSUES++))
    fi

    # Check required plugins
    for plugin in "terminal" "show-hidden-files"; do
        if [ ! -d "$VAULT_DIR/.obsidian/plugins/$plugin" ]; then
            echo "❌ Plugin missing: $plugin"
            ((ISSUES++))
        elif [ ! -f "$VAULT_DIR/.obsidian/plugins/$plugin/main.js" ]; then
            echo "❌ Plugin incomplete: $plugin"
            ((ISSUES++))
        else
            echo "✅ Plugin verified: $plugin"
        fi
    done

    # Check configuration files
    for config in "app.json" "community-plugins.json" "workspace.json"; do
        if [ ! -f "$VAULT_DIR/.obsidian/$config" ]; then
            echo "⚠️ Config missing: $config"
            ((ISSUES++))
        else
            echo "✅ Config found: $config"
        fi
    done

    # Check Terminal plugin configuration
    if [ -f "$VAULT_DIR/.obsidian/plugins/terminal/data.json" ]; then
        if grep -q "claude" "$VAULT_DIR/.obsidian/plugins/terminal/data.json"; then
            echo "✅ Terminal configured for Claude Code"
        else
            echo "⚠️ Terminal not configured for Claude Code"
            ((ISSUES++))
        fi
    fi

    if [ $ISSUES -eq 0 ]; then
        echo "✅ Obsidian setup verified successfully"
    else
        echo "⚠️ Obsidian setup has $ISSUES issues"
    fi

    return $ISSUES
}
```

## Integration with Main Installer

```bash
# In main install.sh
if [ "$SETUP_OBSIDIAN" = "yes" ]; then
    setup_complete_obsidian_vault
    verify_obsidian_setup "$HOME/GitHub/claude-projects"
fi
```

## Plugin Sources

| Plugin | Repository | Purpose |
|--------|------------|---------|
| Terminal | polyipseity/obsidian-terminal | Claude Code integration |
| Show Hidden Files | x3ns/obsidian-show-hidden-files | View .claude directories |

## Success Indicators

- [ ] Obsidian vault created at correct location
- [ ] Terminal plugin installed and configured
- [ ] Show Hidden Files plugin installed
- [ ] Workspace layout includes Terminal pane
- [ ] Claude Code profile in Terminal
- [ ] Settings optimized for development