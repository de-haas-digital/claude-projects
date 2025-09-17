# Hooks Distribution MANIFEST

## Critical Purpose

This MANIFEST is a **DISTRIBUTION STRATEGY DOCUMENT** that answers one key question:
**"When we sync/distribute the framework, which hooks go to which repository?"**

### What This Document IS:
- A distribution plan for repository synchronization
- A rulebook for which components are public vs private
- A guide for automated sync scripts to know what to copy where

### What This Document IS NOT:
- A list of all hooks that currently exist
- A development guide
- An execution or usage manual

## The Distribution Problem This Solves

We develop everything in one place (`claude-projects/.claude/`) but need to distribute selectively:
- **Public Repository**: Gets only stable, user-facing hooks
- **Private Repository**: Keeps proprietary methodology and builder hooks
- **This MANIFEST**: Tells our sync scripts exactly what goes where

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

#### Framework Domain Hooks (13 currently exist)

**DISTRIBUTE TO PUBLIC**: These provide core framework functionality
```
prompt-framework-trigger-switch.sh          # Auto-switches output styles based on context
post-framework-sync-docs.sh                 # Syncs documentation after changes
post-framework-trigger-validation.sh        # Triggers validation after operations
post-framework-sprint-closedown.sh          # Triggers automatic closedown after validation
post-framework-design-approval-gate.sh      # Triggers design approval gate
post-framework-trigger-docs.sh              # Triggers documentation updates
pre-framework-validate-structure.sh         # Validates project structure before operations
pre-framework-validate-sprint-naming.sh     # Validates sprint naming conventions
pre-framework-enforce-sprint-structure.sh   # Enforces sprint structure with .ceremony-state.json
pre-framework-enforce-initialization.sh     # Enforces initialization ceremonies
pre-framework-approval-enforcement.sh       # Enforces approval gates
pre-framework-check-boundary.sh             # Checks domain boundaries before operations
stop-framework-check-quality.sh             # Quality checks at session end
```

#### Research Domain Hooks (6 currently exist)

**DISTRIBUTE TO PUBLIC**: Deep-research methodology hooks
```
pre-research-validate-plan.sh               # Validates research planning phase
pre-research-guard-citations.sh             # Guards citation integrity
post-research-check-transition.sh           # Checks phase transitions
post-research-validate-knowledge.sh         # Validates knowledge graph updates
post-research-check-quality.sh              # Quality gates for search results
post-research-validate-iteration.sh         # Validates research iterations
```

**Current State**: 19 hooks total (13 framework + 6 research)
**Public Distribution**: All 19 hooks (framework provides core, research provides domain)
**Purpose**: Framework usage (both universal operations and research workflows)
**Access**: Public

### Private Repository: `claude-projects/development`

#### Builder Domain Hooks (0 currently exist)

**NOTE**: The settings.json referenced 4 builder hooks that don't exist:
- `pre-builder-enforce-sprint.sh` (NOT FOUND)
- `post-builder-monitor-parallel.sh` (NOT FOUND)
- `pre-builder-guard-modification.sh` (NOT FOUND)
- `pre-builder-validate-subagent.sh` (NOT FOUND)

**Sprint 10 Action**: Removed these references from settings.json
**Future Decision**: Create these hooks if builder domain needs them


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

## Current Inventory vs Distribution Plan

### What Actually Exists:
- Total hooks: 19
- Framework hooks: 13
- Research hooks: 6
- Builder hooks: 0 (were referenced but don't exist)

### Distribution Plan:
- **Public Repository**: All 19 existing hooks
- **Private Repository**: None currently (builder hooks don't exist)

## Migration Status

### Sprint 57 Update
- **Status**: ✅ Migration Complete
- **Old hooks**: Removed (backed up to `.claude/hooks/backup-sprint-57/`)
- **New hooks**: All 19 hooks using mandatory domain components
- **settings.json**: Updated to use new hook names

## Last Updated

Sprint 10 - Claude Root Cleanup
Date: 2025-09-16
Version: 3.0.0

### Change Log
- v3.0.0 (Sprint 10): Corrected counts, removed non-existent builder hooks, clarified distribution purpose
- v2.0.2 (Sprint 57): Added post-framework-design-approval-gate hook and registered in settings
- v2.0.1 (Sprint 57): Added post-framework-sprint-closedown hook
- v2.0.0 (Sprint 57): Mandatory domain naming convention
- v1.0.1 (Sprint 56): Initial MANIFEST creation