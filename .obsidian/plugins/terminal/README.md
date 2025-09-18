# Terminal Plugin - Claude Projects Integration

## Dynamic Path Configuration
**IMPORTANT**: This plugin now uses dynamic path detection that works for ALL users regardless of username or installation location. No manual path editing required!

## Features
- **Integrated Terminal**: Full terminal access within Obsidian
- **Claude Code Integration**: Direct `/output-style` and other commands
- **Custom Theming**: Light/dark mode support
- **Session Persistence**: Maintains terminal state across Obsidian sessions

## Installation

### Prerequisites
- Obsidian v1.0.0 or higher
- Community Plugins enabled in Settings
- Claude Projects framework cloned/installed

### Quick Setup for New Users
1. **After cloning the Claude Projects repository**:
   ```bash
   cd /path/to/claude-projects/.obsidian/plugins/terminal
   ./setup-terminal-plugin.sh
   ```

2. **Restart Obsidian**

3. **Done!** The Terminal plugin is now configured for your system

### Manual Installation Steps
1. **Enable Community Plugins**
   - Settings → Community Plugins → Turn on

2. **Install Terminal Plugin**
   - Settings → Community Plugins → Browse
   - Search: "Terminal"
   - Install & Enable

3. **Run Setup Script**
   - Navigate to `.obsidian/plugins/terminal/`
   - Run: `./setup-terminal-plugin.sh`
   - This generates your user-specific configuration

## Configuration Files

### Required Files
```
.obsidian/plugins/terminal/
├── main.js                    # Plugin code
├── manifest.json              # Plugin metadata
├── styles.css                 # Terminal styling
├── data.json                  # User-specific settings (generated, git-ignored)
├── data.json.template         # Template for configuration
├── claude-terminal            # Main launcher with dynamic paths
├── claude-terminal-launcher.sh # Wrapper for Obsidian
├── setup-terminal-plugin.sh   # Setup script for new users
└── README.md                  # This documentation
```

### Community Plugins Configuration
Ensure `.obsidian/community-plugins.json` includes:
```json
[
  "terminal",
  "show-hidden-files"
]
```

## Usage

### Opening Terminal
- **Command Palette**: Cmd/Ctrl+P → "Terminal: Open"
- **Hotkey**: Set custom hotkey in Settings → Hotkeys
- **Ribbon Icon**: Click terminal icon in left sidebar

### Claude Code Commands
```bash
# Switch output style
/output-style

# View available styles
/output-style list

# Set specific style
/output-style claude-projects-builder
```

## Terminal Customization

### Light Mode Improvements
For better readability in light mode, modify `.obsidian/plugins/terminal/styles.css`:
```css
.theme-light .terminal-output {
  color: #2C3E50;  /* Darker text */
  background: #FFFFFF;
}
```

See Sprint 56 documentation for complete light mode color improvements.

## How Dynamic Paths Work

The plugin uses several techniques for dynamic configuration:

1. **Script-based path detection**: Scripts detect their own location and calculate paths relative to that
2. **Template system**: `data.json.template` contains placeholders that get filled with actual paths
3. **User-specific PATH**: Uses `$HOME` and common installation directories instead of hardcoded paths
4. **Claude binary discovery**: Searches multiple common locations for the Claude executable

This solution works for all users regardless of:
- Username (stephan, stephandehaas, alice, bob, etc.)
- Installation location (~/GitHub/claude-projects, ~/claude-projects, ~/projects/claude, etc.)
- Operating system (macOS, Linux)
- Claude installation path

## Troubleshooting

### Terminal Not Working After Clone
1. **Run the setup script**:
   ```bash
   cd .obsidian/plugins/terminal
   ./setup-terminal-plugin.sh
   ```
2. Restart Obsidian

### Terminal Not Loading
1. Check `.obsidian/community-plugins.json` includes `"terminal"`
2. Restart Obsidian
3. Verify plugin files exist in `.obsidian/plugins/terminal/`

### Command Not Found
- Ensure Claude is installed and in your PATH
- Check that setup script was run
- Verify scripts are executable: `chmod +x *.sh claude-terminal`

### Display Issues
- Clear terminal: `Cmd/Ctrl+K`
- Reset terminal: Restart Obsidian
- Check `styles.css` for conflicts

## Integration with Claude Projects

The terminal plugin is essential for:
1. **Running Claude Code commands** directly in documentation
2. **Executing build scripts** without context switching
3. **Git operations** while documenting
4. **Testing hooks and agents** in real-time

## Security Notes
- Terminal has full system access
- Be cautious with commands
- Don't store credentials in terminal history
- Use `.gitignore` for sensitive files

## For Developers

When committing changes:
- **Never commit `data.json`** with hardcoded paths
- Always use the template system for user-specific configurations
- Test that scripts work with different installation paths
- Ensure all path detection is dynamic

## Architecture

This solution implements the recommendations from GitHub issue #7:

1. **No hardcoded paths** - All paths are detected dynamically
2. **Template-based configuration** - data.json.template with placeholders
3. **Self-detecting scripts** - Scripts find their own location
4. **Git-friendly** - data.json is gitignored, template is committed

This ensures the framework works for ALL users out of the box.

## Additional Resources
- GitHub Issue #7: Terminal plugin dynamic path detection
- Plugin Repository: Check Obsidian Community Plugins
- Claude Projects Docs: See CLAUDE.md
- Sprint 56: Light mode improvements documentation