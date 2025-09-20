# PROJECTS Repository Distribution Manifest

**Repository**: `claude-projects/projects` (PRIVATE)
**Purpose**: Client implementations and domain projects
**Last Updated**: 2025-09-20

## What Goes in PROJECTS Repository

This repository contains all domain implementations and client projects.

## Repository Contents

```
projects/
├── README.md                              # Repository documentation
└── projects/                              # ALL domain implementations
    ├── claude-projects-development/       # Framework development domain
    │   ├── mvp-oct-01/                   # Current MVP sprints
    │   ├── .claude/                      # Domain-specific claude assets
    │   └── CLAUDE.md                     # Domain configuration
    ├── deep-research/                     # Research methodology domain
    │   ├── .claude/                      # Domain-specific claude assets
    │   └── [research projects]           # Client research work
    ├── lean-canvas/                       # Business model canvas domain
    │   ├── .claude/                      # Domain-specific claude assets
    │   └── [canvas projects]             # Client canvas work
    ├── app-prototyping/                   # Application prototyping domain
    │   ├── .claude/                      # Domain-specific claude assets
    │   └── [prototype projects]          # Client prototypes
    ├── installation-system/               # Installation automation domain (Sprints 33-36)
    │   ├── .claude/                      # Domain-specific claude assets
    │   │   ├── agents/                   # Installation-specific agents
    │   │   ├── commands/                 # /install, /install-headless commands
    │   │   └── output-styles/            # Installation workflow styles
    │   ├── CLAUDE.md                     # Proactive installation guidance
    │   └── [installation configs]        # Installation configurations
    └── communication/                     # Documentation/communication domain
        ├── .claude/                      # Domain-specific claude assets
        └── [documentation projects]      # Documentation work
```

## Distribution Rules

### What BELONGS in PROJECTS:
- ALL `/projects/` subdirectories
- Domain-specific .claude directories
- Domain-specific CLAUDE.md files
- Client project implementations
- Sprint work and artifacts
- Domain-specific agents, hooks, scripts

### What NEVER goes in PROJECTS:
- Root-level framework files
- Root .claude directory
- Framework infrastructure (.obsidian, .message-bus)
- Framework scripts or hooks
- Builder tools

## Domain Asset Rules

Each domain maintains its own `.claude/` directory with:

| Component | Pattern | Example |
|-----------|---------|---------|
| Agents | `{domain}-*.md` | `deep-research-executor.md` |
| Hooks | `*-{domain}-*.sh` | `pre-research-validate-plan.sh` |
| Scripts | Domain-specific | `distribute-to-hub.sh` |
| Output Styles | `{domain}.md` | `deep-research.md` |
| Commands | Domain commands | `canvas-create.md` |

## Sync Command

```bash
# From local development to PROJECTS repo
git push projects main
```

## Security Notes

- **PRIVATE REPOSITORY** - Never make public
- Contains client-specific implementations
- Proprietary project work
- Sensitive business logic and data
- Each domain isolated from others