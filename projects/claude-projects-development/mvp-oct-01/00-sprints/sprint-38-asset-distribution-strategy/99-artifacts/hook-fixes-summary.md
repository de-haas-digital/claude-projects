# Hook Configuration Fixes

## Problem
After deleting duplicate framework hooks, the system was still trying to execute them, causing "No such file or directory" errors.

## Root Causes
1. **settings.json** in claude-projects-development referenced deleted hooks
2. **registry.json** still referenced old `universal-auto-distribute.sh` name

## Fixes Applied

### 1. Updated settings.json (local, gitignored)
**Location**: `projects/claude-projects-development/.claude/settings.json`

**Changes**:
- PreToolUse hooks → Point to root `.claude/hooks/pre-framework-*.sh`
- PostToolUse hooks → Point to root `.claude/hooks/post-framework-*.sh`
- `universal-auto-distribute.sh` → `builder-auto-distribute.sh`
- `post-installation-system-verify.sh` → Moved to installation domain

### 2. Updated registry.json (committed)
**Location**: `.claude/hooks/registry.json`
**Commit**: 5645f55

**Changes**:
- `universal-auto-distribute.sh` → `builder-auto-distribute.sh`
- Source path updated to `.claude/hooks/builder-auto-distribute.sh`

## Validation
The hook errors should now be resolved:
- ✅ Framework hooks point to root (where they exist)
- ✅ Builder hook renamed consistently everywhere
- ✅ Installation hooks point to their new domain location
- ✅ No more references to deleted duplicate hooks

## Note on settings.json
The `settings.json` file is gitignored (local configuration), so these changes won't be committed but are necessary for proper local operation.