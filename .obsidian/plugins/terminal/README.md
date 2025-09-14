# Terminal Plugin - Framework Documentation

## Purpose
The Terminal plugin provides an integrated terminal interface within Obsidian, enabling direct interaction with Claude Code and command-line tools without leaving your documentation environment.

## Features
- **Integrated Terminal**: Full terminal access within Obsidian
- **Claude Code Integration**: Direct `/output-style` and other commands
- **Custom Theming**: Light/dark mode support
- **Session Persistence**: Maintains terminal state across Obsidian sessions

## Installation

### Prerequisites
- Obsidian v1.0.0 or higher
- Community Plugins enabled in Settings

### Installation Steps
1. **Enable Community Plugins**
   - Settings → Community Plugins → Turn on

2. **Install Terminal Plugin**
   - Settings → Community Plugins → Browse
   - Search: "Terminal"
   - Install & Enable

3. **Configure Plugin**
   - Settings → Terminal → Set default shell
   - Recommended: `/bin/zsh` (macOS) or `/bin/bash` (Linux)

## Configuration Files

### Required Files
```
.obsidian/plugins/terminal/
├── main.js           # Plugin code
├── manifest.json     # Plugin metadata
├── styles.css        # Terminal styling
├── data.json        # User settings
└── claude-terminal   # Claude integration script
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

## Troubleshooting

### Terminal Not Loading
1. Check `.obsidian/community-plugins.json` includes `"terminal"`
2. Restart Obsidian
3. Verify plugin files exist in `.obsidian/plugins/terminal/`

### Command Not Found
- Ensure PATH is set correctly in terminal settings
- Check shell configuration (`.zshrc` or `.bashrc`)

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

## Additional Resources
- Plugin Repository: Check Obsidian Community Plugins
- Claude Projects Docs: See CLAUDE.md
- Sprint 56: Light mode improvements documentation