# Claude Projects Framework

**Version**: 4.0
**Type**: Framework Installation

## Repository Distribution Architecture

This local environment is the development workspace for a three-repository system. Assets are distributed according to their prefixes: `framework-*` assets belong in the public FRAMEWORK repository, `builder-*` and `claude-projects-*` assets belong in the private BUILDER repository, and domain-specific assets stay in the PROJECTS repository. See MANIFEST_FRAMEWORK.md, MANIFEST_BUILDER.md, and MANIFEST_PROJECTS.md for detailed distribution rules.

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


## Sprint-Based Development

Projects follow a sprint structure:
```
my-project/
├── 00-sprints/               # Sprint execution with activities
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

