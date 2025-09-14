# Hooks Distribution MANIFEST

## Repository Assignment

This MANIFEST defines which hooks belong in which repository based on their domain component.

### Naming Convention
All hooks follow the pattern: `{lifecycle}-{domain}-{action}[-{target}].sh`

The **domain** component determines repository assignment:
- `framework` → Public repository
- `builder`, `research`, `prototype` → Private repository

### Public Repository: `claude-projects/framework`

These hooks provide core framework functionality required by all users (domain: `framework`):

```
prompt-framework-trigger-switch.sh          # Auto-switches output styles based on context
post-framework-sync-docs.sh                 # Syncs documentation after changes
post-framework-trigger-validation.sh        # Triggers validation after operations
pre-framework-validate-structure.sh         # Validates project structure before operations
pre-framework-validate-sprint-naming.sh     # Validates sprint naming conventions
stop-framework-check-quality.sh             # Quality checks at session end
pre-framework-check-boundary.sh             # Checks domain boundaries before operations
post-framework-trigger-docs.sh              # Triggers documentation updates after writes
```

**Count**: 8 hooks
**Domain**: framework
**Purpose**: Universal framework operations
**Access**: Public

### Private Repository: `claude-projects/development`

These hooks contain proprietary methodologies and internal tools:

#### Claude-Projects-Builder Domain (domain: `builder`)
```
pre-builder-enforce-sprint.sh               # Enforces sprint creation for architectural work
post-builder-monitor-parallel.sh            # Monitors parallel task execution
pre-builder-guard-modification.sh           # Guards against self-modification
pre-builder-validate-subagent.sh            # Validates subagent usage patterns
```

**Count**: 4 hooks
**Domain**: builder
**Purpose**: Internal development workflow
**Access**: Private (internal team only)

#### Deep-Research Domain (domain: `research`)
```
pre-research-validate-plan.sh               # Validates research planning phase
post-research-check-transition.sh           # Checks phase transitions
pre-research-guard-citations.sh             # Guards citation integrity
post-research-validate-knowledge.sh         # Validates knowledge graph updates
post-research-check-quality.sh              # Quality gates for search results
post-research-validate-iteration.sh         # Validates research iterations
```

**Count**: 6 hooks
**Domain**: research
**Purpose**: Proprietary research methodology
**Access**: Private (competitive advantage)

## Distribution Rules

1. **Public Hooks**:
   - Ship with framework distribution
   - Open source, MIT licensed
   - Community contributions accepted

2. **Private Hooks**:
   - Remain in development repository
   - Proprietary, not distributed
   - Internal maintenance only

## Validation

Total hooks: 18
- Public: 8 (44%)
- Private: 10 (56%)

## Migration Status

### Sprint 57 Update
- **Status**: ✅ Migration Complete
- **Old hooks**: Removed (backed up to `.claude/hooks/backup-sprint-57/`)
- **New hooks**: All 18 hooks using mandatory domain components
- **settings.json**: Updated to use new hook names

## Last Updated

Sprint 57 - Hook Naming Improvements
Date: 2025-01-14
Version: 2.0.0

### Change Log
- v2.0.0 (Sprint 57): Mandatory domain naming convention
- v1.0.1 (Sprint 56): Initial MANIFEST creation