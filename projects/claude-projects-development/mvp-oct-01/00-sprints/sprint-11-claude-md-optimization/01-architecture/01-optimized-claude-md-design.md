# Optimized Master CLAUDE.md Design

## Overview

This document presents the optimized design for the master CLAUDE.md file, reducing size from 421 to approximately 275 lines while improving clarity and maintainability.

## Design Principles

1. **Single Source of Truth**: Each concept explained once
2. **Reference Over Repetition**: Use tables and cross-references
3. **Configuration Only**: No state tracking in CLAUDE.md
4. **Progressive Disclosure**: Core concepts first, details later

## Proposed Structure

### Section 1: Framework Identity (10 lines)
```markdown
# Claude Projects Framework

**Version**: 4.0
**Architecture**: Domain Distribution Model
**Configuration**: This file + domain-specific CLAUDE.md
```

### Section 2: Core Concepts (25 lines)
```markdown
## Core Architecture

The framework operates through five control points:

| Control Point | Location | Purpose |
|--------------|----------|---------|
| CLAUDE.md | Root & Domain | System configuration |
| Output Styles | .claude/output-styles/ | Domain workflows |
| Subagents | .claude/agents/ | Task specialization |
| Hooks | .claude/hooks/ | Methodology enforcement |
| Commands | .claude/commands/ | User automation |
```

### Section 3: Universal Project Structure (30 lines)
```markdown
## Project Structure

All projects follow this pattern:

$HOME/GitHub/claude-projects/
├── .claude/                    # Master components (source of truth)
├── projects/                   # Domain workspaces
│   └── {domain}/              # Domain directory
│       ├── .claude/           # Domain-specific components
│       └── {project}/         # Project work
│           ├── 00-pm/         # Project management (REQUIRED)
│           ├── 00-sprints/    # Sprint execution (REQUIRED)
│           └── 99-research/   # Research assets (OPTIONAL)

Sprint Structure:
00-sprints/sprint-{N}-{slug}/
├── .ceremony-state.json       # Workflow tracking (REQUIRED)
├── README.md                  # Goals & deliverables
├── 01-{phase}/                # Phase directories
└── 99-artifacts/              # Sprint outputs
```

### Section 4: Context & Capabilities Matrix (40 lines)
```markdown
## Context Capabilities

| Context | Detection | Can Do | Cannot Do |
|---------|-----------|--------|-----------|
| Framework | No "development" in path | Use styles, Create projects | Modify core |
| Development | Has "development" in path | Everything | - |
| Single-Project | No projects/ dir | Project work | Framework changes |

Working Directory Rules:
- Claude Code loads .claude/ from current directory only
- Each domain has isolated .claude/ configuration
- No parent directory traversal for .claude/
```

### Section 5: Domain Registry (20 lines)
```markdown
## Active Domains

| Domain | Output Style | Purpose | Distribution |
|--------|-------------|---------|--------------|
| claude-projects-development | claude-projects-builder | Framework development | Private |
| deep-research | deep-research | AI-powered research | Public |
| framework | - | Universal operations | Public |

Domain Configuration:
- Each domain has minimal CLAUDE.md (see template)
- State tracking in STATUS.md (not sent to Claude)
- Components distributed based on MANIFEST.md
```

### Section 6: Quality Standards (15 lines)
```markdown
## Standards & Anti-Patterns

Standards:
- Files: <500 lines
- Naming: kebab-case
- Depth: Max 3 levels
- Format: Markdown

Never:
- Mix config with state
- Create project-specific CLAUDE.md
- Skip required directories
- Put logic in Obsidian
```

### Section 7: Hook Rules (20 lines)
```markdown
## Hook Guidelines

Requirements:
- Execute in <60 seconds
- Exit codes: 0=success, 2=block
- Never block 99-research/
- Be idempotent

Hook-to-Agent Bridge:
File Change → Hook → Signal File → Command → Agent
```

### Section 8: Distribution Model (25 lines)
```markdown
## Distribution Architecture

Master Repository:
.claude/                        # ALL components
├── agents/                     # All domains
├── hooks/                      # All domains
└── output-styles/              # All domains

Domain Distribution:
projects/{domain}/.claude/      # Domain subset
├── agents/                     # Domain + universal
├── hooks/                      # Framework + domain
├── output-styles/              # Domain style
└── settings.json              # Auto-generated

MANIFEST.md defines distribution rules
```

### Section 9: Reference Section (40 lines)
```markdown
## Quick Reference

### Paths
- Development: /projects/claude-projects-development/mvp-oct-01/
- Research: /projects/deep-research/{project}/
- Framework: /projects/ (root)

### Required Directories
- 00-pm/ - Project management
- 00-sprints/ - Sprint execution
- .ceremony-state.json - Sprint tracking

### File Naming
- Sprints: sprint-{N}-{slug}
- Hooks: {pre|post|stop}-{domain}-{purpose}.sh
- Agents: {domain}-{function}.md
- Styles: {domain}.md

### Version History
- 4.0: Optimized structure (current)
- 3.1: Domain distribution
- 3.0: Multi-domain support
- 2.0: Framework architecture
```

## Size Analysis

| Section | Lines | Purpose |
|---------|-------|---------|
| Framework Identity | 10 | Version, architecture |
| Core Concepts | 25 | Control points |
| Project Structure | 30 | Universal patterns |
| Capabilities | 40 | Context matrix |
| Domain Registry | 20 | Active domains |
| Standards | 15 | Quality rules |
| Hooks | 20 | Hook guidelines |
| Distribution | 25 | Component model |
| Reference | 40 | Quick lookup |
| Formatting | 50 | Spacing, headers |
| **TOTAL** | **275** | **35% reduction** |

## Key Improvements

### Consolidations
- Combined 3 structure sections into 1
- Merged capability lists into matrix
- Unified distribution explanations

### Removals
- Redundant structure explanations
- Verbose capability lists
- Historical information
- State tracking

### Additions
- Clear version number
- Capability matrix
- Quick reference section
- Domain template reference

## Benefits

1. **Performance**: 35% smaller file to parse
2. **Clarity**: Single location for each concept
3. **Maintenance**: Easier to update
4. **Usability**: Quick reference section
5. **Consistency**: Clear templates and patterns

## Migration Impact

- All existing functionality preserved
- Clearer documentation structure
- Better separation of concerns
- Improved load performance

---

*Design Document - Sprint 11: CLAUDE.md Optimization*
*Phase 2: Design*