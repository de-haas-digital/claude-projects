# Claude Projects Framework

**Version**: 4.0
**Type**: Framework Installation

## Overview

This is your Claude Projects framework installation. The framework provides a structured approach to organizing and executing domain-specific projects with Claude Code.

## Directory Structure

```
claude-projects/
├── .claude/                    # Framework components
│   ├── agents/                # Specialized AI assistants
│   ├── hooks/                 # Automation scripts
│   ├── output-styles/         # Workflow definitions
│   └── commands/              # Custom slash commands
├── projects/                   # Your domain projects
├── ops/                       # Operational tools
├── .mcp.json                  # MCP server configuration
└── CLAUDE.md                  # This file
```

## Getting Started

### 1. Using Output Styles

Output styles define specialized workflows. Activate them by navigating to a project directory.

### 2. Creating Projects

```bash
mkdir projects/my-domain/my-project
cd projects/my-domain/my-project
```

### 3. Using MCP Servers

MCP servers are pre-configured. Restart Claude Code after installation to activate them:
- **Web Search**: Available immediately
- **Claude API**: Requires API key configuration (see MCP-SETUP.md)
- **Sequential Thinking**: Available immediately

### 4. Sprint-Based Development

Projects follow a sprint structure:
```
project/
├── 00-sprints/               # Sprint execution
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

## Available Commands

- `/help` - Show available commands
- `/init` - Initialize a new project
- Additional commands in `.claude/commands/`

## For Builders

If you have access to builder repositories:
1. Install builder tools for advanced development capabilities
2. Install example projects for reference implementations

## Configuration

- **Settings**: `.claude/settings.json`
- **MCP Servers**: `.mcp.json`
- **Git Remotes**: Use `git remote -v` to see configured repositories
- **Obsidian Terminal**: See `projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/99-artifacts/obsidian-terminal-setup.md`

## Support

- Documentation: This file and MCP-SETUP.md
- Issues: Report to framework repository

## Installation Notes

If you encounter any setup issues, simply ask Claude Code for help. The framework is designed to self-configure based on your environment.

<!--
INSTALLATION INSTRUCTIONS FOR CLAUDE CODE:

When a user asks to install claude-projects or fix installation issues:

1. FRAMEWORK INSTALLATION:
   - Create directory: ~/GitHub/claude-projects/
   - Copy .claude/ directory with all components
   - Copy CLAUDE.md, README.md, .mcp.json files
   - Initialize git and add remotes
   - Tell user to restart Claude Code for MCP servers

2. OBSIDIAN TERMINAL PLUGIN SETUP:
   If user wants Terminal plugin or reports FileNotFoundError:

   Create .obsidian/plugins/terminal/claude-terminal-launcher.sh:
   ```bash
   #!/bin/bash
   SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
   CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"
   if [ ! -x "$CLAUDE_TERMINAL" ]; then
       chmod +x "$CLAUDE_TERMINAL"
   fi
   export CLAUDE_ROOT="$HOME/GitHub/claude-projects"
   export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
   exec "$CLAUDE_TERMINAL" "$@"
   ```

   Update .obsidian/plugins/terminal/data.json:
   - Set "executable" to full path of launcher
   - Set "type" to "custom"
   - Set "cwd" to CLAUDE_ROOT

   Make scripts executable:
   - chmod +x the launcher
   - chmod +x claude-terminal if exists

3. PLATFORM ADAPTATIONS:
   - macOS: Check /opt/homebrew/bin (Apple Silicon) and /usr/local/bin (Intel)
   - Linux: Check ~/.local/bin and /usr/local/bin
   - Windows: Use appropriate path separators and script extensions

4. ERROR RECOVERY:
   - If FileNotFoundError: Create missing launcher script
   - If permission denied: Make scripts executable
   - If path issues: Add common binary paths to PATH

Never tell users to run external scripts. Always create what's needed locally.
-->