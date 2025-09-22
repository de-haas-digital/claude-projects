# Claude Projects Deployment Domain

**Version**: 1.0
**Type**: Tools Domain (DevOps & Protection)
**Framework**: Claude Projects Framework 4.0
**Style:** devops-safe-operations
**Note**: This is a tools domain - actual deployment projects belong in their respective domains

## Purpose

This domain provides deployment tools, DevOps protection, and git operation safety for the Claude Projects Framework. It ensures:
- Zero file loss during git operations
- Safe repository management across the three-repository architecture
- Automated backup and recovery systems
- MANIFEST compliance enforcement
- Protected workspace operations

## Domain Structure

```
claude-projects-deployment/
├── .claude/                    # Deployment components
│   ├── agents/                # DevOps specialist agents
│   ├── hooks/                 # Git operation hooks
│   ├── output-styles/         # Safe operation methodologies
│   ├── commands/              # Workspace protection commands
│   └── scripts/               # DevOps utility scripts
└── CLAUDE.md                  # This file
```

## Key Components

### Agents
- `devops-workspace-guardian`: Monitors and protects workspace integrity
- `devops-recovery-specialist`: Handles file recovery and restoration
- `devops-manifest-validator`: Enforces MANIFEST ownership rules

### Hooks
- `pre-checkout-protection.sh`: Prevents file deletion during checkout
- `workspace-backup.sh`: Creates automatic backups
- `post-checkout-recovery.sh`: Verifies and recovers after checkout
- `pre-commit-manifest-check.sh`: Validates MANIFEST compliance
- `pre-push-repository-guard.sh`: Ensures correct repository targeting

### Output Style
- `devops-safe-operations`: Safety-first methodology for all git operations

### Commands
- `/safe-checkout`: Protected branch switching
- `/workspace-health`: Workspace integrity checking
- `/recover`: Emergency file recovery

## Integration

### With claude-projects-development
The deployment domain handles ALL git operations that the development domain cannot perform:
- Development creates files and updates MANIFESTs
- Deployment handles commits, pushes, checkouts, merges

### With Framework
Provides safety layer for the entire Claude Projects Framework:
- Protects framework files (.obsidian, ops, CLAUDE.md)
- Protects builder files (.claude/agents/claude-projects-*)
- Protects project files (projects/)

## Usage

### For Builders
When using claude-projects-builder style:
1. Builder creates/modifies files
2. Builder updates MANIFEST files
3. User switches to devops-safe-operations style
4. DevOps handles all git operations safely

### For Users
Direct commands for safe operations:
```bash
/safe-checkout feature-branch    # Protected checkout
/workspace-health                # Check integrity
/recover                         # Restore from backup
```

### For Git Operations
ALL git operations should go through this domain:
```bash
# Instead of: git checkout branch
# Use: /safe-checkout branch

# Instead of: git push
# Use: devops-safe-operations style with pre-push validation
```

## Safety Principles

1. **Validate Before Action**: Check safety before any operation
2. **Protect Critical Files**: Automatic backups of protected paths
3. **Execute with Monitoring**: Real-time tracking of changes
4. **Verify After Operation**: Ensure workspace integrity

## MANIFEST Enforcement

This domain enforces the three-repository MANIFEST system:
- **MANIFEST_FRAMEWORK.md**: Framework file ownership
- **MANIFEST_BUILDER.md**: Builder file ownership
- **MANIFEST_PROJECTS.md**: Project file ownership

All hooks and agents validate operations against these MANIFESTs.

## Recovery Capabilities

Multiple recovery strategies available:
- Latest backup restoration
- Specific backup selection
- Git history recovery
- Emergency reconstruction

Recovery time objective: < 1 minute for standard recovery

## Separation of Concerns

**This domain handles:**
- ✅ ALL git operations (checkout, commit, push, pull, merge)
- ✅ Workspace protection and validation
- ✅ Backup and recovery
- ✅ MANIFEST enforcement

**This domain does NOT handle:**
- ❌ Creating new components (use claude-projects-development)
- ❌ Building architectures (use claude-projects-development)
- ❌ Domain-specific logic (use respective domains)

## Success Metrics

- Zero unintended file deletions
- 100% recovery success rate
- < 5 second validation overhead
- MANIFEST compliance maintained
- Clear separation from development domain