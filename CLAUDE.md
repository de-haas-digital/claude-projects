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

### 0. Verify Your Installation

```
/validate-installation
```

This command checks:
- Framework components are properly installed
- Obsidian Terminal plugin is configured
- MCP servers are accessible
- All integrations are operational

If any issues are detected, the system provides specific fixes.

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
- **Obsidian Terminal**: See OBSIDIAN-SETUP.md for critical integration

### 4. Sprint-Based Development

Projects follow a sprint structure:
```
my-project/
├── 00-sprints/               # Sprint execution with activities
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

## Available Commands

### Installation & Validation
- `/install-framework` - Revolutionary self-improving installation system
- `/validate-installation` - Check installation health and fix issues
- `/install-headless` - Automated installation for CI/CD

### Framework Commands
- `/help` - Show all available commands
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

- **Documentation**: This file, MCP-SETUP.md, and OBSIDIAN-SETUP.md
- **Installation Help**: Run `/validate-installation` for automated diagnostics
- **Issues**: Report to framework repository
- **Note**: Issue #11 (Obsidian Terminal setup) has been systematically resolved through our Installation-as-Testing system

## Installation Architecture

**Core Principle**: Claude Code IS the installer. Components are designed to be configured BY Claude Code.

### The Two-Layer Strategy

**Layer 1 - Self-Configuration (Preventive)**:
Components auto-configure themselves using templates and dynamic path detection to prevent most issues.

**Layer 2 - Claude Code Installation (Reactive)**:
When users report issues, Claude Code:
1. Reads the user's actual environment
2. Generates correct configurations on-the-fly
3. Creates missing components as needed
4. Tests and validates the solution

### Key Pattern
- Ship templates with `{{PLACEHOLDERS}}`
- Components self-configure when possible
- Claude Code fixes any remaining issues
- No manual installation steps required

Example: Terminal plugin auto-generates `data.json` from template, or Claude Code creates it when users report issues.

See `.obsidian/plugins/terminal/INSTALLATION-ARCHITECTURE.md` for the complete pattern.