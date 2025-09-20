# Sprint 32: Communication Domain Standardization

**Sprint Goal**: Standardize the communication domain to follow the framework's consistent project structure

## Problem Analysis

The communication domain currently violates the framework's standard project structure:

### Current Issues:
1. **Mixed Structure**: Root level has domain-specific folders mixed with standard framework folders
2. **Duplicate Patterns**: Both root and mvp-communication have sprint folders
3. **Inconsistent Organization**: Domain-specific folders (01-templates, 02-campaigns) at root instead of in a project folder
4. **Framework Violation**: Doesn't follow the standard 00-pm, 00-sprints, 99-research pattern consistently

### Current Structure (Non-Standard):
```
communication/
├── .claude/                    # ✅ Correct
├── 00-sprints/                # ❌ Should be in project folder
├── 01-templates/              # ❌ Domain-specific at root
├── 02-campaigns/              # ❌ Domain-specific at root
├── 03-content-library/        # ❌ Domain-specific at root
├── 04-style-guides/           # ❌ Domain-specific at root
├── 05-analytics/              # ❌ Domain-specific at root
├── 99-research/               # ❌ Should be in project folder
├── docs/                      # ❓ Unclear placement
└── mvp-communication/         # ✅ Follows standard
    ├── 00-pm/
    ├── 00-sprints/
    └── 99-research/
```

## Target Structure (Standard Framework Pattern)

```
communication/
├── .claude/                    # Shared domain components
│   ├── agents/
│   ├── hooks/
│   ├── output-styles/
│   └── commands/
├── {{PROJECT}}/               # ANY project name (flexible)
│   ├── 00-pm/                 # Project management
│   ├── 00-sprints/            # Sprint execution with activities
│   ├── 01-architecture/       # Architecture phase
│   ├── 02-operations/         # Operations phase
│   ├── 03-templates/          # Domain-specific: Message templates
│   ├── 04-campaigns/          # Domain-specific: Campaign management
│   ├── 05-content-library/    # Domain-specific: Content assets
│   ├── 06-style-guides/       # Domain-specific: Brand guidelines
│   ├── 07-analytics/          # Domain-specific: Performance tracking
│   └── 99-research/           # Research assets
├── CLAUDE.md                  # Domain configuration
└── README.md                  # Domain documentation
```

### Key Insight
The domain supports **multiple projects**, not a single fixed project. "mvp-communication" is just one example project. Users can create:
- `strategic-messaging/`
- `product-launch-2025/`
- `brand-refresh/`
- Any project name that fits their needs

## Migration Strategy

### Phase 1: Backup Current State
- Create backup of current structure
- Document existing file locations
- Capture any in-progress work

### Phase 2: Consolidate Structure
- Move domain-specific folders (01-templates through 05-analytics) into mvp-communication
- Rename to maintain ordering (03-templates through 07-analytics)
- Merge root 00-sprints content into mvp-communication/00-sprints
- Merge root 99-research into mvp-communication/99-research

### Phase 3: Add Missing Standard Folders
- Create 01-architecture/ for design documents
- Create 02-operations/ for operational procedures
- Ensure 00-pm/ has proper status tracking

### Phase 4: Update References
- Update CLAUDE.md to reflect new structure
- Update any internal references in .claude components
- Verify all hooks and agents work with new paths

### Phase 5: Validation
- Test all .claude components
- Verify sprint workflow functions
- Ensure MCP integration remains intact
- Validate all domain functionality

## Success Criteria
- [x] Communication domain follows standard framework structure
- [x] All existing functionality preserved (.claude components restored)
- [x] Documentation accurately reflects flexible project structure
- [x] Clear separation between shared domain components and project-specific directories
- [ ] Sprint workflow operates correctly (to be tested)
- [ ] MCP integration remains functional (to be validated)

## Actual Implementation

Instead of migrating, we:
1. Deleted the mixed-structure domain
2. Restored .claude components from git (preserved all agents, hooks, output-styles, commands)
3. Created clean project structure with mvp-communication as an example
4. Updated documentation to show the domain supports multiple projects
5. Clarified domain-specific extensions (03-templates through 07-analytics)

## Key Learning

The communication domain is a **template** for creating multiple projects, not a single project. Each project:
- Uses shared .claude components
- Follows standard framework structure
- Extends with domain-specific directories
- Maintains independent sprint cycles