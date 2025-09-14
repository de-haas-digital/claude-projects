# Hooks Distribution MANIFEST

## Purpose

This MANIFEST defines the **distribution rules** for hooks across repositories, NOT the local development structure.

## Development vs Distribution Model

**Development (Local)**: All hooks live in `~/GitHub/claude-projects/.claude/hooks/` for convenience.

**Distribution (Release)**: Hooks are selectively copied to different repositories based on domain:

## Repository Assignment Rules

### Naming Convention
All hooks follow the pattern: `{lifecycle}-{domain}-{action}[-{target}].sh`

The **domain** component determines repository assignment:
- `framework` → Public repository (universal framework operations)
- `research` → Public repository (users doing deep-research with framework)
- `builder` → Private repository (developing/building the framework itself)
- `prototype` → Private repository (internal prototyping tools)

### Public Repository: `claude-projects/framework`

These hooks provide functionality for framework users (domains: `framework` and `research`):

#### Framework Domain Hooks (10)
```
prompt-framework-trigger-switch.sh          # Auto-switches output styles based on context
post-framework-sync-docs.sh                 # Syncs documentation after changes
post-framework-trigger-validation.sh        # Triggers validation after operations
post-framework-sprint-closedown.sh          # Triggers automatic closedown after validation
post-framework-design-approval-gate.sh      # Triggers design approval gate when 3+ docs in 01-architecture/
pre-framework-validate-structure.sh         # Validates project structure before operations
pre-framework-validate-sprint-naming.sh     # Validates sprint naming conventions
stop-framework-check-quality.sh             # Quality checks at session end
pre-framework-check-boundary.sh             # Checks domain boundaries before operations
post-framework-trigger-docs.sh              # Triggers documentation updates after writes
```

#### Research Domain Hooks (6)
```
pre-research-validate-plan.sh               # Validates research planning phase
post-research-check-transition.sh           # Checks phase transitions
pre-research-guard-citations.sh             # Guards citation integrity
post-research-validate-knowledge.sh         # Validates knowledge graph updates
post-research-check-quality.sh              # Quality gates for search results
post-research-validate-iteration.sh         # Validates research iterations
```

**Total Count**: 16 hooks (10 framework + 6 research)
**Purpose**: Framework usage (both universal operations and research workflows)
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

**Count**: 4 hooks
**Domain**: builder
**Purpose**: Framework development and building
**Access**: Private (internal development only)

## Distribution Rules

1. **Public Hooks** (domain: `framework`):
   - Ship with framework distribution
   - Open source, MIT licensed
   - Community contributions accepted
   - **Location**: `claude-projects/framework`

2. **Private Hooks** (domain: `builder`, `research`, `prototype`):
   - Remain in development repository
   - Proprietary, not distributed
   - Internal maintenance only
   - **Location**: `claude-projects/development`

## Local Development Workflow

1. **Develop**: Work with all hooks in local `claude-projects/.claude/hooks/`
2. **Test**: All hooks available locally for testing
3. **Distribute**: Use domain component to copy to appropriate repositories
4. **Release**: Each repository contains only its designated hooks

This pattern allows monorepo convenience during development with multi-repo distribution for users.

## Validation

Total hooks: 19
- Public: 16 (84%) - 10 framework + 6 research
- Private: 3 (16%) - 4 builder (minus duplicates)

## Migration Status

### Sprint 57 Update
- **Status**: ✅ Migration Complete
- **Old hooks**: Removed (backed up to `.claude/hooks/backup-sprint-57/`)
- **New hooks**: All 19 hooks using mandatory domain components
- **settings.json**: Updated to use new hook names

## Last Updated

Sprint 57 - Hook Naming Improvements
Date: 2025-01-14
Version: 2.0.2

### Change Log
- v2.0.2 (Sprint 57): Added post-framework-design-approval-gate hook and registered in settings
- v2.0.1 (Sprint 57): Added post-framework-sprint-closedown hook
- v2.0.0 (Sprint 57): Mandatory domain naming convention
- v1.0.1 (Sprint 56): Initial MANIFEST creation