# Single Repository Strategy Design

## Overview

This document defines the strategy for using a single repository for all Claude Projects assets while maintaining the EXACT same local file structure. NO files are moved or consolidated.

## Current Structure (UNCHANGED)

```
claude-projects/                    # Single repository root
├── .claude/                        # Root framework components
│   ├── agents/                     # Framework agents
│   ├── hooks/                      # Framework hooks
│   ├── output-styles/              # Framework styles
│   ├── commands/                   # Framework commands
│   └── scripts/                    # Framework scripts
├── projects/                       # Domain projects
│   ├── claude-projects-development/
│   │   ├── .claude/               # Builder domain components (KEPT SEPARATE)
│   │   │   ├── agents/            # Builder-specific agents
│   │   │   ├── hooks/             # Builder-specific hooks
│   │   │   └── output-styles/     # Builder-specific styles
│   │   └── mvp-oct-01/            # Active project
│   ├── deep-research/
│   │   └── .claude/               # Research domain components (KEPT SEPARATE)
│   │       ├── agents/            # Research-specific agents
│   │       └── output-styles/     # Research-specific styles
│   └── office-tools/
│       └── .claude/               # Office domain components (KEPT SEPARATE)
│           ├── agents/            # Office-specific agents
│           └── output-styles/     # Office-specific styles
├── ops/                            # Operational tools
├── MANIFEST_FRAMEWORK.md           # Framework distribution rules (inactive)
├── MANIFEST_BUILDER.md             # Builder distribution rules (inactive)
├── MANIFEST_PROJECTS.md            # Projects distribution rules (inactive)
├── CLAUDE.md                       # Main configuration
└── README.md                       # Project overview
```

## What Changes

### 1. Git Strategy Only
- Push everything to a SINGLE repository instead of three
- No more framework/builder/projects repository split
- All development happens in one place

### 2. Distribution Engine
- Set to "single-repo mode" (inactive)
- No files are distributed or moved
- Preserved for future multi-repo split if needed

### 3. MANIFEST Files
- Keep existing MANIFEST_FRAMEWORK.md, MANIFEST_BUILDER.md, MANIFEST_PROJECTS.md
- These document FUTURE distribution if we split
- Currently inactive but maintained

## What Does NOT Change

### 1. File Structure
- Every file stays exactly where it is
- No consolidation of .claude directories
- Each domain keeps its own .claude directory
- Complete separation maintained

### 2. Component Access
- Root .claude/ for framework components
- projects/*/`.claude/` for domain components
- No changes to how components are discovered

### 3. Development Workflow
- Still work in sprints
- Still create components in appropriate .claude directories
- Still follow all existing patterns

## Implementation Steps

### Step 1: Update Distribution Config
1. Create `.distribution-config` file
2. Set mode to "single-repo"
3. Disable distribution operations

### Step 2: Update Documentation
1. Update root CLAUDE.md to reflect single-repo strategy
2. Note that file structure remains unchanged
3. Document that this is a git strategy change only

### Step 3: Validation
1. Verify all components still function
2. Ensure no files were moved
3. Test that development workflow unchanged

### Step 4: Git Operations
1. Ensure all changes committed locally
2. Push to single repository (builder repo)
3. No longer push to framework/projects repos

## Benefits

1. **Simplified Development**: No cross-repository complexity
2. **Easier Onboarding**: Single repository to clone
3. **Faster Iteration**: No distribution delays
4. **Preserved Modularity**: Logical separation maintained
5. **Future Flexibility**: Can split repositories later

## Important Clarifications

### This is NOT a file consolidation
- **NO files are moved**
- **NO directories are merged**
- **NO .claude directories are combined**
- Each domain keeps its completely separate .claude directory

### This IS a git strategy change
- **Single repository** instead of three
- **Simplified git operations**
- **Easier collaboration**
- **Future splitting still possible**

## Notes for Future Splitting

When ready to split repositories:
1. Reactivate distribution engine
2. Use existing MANIFEST files
3. Run distribution to separate repos
4. Set up three git remotes
5. Push distributed assets to respective repos

The beauty is that NOTHING needs to change locally - the distribution engine already knows what goes where based on the MANIFEST files.