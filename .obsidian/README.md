# Obsidian Configuration for Claude Projects Framework

## Overview

This directory contains the complete Obsidian configuration for the Claude Projects Framework, providing an integrated development environment for managing AI-assisted projects with Claude Code.

## Architecture Components

### 1. Core Configuration Files

#### Essential Settings
- **app.json**: Core application settings
  - `showUnsupportedFiles: true` - Shows all file types
  - `defaultViewMode: "preview"` - Opens files in preview mode
  - `attachmentFolderPath: "./attachments"` - Centralized attachments

- **community-plugins.json**: Active community plugins
  ```json
  [
    "terminal",
    "show-hidden-files"
  ]
  ```

- **workspace.json**: Tab layout and workspace configuration
  - Saves your current tab setup
  - Preserves split panes and file positions
  - Maintains sidebar states

### 2. Plugin Architecture

#### Terminal Plugin (`plugins/terminal/`)
**Purpose**: Integrated terminal with Claude Projects domain selector

**Key Files**:
- `claude-projects.sh`: Domain selector script with interactive menu
- `data.json`: Terminal configuration
  ```json
  {
    "defaultProfile": "claude-projects",
    "profiles": {
      "claude-projects": {
        "executable": "/bin/bash",
        "args": ["/path/to/claude-projects.sh"],
        "pythonExecutable": "/usr/bin/python3",
        "fontSize": 12
      }
    }
  }
  ```

**Features**:
- ASCII art header: "PROJECTS with claude code"
- Domain detection from CLAUDE.md files
- Auto-loads output-style per domain
- Launches Claude Code in selected domain
- Framework Root option for top-level work

#### Show Hidden Files Plugin (`plugins/show-hidden-files/`)
**Purpose**: Makes framework directories visible in file explorer

**Functionality**:
- Shows `.claude/` directories (framework components)
- Shows `.obsidian/` directory (configuration)
- Shows `.message-bus/` directory
- Excludes `.git` and `.venv` to prevent freezing

**Required Settings**:
- Enable "Detect all file extensions" in Files & links settings

### 3. Workspace Configuration

#### Tab Layout Structure
The workspace.json preserves your exact tab configuration:

```
┌─────────────────────────────────────┐
│         Main Editor Area            │
│  ┌─────────────┬─────────────┐      │
│  │   Tab 1     │    Tab 2    │      │
│  │ (README.md) │ (CLAUDE.md) │      │
│  └─────────────┴─────────────┘      │
├─────────────────────────────────────┤
│         Terminal Tab                │
│  ┌─────────────────────────────┐    │
│  │  Claude Projects Selector   │    │
│  └─────────────────────────────┘    │
└─────────────────────────────────────┘
```

#### Sidebar Configuration
- **Left Sidebar**: File explorer with hidden files visible
- **Right Sidebar**: Outline/backlinks (optional)

### 4. Installation Requirements

#### System Dependencies
1. **Node.js**: Required for Claude Code
   - Path: `/usr/local/bin/node`

2. **Python3**: Required for Terminal pseudo-terminal
   - Path: `/usr/bin/python3`

3. **Claude Code**: NPM global package
   - Installation: `npm install -g @anthropic-ai/claude-code`
   - Path: `~/.npm-global/bin/claude`

### 5. Configuration Process

#### Initial Setup
1. **Install Obsidian**: Download from obsidian.md
2. **Open Vault**: Point to claude-projects directory
3. **Enable Community Plugins**: Settings → Community plugins → Enable
4. **Install Plugins**:
   - Terminal (from community browser)
   - Show Hidden Files (via installer script)
5. **Configure Terminal**: Set claude-projects as default profile
6. **Enable Hidden Files**: Turn on show-hidden-files plugin
7. **Set File Detection**: Enable "Detect all file extensions"

#### Workspace Restoration
To restore a saved workspace configuration:
1. Copy existing `workspace.json` to new installation
2. Reload Obsidian (Cmd+R)
3. Tabs and layout will be restored automatically

### 6. Terminal Integration

#### Domain Selector Features
- **Interactive Menu**: Numbered list of available domains
- **Style Detection**: Extracts output-style from CLAUDE.md
- **PATH Management**: Ensures node and claude are accessible
- **Error Handling**: Falls back to bash if Claude Code not found

#### Usage Flow
1. Open Terminal: Cmd+P → "Terminal: Open terminal"
2. Select Domain: Choose numbered option or Enter for Framework Root
3. Claude Code launches in selected domain with appropriate output-style

### 7. File Visibility

#### Visible Directories (via plugin)
- `.claude/` → Framework components
  - `agents/` → AI assistants
  - `hooks/` → Automation scripts
  - `output-styles/` → Workflow definitions
  - `commands/` → Slash commands
- `.obsidian/` → Vault configuration
- `.message-bus/` → Event system

### 8. Customization Points

#### Font Size
Edit `.obsidian/plugins/terminal/data.json`:
```json
"fontSize": 12  // Adjust as needed
```

#### Terminal Theme
Tokyo Night theme configured with custom colors:
- Background: `#1a1b26`
- Foreground: `#e0e0e0`
- Cursor: `#7aa2f7`

#### New Domain Addition
1. Create `projects/new-domain/` directory
2. Add `CLAUDE.md` with `**Style:** domain-style`
3. Domain appears automatically in selector

### 9. Troubleshooting

#### Terminal Issues
- **"No python to spawn"**: Python path not set
  - Solution: Ensure pythonExecutable points to `/usr/bin/python3`

- **Black screen**: Script not executing
  - Solution: Check executable permissions on claude-projects.sh

- **Domain not showing**: Missing CLAUDE.md
  - Solution: Add CLAUDE.md with Style field to domain directory

#### Hidden Files Not Visible
- Check plugin is enabled in Community Plugins
- Verify "Detect all file extensions" is enabled
- Reload Obsidian (Cmd+R) after changes

### 10. Backup and Migration

#### Essential Files to Backup
```
.obsidian/
├── workspace.json          # Tab layout
├── app.json               # Core settings
├── community-plugins.json  # Plugin list
├── plugins/
│   ├── terminal/
│   │   ├── data.json     # Terminal config
│   │   └── claude-projects.sh
│   └── show-hidden-files/
└── README.md              # This documentation
```

#### Migration Process
1. Copy entire `.obsidian/` directory to new location
2. Update paths in `data.json` if needed
3. Reinstall community plugins if missing
4. Reload vault

## Installation Scripts

Located in `/ops/setup/`:
- `install-obsidian-terminal.sh` - Complete Terminal setup
- `install-hidden-files-plugin.sh` - Hidden files visibility
- `create-visible-links.sh` - Alternative symlink approach (deprecated)

## Next Steps

See Sprint 41 plan for automated installation system that will:
1. Detect Obsidian installation
2. Configure all plugins automatically
3. Restore workspace layout
4. Verify all dependencies
5. Test domain selector functionality