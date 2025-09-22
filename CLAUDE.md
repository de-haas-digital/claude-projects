# Claude Projects Framework

**Version**: 4.0
**Type**: Framework Installation

## Repository Architecture

This is a single-repository system containing the complete Claude Projects Framework. All components - framework, development tools, and domain projects - are maintained in this unified repository. The structure supports future splitting into multiple repositories if needed. Distribution rules are documented in MANIFEST files but currently inactive. See .distribution-config for repository settings.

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
│   └── sprint-{N}-{slug}/    # Sequential numbering, descriptive name
│       ├── README.md         # Sprint goals and scope
│       ├── .ceremony-state.json # Sprint phase tracking
│       ├── 01-architecture/  # Design documents
│       ├── 02-operations/    # Implementation plans
│       └── 99-artifacts/     # Deliverables
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

**Sprint Creation Rules**:
- Always create sprints in `{PROJECT}/00-sprints/` directory
- Use sequential numbering (check highest existing number first)
- Format: `sprint-{N}-{descriptive-slug}/`
- Never create sprints at project root level

