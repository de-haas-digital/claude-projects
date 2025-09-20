# Root .claude Directory Distribution Analysis

## Current Situation

Sprint 08 distributed components to domain-specific `.claude/` directories but **left all originals in root**.

## Distribution Status

### Agents Distribution
| Component | Root | Dev Domain | Deep-Research Domain |
|-----------|------|------------|---------------------|
| claude-projects-*.md (5 files) | ✅ Present | ✅ Distributed | ❌ Not needed |
| deep-research-*.md (9 files) | ✅ Present | ❌ Not needed | ✅ Distributed |
| deep-research-executor-schema.json | ✅ Present | ❌ Not needed | ✅ Distributed |

### Root Contains (Unnecessarily):
- **14 agent files**: ALL agents from all domains
- **19 hooks**: ALL hooks from all domains
- **3 output-styles**: ALL styles from all domains
- **settings.json**: Master settings with all hooks

### Domain Directories Contain (Correctly):
- **claude-projects-development/.claude/**: Only claude-projects-* agents (5)
- **deep-research/.claude/**: deep-research-* agents (9) + general agents (2)

## The Problem

We have **DUPLICATION** instead of **DISTRIBUTION**:
- Root `.claude/` is supposed to be the "master development copy"
- Domain `.claude/` directories have their subsets
- But Claude Code reads from working directory's `.claude/`

## Design Decision Needed

### Option 1: Keep Root as Master (Current Approach)
**Root `.claude/`**: Contains everything (development convenience)
**Domain `.claude/`**: Contains domain-specific subsets
**Problem**: Duplication and maintenance overhead

### Option 2: Clean Distribution (Recommended)
**Root `.claude/`**: Only truly universal components
- Framework hooks (used everywhere)
- Universal commands
- Core settings template

**Domain `.claude/`**: Domain-specific components
- Domain agents
- Domain output-styles
- Domain hooks
- Domain settings

### Option 3: No Root .claude
**Root**: No `.claude/` directory at all
**Domain `.claude/`**: Complete self-contained configurations
**Problem**: No shared/universal components

## Recommendation

**Implement Option 2**: Clean Distribution

1. Root `.claude/` should only contain:
   - Framework hooks (pre/post/prompt/stop-framework-*.sh)
   - Universal commands (help, status, etc.)
   - README explaining distribution
   - MANIFEST files

2. Remove from root:
   - All domain-specific agents (deep-research-*, claude-projects-*)
   - All domain-specific output-styles
   - Domain-specific hooks

3. Each domain `.claude/` is self-contained with its components

## Impact Analysis

### If We Clean Root Now:
- ✅ Clear separation of concerns
- ✅ No duplication
- ✅ Each domain is self-contained
- ⚠️ Need to ensure domains have all needed components
- ⚠️ May need to copy framework hooks to each domain

### If We Keep Current State:
- ❌ Confusing duplication
- ❌ Maintenance overhead (update in multiple places)
- ❌ Unclear which is source of truth
- ✅ Everything works (but messily)