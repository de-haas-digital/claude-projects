# Hooks Distribution MANIFEST

## Repository Assignment

This MANIFEST defines which hooks belong in which repository for the claude-projects framework.

### Public Repository: `claude-projects/framework`

These hooks provide core framework functionality required by all users:

```
post-framework-docs-sync.sh
post-framework-validation-trigger.sh
pre-framework-structure-validate.sh
stop-framework-quality-gate.sh
auto-switch-injector.sh
pre-domain-boundary-check.sh
post-write-trigger-docs-update.sh
```

**Count**: 7 hooks
**Purpose**: Universal framework operations
**Access**: Public

### Private Repository: `claude-projects/development`

These hooks contain proprietary methodologies and internal tools:

#### Claude-Projects-Builder Domain
```
pre-cpb-sprint-enforce.sh
post-cpb-parallel-monitor.sh
pre-builder-self-modification.sh
pre-task-validate-subagent.sh
```

**Count**: 4 hooks
**Purpose**: Internal development workflow
**Access**: Private (internal team only)

#### Deep-Research Domain
```
pre-plan-research.sh
plan-to-search-transition.sh
search-citation-guardian.sh
knowledge-base-integrity.sh
post-search-quality-gate.sh
post-validate-research-iteration.sh
```

**Count**: 6 hooks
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

Total hooks: 17
- Public: 7 (41%)
- Private: 10 (59%)

## Last Updated

Sprint 56 - Hooks Optimization
Date: 2025-01-14
Version: 1.0.0