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

The framework uses a script-free installation model. Setup instructions are embedded in README files for Claude Code to execute locally.

<!--
ARCHITECTURAL NOTE FOR CLAUDE CODE:
This framework follows a script-free installation philosophy.
Never create or rely on external installation scripts.
Instead, read instructions from README.md and create needed configurations locally.
-->