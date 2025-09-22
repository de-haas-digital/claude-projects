# Claude Projects Deployment Domain

**Type**: Tools Domain (not for deployment projects)

## Overview

The `claude-projects-deployment` domain is a **tools and protection domain** that handles all deployment, DevOps, and git operations for the Claude Projects Framework. It provides the safety layer that protects workspaces from file loss and ensures proper repository management.

**IMPORTANT**: This domain contains DevOps tools and protection mechanisms only. It does NOT contain actual deployment projects. Deployment projects should be created as sprints within their respective domains (e.g., `framework/00-sprints/sprint-XX-deploy/`).

## Separation of Concerns

### This Domain Handles ✅
- ALL git operations (checkout, commit, push, pull, merge)
- Workspace protection and validation
- Backup and recovery systems
- MANIFEST enforcement
- Repository boundary management

### This Domain Does NOT Handle ❌
- Creating new components (use `claude-projects-development`)
- Building architectures (use `claude-projects-development`)
- Domain-specific logic (use respective domains)

## Key Components

### Protection Hooks
```bash
.claude/hooks/
├── pre-checkout-protection.sh    # Prevents file deletion
├── post-checkout-recovery.sh     # Verifies and recovers
├── pre-commit-manifest-check.sh  # Validates ownership
├── pre-push-repository-guard.sh  # Ensures correct repo
└── workspace-backup.sh           # Creates backups
```

### DevOps Agents
```bash
.claude/agents/
├── devops-workspace-guardian.md   # Monitors workspace
├── devops-recovery-specialist.md  # Handles recovery
└── devops-manifest-validator.md   # Enforces MANIFESTs
```

### Safe Operations Style
```bash
.claude/output-styles/
└── devops-safe-operations.md     # VPEV methodology
```

### User Commands
```bash
.claude/commands/devops/
├── safe-checkout.md              # Protected checkout
├── workspace-health.md           # Health checking
└── recover.md                    # Emergency recovery
```

## Integration with Development Domain

The deployment and development domains work together with clear boundaries:

### Development Domain (`claude-projects-development`)
- Creates files and components
- Updates MANIFEST files
- Builds architectures
- **FORBIDDEN**: Cannot use git commands

### Deployment Domain (`claude-projects-deployment`)
- Handles ALL git operations
- Protects workspace integrity
- Manages repository boundaries
- Enforces MANIFEST rules

## Usage Workflow

### For Builders
1. Use `claude-projects-builder` style to create components
2. Builder updates MANIFEST files automatically
3. Switch to `devops-safe-operations` style
4. Use deployment domain for git operations

### For Users
```bash
# Instead of dangerous git operations:
git checkout branch              # ❌ Can delete files!

# Use safe commands:
/safe-checkout branch            # ✅ Protected operation
```

## Safety Principles

### VPEV Methodology
1. **Validate** - Check safety before operations
2. **Protect** - Create backups automatically
3. **Execute** - Perform with monitoring
4. **Verify** - Ensure integrity after

## Installation

To activate the deployment protection:

```bash
# Link hooks to git
ln -s $(pwd)/.claude/hooks/pre-checkout-protection.sh .git/hooks/pre-checkout
ln -s $(pwd)/.claude/hooks/post-checkout-recovery.sh .git/hooks/post-checkout
ln -s $(pwd)/.claude/hooks/pre-commit-manifest-check.sh .git/hooks/pre-commit
ln -s $(pwd)/.claude/hooks/pre-push-repository-guard.sh .git/hooks/pre-push

# Make hooks executable
chmod +x .claude/hooks/*.sh
```

## Quick Reference

| Operation | Old Way | Safe Way |
|-----------|---------|----------|
| Switch branches | `git checkout branch` | `/safe-checkout branch` |
| Check health | Manual inspection | `/workspace-health` |
| Recover files | `git reflog` + manual | `/recover` |
| Commit changes | `git commit` | Use with MANIFEST validation |
| Push to remote | `git push` | Use with repository guard |

## Recovery

If files are lost:
1. Run `/recover` for interactive recovery
2. Or use `/recover --latest` for quick restore
3. Backups are in `~/.claude-backups/`

## Where Deployment Projects Go

Since this is a tools domain, actual deployment projects should be created in their source domains:

```bash
# Framework deployments
framework/00-sprints/sprint-XX-deploy-v4/

# App deployments
app-prototyping/00-sprints/sprint-XX-production-release/

# Domain deployments
deep-research/00-pm/deployments/2024-09-release/
```

This keeps deployment artifacts with the code being deployed, while this domain provides the tools to deploy safely.

## Domain Philosophy

> "The deployment domain is the guardian of workspace integrity. It stands between users and data loss, ensuring every git operation is safe, validated, and recoverable."

This separation ensures that the powerful file creation capabilities of the development domain never conflict with the protective responsibilities of the deployment domain.

## Domain Type

**This is a TOOLS DOMAIN**: It provides capabilities and protection mechanisms, not project storage. Think of it as the "DevOps toolbox" that all other domains can use for safe operations.