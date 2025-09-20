# Setup Scripts for Claude Projects

This directory contains setup and initialization scripts for the claude-projects environment.

## Scripts

### claude-code-wrapper.sh
**Purpose**: Project-level Claude Code wrapper that ensures all configuration is project-specific.

**Features**:
- Automatically sets PROJECT_ROOT to claude-projects directory
- Configures CLAUDE_MD_PATH to use project-level CLAUDE.md
- Sets up proper PATH for all required tools
- Ensures working directory is always project root
- Provides fallback to system Claude binary

**Usage**:
```bash
./ops/setup/claude-code-wrapper.sh [claude-code-arguments]
```

### obsidian-layout.sh
**Purpose**: Configure Obsidian workspace layouts for claude-projects.

**Features**:
- Sets up optimal workspace configurations
- Configures pane layouts for development
- Manages view states and preferences

### setup-obsidian-terminal.sh
**Purpose**: Configure Obsidian Terminal plugin for claude-projects integration.

**Features**:
- Sets up Terminal plugin with Claude Code integration
- Configures custom init script for domain selection
- Provides styled welcome experience

## Terminal Plugin Configuration

The Obsidian Terminal plugin is configured to use:
- **Init Script**: `.obsidian/plugins/terminal/init-claude-terminal.sh`
- **Claude Wrapper**: `ops/setup/claude-code-wrapper.sh`
- **Fallback Binary**: `/Users/stephan/.local/bin/claude`

## Project-Level Configuration Benefits

All Claude Code configuration is maintained at the project level:

1. **Isolation**: Each project has its own CLAUDE.md and configuration
2. **Portability**: Configuration travels with the repository
3. **Consistency**: All team members use the same settings
4. **Version Control**: Configuration changes are tracked in git
5. **No Global Pollution**: System-wide settings remain unchanged

## Troubleshooting

### Terminal Plugin Errors

If you see Python errors like `FileNotFoundError: [Errno 2] No such file or directory`:
- Ensure `claude` binary exists at `/Users/stephan/.local/bin/claude`
- Check that `ops/setup/claude-code-wrapper.sh` is executable
- Verify Terminal plugin is using bash, not python for execution

### Claude Code Not Found

If Claude Code is not found:
1. Check installation: `ls -la /Users/stephan/.local/bin/claude`
2. Verify wrapper exists: `ls -la ops/setup/claude-code-wrapper.sh`
3. Test wrapper directly: `./ops/setup/claude-code-wrapper.sh --version`

### Path Issues

The wrapper automatically configures PATH to include:
- `/usr/local/bin`
- `$HOME/.npm-global/bin`
- `$HOME/.local/bin`
- `/opt/homebrew/bin` (macOS with Homebrew)

## Integration with Obsidian

The Terminal plugin launches Claude Code with:
1. Interactive domain selection menu
2. Automatic output-style configuration
3. Project root as working directory
4. All environment variables properly set

To use:
1. Open Terminal in Obsidian (Cmd+Shift+T or terminal icon)
2. Select your domain (CPD, CPS, RD, PMO, or Standard)
3. Claude Code launches with appropriate configuration

## Related Files

- `.obsidian/plugins/terminal/init-claude-terminal.sh` - Terminal welcome script
- `.obsidian/plugins/terminal/data.json` - Terminal plugin configuration
- `.claude/output-styles/*-cwe.md` - Domain-specific output styles
- `CLAUDE.md` - Project-level Claude configuration