# Hooks Distribution MANIFEST

## Repository Assignment

### Public Repository: `claude-projects/framework`

#### Framework Hooks (Core Installation System)
- `post-framework-design-approval-gate.sh` - Design validation gateway for installation workflows
- `post-framework-sprint-closedown.sh` - Sprint completion procedures for installation cycles
- `post-framework-sync-docs.sh` - Documentation synchronization after installation changes
- `post-framework-terminal-config-validate.sh` - **NEW** Terminal configuration validation post-setup
- `post-framework-trigger-docs.sh` - Documentation generation triggers for installation
- `post-framework-trigger-validation.sh` - Post-installation validation cascade triggers
- `pre-framework-approval-enforcement.sh` - Installation approval requirement enforcement
- `pre-framework-check-boundary.sh` - Installation boundary and context validation
- `pre-framework-enforce-initialization.sh` - Project initialization requirement enforcement
- `pre-framework-enforce-sprint-structure.sh` - Sprint structure compliance for installation
- `pre-framework-install-validate.sh` - Core installation prerequisite validation
- `pre-framework-terminal-check.sh` - **NEW** Obsidian Terminal plugin mandatory validation
- `pre-framework-validate-sprint-naming.sh` - Sprint naming convention validation
- `pre-framework-validate-structure.sh` - Project structure compliance validation
- `prompt-framework-trigger-switch.sh` - Domain switching triggers for installation context
- `stop-framework-check-quality.sh` - Final quality gate for installation completion

**Count**: 16 hooks

### Private Repository: `claude-projects/development`

#### Domain Hooks
*None in installation-system domain (Framework-only domain)*

#### Builder Hooks
*None in installation-system domain (Framework-only domain)*

## Sprint 56 Performance Classification

### Framework Hooks (3-10 second limits)
- **UserPromptSubmit**: 1 hook (3-5s limit)
  - `prompt-framework-trigger-switch.sh`
- **PreToolUse**: 7 hooks (5-10s limit)
  - `pre-framework-approval-enforcement.sh`
  - `pre-framework-check-boundary.sh`
  - `pre-framework-enforce-initialization.sh`
  - `pre-framework-enforce-sprint-structure.sh`
  - `pre-framework-install-validate.sh`
  - `pre-framework-terminal-check.sh` ⭐ **NEW MANDATORY TERMINAL CHECK**
  - `pre-framework-validate-sprint-naming.sh`
  - `pre-framework-validate-structure.sh`
- **PostToolUse**: 6 hooks (5-10s limit)
  - `post-framework-design-approval-gate.sh`
  - `post-framework-sprint-closedown.sh`
  - `post-framework-sync-docs.sh`
  - `post-framework-terminal-config-validate.sh` ⭐ **NEW TERMINAL VALIDATION**
  - `post-framework-trigger-docs.sh`
  - `post-framework-trigger-validation.sh`
- **Stop**: 1 hook (5-10s limit)
  - `stop-framework-check-quality.sh`

## Terminal Integration Enhancement

### NEW Terminal Hooks (Sprint 56)
1. **`pre-framework-terminal-check.sh`**
   - **Purpose**: MANDATORY Obsidian Terminal plugin validation
   - **Timing**: PreToolUse (before installation procedures)
   - **Behavior**: BLOCKS installation if Terminal plugin missing
   - **Performance**: 3-5 seconds (framework validation)
   - **Exit Code 2**: Installation blocked if plugin not found

2. **`post-framework-terminal-config-validate.sh`**
   - **Purpose**: Terminal configuration validation after setup
   - **Timing**: PostToolUse (after configuration procedures)
   - **Behavior**: Validates data.json, executable scripts, font settings
   - **Performance**: 5-10 seconds (comprehensive validation)
   - **Exit Code 1**: Warning for config issues (non-blocking)

### Terminal as Mandatory Component
- Terminal plugin is now **REQUIRED** (not optional) for installation
- Pre-installation validation **BLOCKS** if Terminal missing
- Post-installation validation ensures proper configuration
- Framework-tier hooks ensure universal enforcement

## Validation

**Total hooks**: 16
- **Public (Framework)**: 16 (100%)
- **Private (Domain/Builder)**: 0 (0%)

**Installation-system domain characteristic**: Framework-only hooks
- Pure installation infrastructure
- No domain-specific methodologies
- No internal builder tools
- 100% public, reusable components

## Last Updated
Sprint 56 - Terminal Integration & Performance Optimization
Date: 2024-09-19
Enhancement: Terminal plugin made mandatory component with dedicated validation hooks