# Hooks Distribution MANIFEST

## Purpose

This MANIFEST defines the **distribution rules** for hooks across domains and repositories, implementing the Sprint 18 naming convention architecture.

## Sprint 18 Naming Convention Model

**Development (Local)**: All hooks live in `~/GitHub/claude-projects/.claude/hooks/` for convenience.

**Distribution (Automatic)**: Hooks are automatically distributed to domains based on classification:

## Hook Classification & Distribution Rules

### New Naming Convention (Sprint 18)

All hooks follow these semantic patterns:

#### Universal Hooks: `universal-*`
- **Purpose**: Core framework operations required by ALL domains
- **Distribution**: Deploy to every domain automatically
- **Registry**: Managed centrally in `.claude/hooks/registry.json`
- **Source**: claude-projects-development domain

#### Development Hooks: `claude-projects-development-*`
- **Purpose**: Framework development workflow operations
- **Distribution**: Deploy ONLY to claude-projects-development domain
- **Registry**: Private to development domain
- **Source**: claude-projects-development domain

#### Domain-Specific Hooks: `{domain}-*`
- **Purpose**: Domain-specific operations (lean-canvas, deep-research, etc.)
- **Distribution**: Deploy ONLY to the specific domain
- **Registry**: Managed by individual domains
- **Source**: Individual domains

#### Legacy Hooks: `framework-*` (DEPRECATED)
- **Status**: Migration required to universal-* or claude-projects-development-*
- **Action**: Automated migration via hook-manager
- **Timeline**: Phase out in Sprint 19

### Public Repository: `claude-projects/framework`

These hooks provide functionality for framework users (domains: `framework`, `research`, and `canvas`):

#### Universal Domain Hooks (1)
```
universal-auto-distribute.sh                 # Automatic distribution of framework-level assets
```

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

#### Canvas Domain Hooks (1)
```
post-canvas-check-iteration.sh              # Monitors canvas updates for iteration opportunities
```

**Total Count**: 18 hooks (1 universal + 10 framework + 6 research + 1 canvas)
**Purpose**: Framework usage (universal operations, research workflows, and canvas methodologies)
**Access**: Public

### Private Repository: `claude-projects/development`

These hooks contain proprietary methodologies and internal tools:

#### Claude-Projects-Development Domain (domain: `claude-projects-development`)
```
post-claude-projects-development-auto-distribute.sh  # Domain-specific distribution hook for private assets
```

**Count**: 1 hook
**Domain**: claude-projects-development
**Purpose**: Domain-specific distribution management for private assets
**Access**: Private (development domain only)
**Classification**: Development tier, specialized for handling proprietary methodology distribution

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

1. **Public Hooks** (domain: `universal`, `framework`, `canvas`):
   - Ship with framework distribution
   - Open source, MIT licensed
   - Community contributions accepted
   - **Location**: `claude-projects/framework`

2. **Private Hooks** (domain: `builder`, `research`, `prototype`, `claude-projects-development`):
   - Remain in development repository
   - Proprietary, not distributed
   - Internal maintenance only
   - **Location**: `claude-projects/development`

3. **Domain-Specific Distribution Hooks** (new classification):
   - Handle domain-specific distribution logic
   - Enforce private asset boundaries
   - Integrate with universal distribution engine
   - **Example**: `post-claude-projects-development-auto-distribute.sh`

## Local Development Workflow

1. **Develop**: Work with all hooks in local `claude-projects/.claude/hooks/`
2. **Test**: All hooks available locally for testing
3. **Distribute**: Use domain component to copy to appropriate repositories
4. **Release**: Each repository contains only its designated hooks

This pattern allows monorepo convenience during development with multi-repo distribution for users.

## Validation

Total hooks: 22
- Public: 18 (82%) - 1 universal + 10 framework + 6 research + 1 canvas
- Private: 4 (18%) - 1 claude-projects-development + 4 builder + 4 deep-research (minus duplicates)

## Migration Status

### Sprint 59 Update
- **Status**: ✅ Domain-Specific Distribution Hook Added
- **Added**: post-claude-projects-development-auto-distribute.sh
- **Classification**: Development tier (private)
- **Purpose**: Handle domain-specific distribution logic for private assets
- **Features**:
  - Private asset boundary enforcement
  - MANIFEST compliance validation
  - Competitive advantage exposure detection
  - Integration with universal distribution engine
  - State tracking for distribution operations

### Sprint 18 Update
- **Status**: ✅ Universal Hook Added
- **New hook**: universal-auto-distribute.sh for automatic framework asset distribution
- **Purpose**: Automates distribution of framework-level assets after modifications
- **Performance**: 8-10s (universal hook limit compliance)

### Sprint 57 Update
- **Status**: ✅ Migration Complete
- **Old hooks**: Removed (backed up to `.claude/hooks/backup-sprint-57/`)
- **New hooks**: All 19 hooks using mandatory domain components
- **settings.json**: Updated to use new hook names

## Last Updated

Sprint 59 - Domain-Specific Distribution Hook
Date: 2025-09-17
Version: 2.3.0

### Change Log
- v2.3.0 (Sprint 59): Added claude-projects-development domain-specific distribution hook with private asset handling
- v2.2.0 (Sprint 18): Added universal-auto-distribute.sh hook for framework asset distribution
- v2.1.0 (Sprint 58): Added canvas domain with post-canvas-check-iteration hook
- v2.0.2 (Sprint 57): Added post-framework-design-approval-gate hook and registered in settings
- v2.0.1 (Sprint 57): Added post-framework-sprint-closedown hook
- v2.0.0 (Sprint 57): Mandatory domain naming convention
- v1.0.1 (Sprint 56): Initial MANIFEST creation