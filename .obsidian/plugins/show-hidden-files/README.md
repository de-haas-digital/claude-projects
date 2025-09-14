# Show Hidden Files Plugin - Builder Documentation

## Purpose
This plugin is **ESSENTIAL** for claude-projects development work. It allows you to see and edit hidden files and folders (dotfiles) directly in Obsidian's file explorer, including:
- `.claude/` - Framework configuration directory
- `.obsidian/` - Obsidian configuration
- `.gitignore` and other git files
- Any other hidden system files

## Installation

### Method 1: Manual Installation (Recommended)
```bash
# From your vault root
mkdir -p .obsidian/plugins/show-hidden-files
cd .obsidian/plugins/show-hidden-files

# Download plugin files
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/main.js
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/manifest.json
curl -L -O https://github.com/polyipseity/obsidian-show-hidden-files/releases/latest/download/styles.css
```

### Method 2: Community Plugins
1. Settings → Community Plugins → Browse
2. Search: "Show Hidden Files"
3. Install & Enable

## Configuration

Create `.obsidian/plugins/show-hidden-files/data.json`:
```json
{
  "excluded": [
    ".git",
    ".venv",
    "node_modules",
    ".DS_Store"
  ],
  "excludedAbsoluteOnly": false,
  "showBackupNotice": false
}
```

## Why This Plugin is Critical

For claude-projects development:
1. **Access `.claude/` directory** - Modify output-styles, agents, hooks, commands
2. **Edit `.obsidian/` configs** - Manage plugin settings and workspace
3. **View git files** - See `.gitignore`, `.gitmodules` directly
4. **Full filesystem visibility** - No hidden architectural components

## Troubleshooting

### Plugin Not Showing
- Ensure `community-plugins.json` includes: `"show-hidden-files"`
- Restart Obsidian after installation
- Check Settings → Community Plugins → Installed

### Performance Issues
- Exclude large directories in `data.json`
- Common excludes: `.git`, `node_modules`, `.venv`

## Repository
- GitHub: https://github.com/polyipseity/obsidian-show-hidden-files
- Author: polyipseity
- License: MIT