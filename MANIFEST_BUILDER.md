# BUILDER Repository Distribution Manifest

**Repository**: `claude-projects/builder` (PRIVATE)
**Purpose**: Meta-development and framework building tools
**Last Updated**: 2025-09-20

## What Goes in BUILDER Repository

This repository contains tools for building and maintaining the Claude Projects Framework.

## Repository Contents

```
builder/
├── FRAMEWORK-AGENT-DISTRIBUTION.md    # Internal distribution strategy doc
├── README.md                          # Repository documentation
├── projects/
│   ├── claude-projects-development/   # Development domain
│   │   └── .claude/
│   │       ├── agents/                # Builder specialist agents
│   │       │   ├── claude-projects-builder.md
│   │       │   ├── claude-projects-documentation-generator.md
│   │       │   ├── claude-projects-hook-manager.md
│   │       │   ├── claude-projects-subagent-builder.md
│   │       │   ├── claude-projects-test-runner.md
│   │       │   └── claude-projects-validation-specialist.md
│   │       ├── hooks/                 # Builder automation hooks
│   │       │   └── builder-auto-distribute.sh
│   │       ├── scripts/               # Builder utility scripts
│   │       │   ├── builder-collect-secrets.sh
│   │       │   ├── builder-distribute-agents.sh
│   │       │   ├── builder-distribution-engine.sh
│   │       │   ├── builder-distribution-registry.sh
│   │       │   ├── builder-init-domain-style.sh
│   │       │   └── builder-manifest-processor.sh
│   │       └── output-styles/         # Builder workflow definitions
│   │           └── claude-projects-builder.md
│   └── claude-projects-deployment/    # Deployment/DevOps domain
│       └── .claude/
│           ├── agents/                # DevOps specialist agents
│           │   ├── devops-workspace-guardian.md
│           │   ├── devops-recovery-specialist.md
│           │   └── devops-manifest-validator.md
│           ├── hooks/                 # Git protection hooks
│           │   ├── pre-checkout-protection.sh
│           │   ├── post-checkout-recovery.sh
│           │   ├── pre-commit-manifest-check.sh
│           │   ├── pre-push-repository-guard.sh
│           │   └── workspace-backup.sh
│           ├── output-styles/         # DevOps methodologies
│           │   └── devops-safe-operations.md
│           └── commands/              # User protection commands
│               └── devops/
│                   ├── safe-checkout.md
│                   ├── workspace-health.md
│                   └── recover.md
```

## Distribution Rules

### What BELONGS in BUILDER:

#### Development Domain (claude-projects-development)
- All `claude-projects-*.md` agents (except deployment-coordinator)
- All `builder-*.sh` scripts
- All `builder-*.sh` hooks
- `claude-projects-builder.md` output-style

#### Deployment Domain (claude-projects-deployment)
- All `devops-*.md` agents
- Git protection hooks (pre-checkout, post-checkout, pre-commit, pre-push)
- `workspace-backup.sh` hook
- `devops-safe-operations.md` output-style
- Workspace protection commands (/safe-checkout, /workspace-health, /recover)

#### Shared Resources
- Internal framework documentation (FRAMEWORK-AGENT-DISTRIBUTION.md)

### What NEVER goes in BUILDER:
- Framework infrastructure (.obsidian, .message-bus, etc.)
- Project implementations (/projects/)
- Framework hooks or scripts
- Public documentation
- User-facing installation tools

## Naming Conventions

| Type | Pattern | Example |
|------|---------|---------|
| Scripts | `builder-*.sh` | `builder-distribute-agents.sh` |
| Hooks | `builder-*.sh` | `builder-auto-distribute.sh` |
| Agents | `claude-projects-*.md` | `claude-projects-validation-specialist.md` |
| Output Styles | `claude-projects-*.md` | `claude-projects-builder.md` |

## Sync Command

```bash
# From local development to BUILDER repo
git push builder main
```

## Security Notes

- **PRIVATE REPOSITORY** - Never make public
- Contains proprietary framework building methodology
- Internal development tools only
- No client data or implementations