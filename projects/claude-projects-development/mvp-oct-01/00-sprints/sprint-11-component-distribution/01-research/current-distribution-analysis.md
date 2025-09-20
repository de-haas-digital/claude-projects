# Current Component Distribution Analysis

## Overview

Our codebase currently has THREE `.claude/` directories with different component sets:

1. **Master** (`/Users/stephan/GitHub/claude-projects/.claude/`)
2. **Development Domain** (`/projects/claude-projects-development/.claude/`)
3. **Research Domain** (`/projects/deep-research/.claude/`)

## Current Distribution State

### Master `.claude/` Directory
- **Output-styles**: 1 (documentation-writer.md)
- **Agents**: 0 (empty directory)
- **Hooks**: 14 framework hooks
- **Commands**: Present
- **Scripts**: Present
- **Settings**: Both settings.json and settings.local.json

### Development Domain `.claude/`
- **Output-styles**: 2
  - claude-projects-builder.md (domain-specific)
  - documentation-writer.md (shared)
- **Agents**: 5 (claude-projects-* agents)
- **Hooks**: Domain-specific + framework hooks
- **Settings**: Domain-configured settings.json

### Research Domain `.claude/`
- **Output-styles**: 2
  - deep-research.md (domain-specific)
  - documentation-writer.md (shared)
- **Agents**: 11 (deep-research-* agents)
- **Hooks**: Domain-specific + framework hooks
- **Settings**: Domain-configured settings.json

## Git Status Analysis

From the git status, we see MANY deleted files:
- 5 claude-projects-* agents deleted
- 10 deep-research-* agents deleted
- Multiple hooks deleted
- Output-styles deleted

This suggests components were recently moved FROM master TO domain directories.

## Distribution Problems Identified

### 1. Incomplete Distribution
- Master `.claude/` has minimal components
- Domains have their specific components but may be missing framework essentials
- No clear distribution automation

### 2. Component Duplication
- documentation-writer.md appears in all three locations
- Framework hooks need to be in every domain
- No single source of truth for shared components

### 3. Missing Components
- Master has NO agents (directory is empty)
- Domains may be missing universal framework components
- No clear mapping of what goes where

### 4. Settings Confusion
- Master has both settings.json and settings.local.json
- Domains have their own settings.json
- No clear inheritance or override pattern

## Required Actions

1. **Define Component Categories**:
   - Universal (needed everywhere)
   - Domain-specific (only in that domain)
   - Framework-only (only in master)

2. **Create Distribution Map**:
   - Which components go to which domains
   - How shared components are managed
   - Version control strategy

3. **Implement Distribution Script**:
   - Automated copying from master to domains
   - Selective distribution based on domain
   - Conflict resolution

4. **Validate Distribution**:
   - Test Claude Code can access needed components
   - Verify no conflicts or duplicates
   - Ensure proper isolation

## Component Categories (Proposed)

### Universal Components (ALL domains need)
- Framework hooks (pre-framework-*, post-framework-*)
- Universal output-styles (documentation-writer)
- Core commands
- Base settings structure

### Domain-Specific Components
- Domain output-styles (claude-projects-builder, deep-research, etc.)
- Domain agents (*-validator, *-executor, etc.)
- Domain hooks (pre-research-*, pre-builder-*, etc.)
- Domain commands

### Master-Only Components
- Distribution scripts
- MANIFEST files
- Meta-configuration

## Next Steps

1. Design formal distribution strategy
2. Create distribution automation
3. Implement selective copying
4. Validate with test scenarios