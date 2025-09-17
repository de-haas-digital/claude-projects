# Hooks Distribution MANIFEST - Lean Canvas Domain

## Purpose

This MANIFEST defines the distribution rules for lean-canvas domain hooks, following Sprint 56+ conventions.

## Development vs Distribution Model

**Development (Local)**: Hooks live in `~/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/` for domain-specific operations.

**Distribution (Release)**: Canvas hooks are domain-specific and remain in the lean-canvas project repository.

## Repository Assignment Rules

### Naming Convention
All hooks follow the pattern: `{lifecycle}-{domain}-{action}[-{target}].sh`

The **domain** component for lean-canvas: `canvas`

### Canvas Domain Hooks (Domain-Specific)

These hooks provide lean canvas workflow automation and validation:

#### Canvas Domain Hooks (4)
```
post-canvas-check-iteration.sh              # Checks iteration progress after canvas modifications
post-canvas-trigger-validation.sh           # Auto-triggers validation workflow after canvas changes
pre-canvas-validate-structure.sh            # Validates canvas structure before operations
stop-canvas-quality-check.sh                # Final quality validation at session end (NEW)
```

**Total Count**: 4 hooks
**Purpose**: Lean canvas workflow automation and validation
**Access**: Domain-specific (lean-canvas projects)
**Performance**: Domain tier (10-20 seconds for most, 30s max for quality check)

## Distribution Rules

**Canvas Domain Hooks** (domain: `canvas`):
- Remain in lean-canvas project repository
- Domain-specific functionality
- Canvas methodology automation
- **Location**: `projects/lean-canvas/.claude/hooks/`

## Local Development Workflow

1. **Develop**: Work with hooks in `projects/lean-canvas/.claude/hooks/`
2. **Test**: Hooks available locally for lean canvas projects
3. **Deploy**: Hooks remain in domain-specific project
4. **Use**: Canvas hooks trigger automatically on canvas modifications and session completion

This pattern provides domain isolation while maintaining framework integration.

## Validation

Total hooks: 4
- Canvas domain: 4 (100%)
- Pre hooks: 1 (25%)
- Post hooks: 2 (50%)
- Stop hooks: 1 (25%)

## Sprint 56+ Compliance

### Performance Standards
- **Domain Tier**: 10-20 seconds maximum (30s for comprehensive quality checks)
- **Timeout Enforcement**: Required for all hooks
- **Error Handling**: Proper exit codes (0=success, 2=block, 1=warning)

### Naming Standards
- **Pattern**: `{event}-canvas-{function}.sh`
- **Events**: `pre`, `post`, `stop`
- **Domain**: `canvas` (lean-canvas)
- **Functions**: descriptive actions (validate-structure, trigger-validation, quality-check)

### Communication Pattern
- **Agent Communication**: Signal files (no direct invocation)
- **Workflow Integration**: Hook-to-Agent bridge pattern
- **Async Processing**: Signal files enable async agent processing

## Last Updated

Sprint 56+ - Canvas Domain Hook System
Date: 2025-09-16
Version: 1.0.2

### Change Log
- v1.0.2 (Sprint 56+): Added stop-canvas-quality-check.sh for final session quality validation
- v1.0.1 (Sprint 56+): Updated MANIFEST to reflect all 4 canvas domain hooks
- v1.0.0 (Sprint 56+): Initial canvas domain hook creation with post-canvas-trigger-validation.sh