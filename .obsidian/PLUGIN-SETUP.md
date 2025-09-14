# Obsidian Plugin Setup Guide for Claude Projects

## Essential Plugins

Claude Projects requires two essential Obsidian plugins for full functionality:

### 1. Terminal Plugin (Framework Requirement)
**Purpose**: Execute Claude Code commands directly within Obsidian

**Installation**:
```bash
# Manual installation not recommended - use Community Plugins
```

**Features**:
- Run `/output-style` commands
- Execute git operations
- Test hooks and agents
- Access Claude Code interface

### 2. Show Hidden Files Plugin (Builder Requirement)
**Purpose**: View and edit hidden directories like `.claude/` and `.obsidian/`

**Quick Install**:
```bash
mkdir -p .obsidian/plugins/show-hidden-files
cd .obsidian/plugins/show-hidden-files
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/main.js
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/manifest.json
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/styles.css
```

## Complete Setup Process

### Step 1: Enable Community Plugins
1. Open Obsidian Settings (Cmd/Ctrl + ,)
2. Navigate to "Community Plugins"
3. Turn off "Restricted Mode"
4. Click "Browse" to access plugin marketplace

### Step 2: Install Terminal Plugin
1. Search for "Terminal" in Community Plugins
2. Click Install → Enable
3. Configure default shell in plugin settings

### Step 3: Install Show Hidden Files Plugin
Either use the manual installation above OR:
1. Search for "Show Hidden Files" in Community Plugins
2. Install & Enable (if available)

### Step 4: Verify Configuration
Check `.obsidian/community-plugins.json`:
```json
[
  "terminal",
  "show-hidden-files"
]
```

### Step 5: Configure Hidden Files Plugin
Edit `.obsidian/plugins/show-hidden-files/data.json`:
```json
{
  "showConfigurationFolder": true,
  "showHiddenFiles": true,
  "showingRules": [
    "+/",
    "-/\\.git(?:\\/|$)/u",
    "-/\\.venv(?:\\/|$)/u",
    "-/node_modules(?:\\/|$)/u"
  ]
}
```

## Verification Checklist

- [ ] Terminal plugin loads and opens
- [ ] `/output-style` command works in terminal
- [ ] `.claude/` folder visible in file explorer
- [ ] `.obsidian/` folder visible in file explorer
- [ ] Can edit files in hidden directories
- [ ] No performance issues with large repos

## Troubleshooting

### Plugins Not Loading
```bash
# Check plugin installation
ls -la .obsidian/plugins/

# Verify community plugins config
cat .obsidian/community-plugins.json
```

### Hidden Files Not Showing
1. Restart Obsidian after plugin installation
2. Check plugin is enabled in Settings
3. Verify `data.json` configuration
4. Look for error messages in Developer Console (Cmd/Ctrl+Shift+I)

### Terminal Issues
1. Check shell path in Terminal settings
2. Verify PATH environment variable
3. Try different shell (/bin/bash vs /bin/zsh)
4. Clear terminal with Cmd/Ctrl+K

## Repository-Specific Notes

### For Framework Users
- Terminal plugin is sufficient for normal use
- Hidden files plugin optional unless editing framework

### For Builder/Development
- Both plugins are REQUIRED
- Need full access to `.claude/` directory structure
- Essential for creating output-styles, agents, hooks

## Resources
- Terminal Plugin: Via Obsidian Community Plugins
- Show Hidden Files: https://github.com/polyipseity/obsidian-show-hidden-files
- Claude Projects: See CLAUDE.md for framework documentation
- Support: Create issue in respective plugin repositories