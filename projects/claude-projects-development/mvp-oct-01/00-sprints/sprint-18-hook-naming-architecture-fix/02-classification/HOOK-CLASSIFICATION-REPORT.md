# Framework Hook Classification Report

## 🔍 Analysis Method

Analyzed all 13 framework hooks by examining:
- Hook purpose and functionality
- Classification metadata in comments
- Domain-specific vs universal operations
- Sprint workflow vs general framework operations

## 📊 Classification Results

### UNIVERSAL HOOKS (Deploy to ALL domains)
These are core framework operations needed everywhere:

| Hook | Purpose | Justification |
|------|---------|---------------|
| `post-framework-trigger-validation.sh` | Universal validation trigger | Core quality assurance - ALL domains need validation |
| `pre-framework-validate-structure.sh` | Project structure validation | ALL domains must follow framework structure |
| `pre-framework-check-boundary.sh` | Domain boundary detection | Universal domain switching intelligence |
| `stop-framework-check-quality.sh` | Quality check operations | Universal quality standards |

**New Names**: `universal-trigger-validation.sh`, `universal-validate-structure.sh`, etc.

### DEVELOPMENT-DOMAIN SPECIFIC (claude-projects-development only)
These are framework development workflow operations:

| Hook | Purpose | Justification |
|------|---------|---------------|
| `post-framework-sprint-closedown.sh` | Sprint ceremony closedown | Development workflow specific |
| `pre-framework-enforce-sprint-structure.sh` | Sprint structure enforcement | Development sprints only |
| `post-framework-design-approval-gate.sh` | Design phase approval gates | Development methodology |
| `pre-framework-validate-sprint-naming.sh` | Sprint naming validation | Development sprints only |
| `pre-framework-approval-enforcement.sh` | Approval gate enforcement | Development workflow |
| `post-framework-sync-docs.sh` | Documentation synchronization | Framework development specific |
| `post-framework-trigger-docs.sh` | Documentation triggers | Framework development specific |
| `pre-framework-enforce-initialization.sh` | Initialization enforcement | Development workflow |
| `prompt-framework-trigger-switch.sh` | Framework switching prompts | Development coordination |

**New Names**: `claude-projects-development-sprint-closedown.sh`, etc.

## 🚨 Current Distribution Analysis

### What Each Domain Should Have:

| Domain | Universal Hooks | Development Hooks | Current Status |
|--------|----------------|------------------|----------------|
| **claude-projects-development** | 4 hooks | 9 hooks | ✅ Has all 13 |
| **deep-research** | 4 hooks | 0 hooks | ❌ Has all 13 (9 incorrect) |
| **lean-canvas** | 4 hooks | 0 hooks | ❌ Has 1 (missing 3 universal) |

### Critical Issues:

1. **lean-canvas**: Missing 3 critical universal hooks
   - `post-framework-trigger-validation.sh` ← **CAUSING THE ERROR**
   - `pre-framework-validate-structure.sh`
   - `pre-framework-check-boundary.sh`

2. **deep-research**: Has 9 development-specific hooks it shouldn't have
   - Sprint management hooks in non-development domain
   - Approval gate hooks not relevant to research work

## 🎯 Migration Strategy

### Phase 1: Immediate Fix (Critical Error)
Deploy missing universal hooks to lean-canvas:
```bash
# Copy universal hooks to lean-canvas
cp post-framework-trigger-validation.sh → lean-canvas/.claude/hooks/
cp pre-framework-validate-structure.sh → lean-canvas/.claude/hooks/
cp pre-framework-check-boundary.sh → lean-canvas/.claude/hooks/
```

### Phase 2: Clean Architecture
1. **Rename universal hooks**: `framework` → `universal`
2. **Rename development hooks**: `framework` → `claude-projects-development`
3. **Remove incorrect distributions**: Remove dev hooks from deep-research/lean-canvas
4. **Update MANIFEST.md**: Proper distribution rules

### Phase 3: Systematic Deployment
Deploy hooks according to new classification:
- Universal hooks → ALL domains
- Development hooks → claude-projects-development only

## 🔧 New Naming Convention

### Universal Hooks:
```
universal-trigger-validation.sh
universal-validate-structure.sh
universal-check-boundary.sh
universal-check-quality.sh
```

### Development-Domain Hooks:
```
claude-projects-development-sprint-closedown.sh
claude-projects-development-enforce-sprint-structure.sh
claude-projects-development-design-approval-gate.sh
claude-projects-development-validate-sprint-naming.sh
claude-projects-development-approval-enforcement.sh
claude-projects-development-sync-docs.sh
claude-projects-development-trigger-docs.sh
claude-projects-development-enforce-initialization.sh
claude-projects-development-trigger-switch.sh
```

## ✅ Success Criteria

After migration:
- ✅ lean-canvas has all 4 universal hooks (no more errors)
- ✅ deep-research has only 4 universal hooks (9 dev hooks removed)
- ✅ claude-projects-development has all 13 hooks (renamed appropriately)
- ✅ Clear semantic distinction between universal vs development operations
- ✅ Proper MANIFEST.md distribution rules

## 🚨 Immediate Action Plan

1. **Emergency Fix**: Deploy missing universal hooks to lean-canvas
2. **Test**: Verify no more hook call errors
3. **Full Migration**: Execute complete renaming and redistribution
4. **Validation**: Test across all domains

**PRIORITY**: Fix the immediate error first, then execute full architecture migration.