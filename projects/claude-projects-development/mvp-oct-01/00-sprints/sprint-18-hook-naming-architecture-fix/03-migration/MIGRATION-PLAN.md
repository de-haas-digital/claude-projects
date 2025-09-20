# Hook Architecture Migration Plan

## 🎯 Migration Strategy: Two-Phase Approach

### Phase 1: EMERGENCY FIX (Immediate)
**Goal**: Stop the hook call errors immediately
**Duration**: 15 minutes
**Risk**: LOW (copying existing working hooks)

### Phase 2: ARCHITECTURAL MIGRATION (Systematic)
**Goal**: Implement proper naming and distribution architecture
**Duration**: 2 hours
**Risk**: MEDIUM (requires testing across domains)

---

## 🚨 Phase 1: Emergency Fix

### Problem:
```bash
lean-canvas operation → calls post-framework-trigger-validation.sh → ERROR: Not found
```

### Solution:
Copy the 4 universal hooks to lean-canvas immediately.

### Actions:
```bash
cd /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/hooks

# Copy the 4 universal hooks to lean-canvas
cp post-framework-trigger-validation.sh /Users/stephan/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/
cp pre-framework-validate-structure.sh /Users/stephan/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/
cp pre-framework-check-boundary.sh /Users/stephan/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/
# stop-framework-check-quality.sh already exists in lean-canvas
```

### Validation:
```bash
# Test that the error is resolved
cd /Users/stephan/GitHub/claude-projects/projects/lean-canvas
# Run any operation that previously caused the hook error
```

### Result:
- ✅ lean-canvas has all 4 universal hooks
- ✅ No more hook call errors
- ✅ lean-canvas workflows function properly

---

## 🏗️ Phase 2: Architectural Migration

### Step 1: Rename Universal Hooks
**In ALL domains** (claude-projects-development, deep-research, lean-canvas):

| Old Name | New Name | Action |
|----------|----------|---------|
| `post-framework-trigger-validation.sh` | `universal-trigger-validation.sh` | Rename + create symlink |
| `pre-framework-validate-structure.sh` | `universal-validate-structure.sh` | Rename + create symlink |
| `pre-framework-check-boundary.sh` | `universal-check-boundary.sh` | Rename + create symlink |
| `stop-framework-check-quality.sh` | `universal-check-quality.sh` | Rename + create symlink |

### Step 2: Rename Development Hooks
**In claude-projects-development domain only**:

| Old Name | New Name |
|----------|----------|
| `post-framework-sprint-closedown.sh` | `claude-projects-development-sprint-closedown.sh` |
| `pre-framework-enforce-sprint-structure.sh` | `claude-projects-development-enforce-sprint-structure.sh` |
| `post-framework-design-approval-gate.sh` | `claude-projects-development-design-approval-gate.sh` |
| `pre-framework-validate-sprint-naming.sh` | `claude-projects-development-validate-sprint-naming.sh` |
| `pre-framework-approval-enforcement.sh` | `claude-projects-development-approval-enforcement.sh` |
| `post-framework-sync-docs.sh` | `claude-projects-development-sync-docs.sh` |
| `post-framework-trigger-docs.sh` | `claude-projects-development-trigger-docs.sh` |
| `pre-framework-enforce-initialization.sh` | `claude-projects-development-enforce-initialization.sh` |
| `prompt-framework-trigger-switch.sh` | `claude-projects-development-trigger-switch.sh` |

### Step 3: Clean Incorrect Distributions
**Remove development hooks from deep-research and lean-canvas**:

```bash
cd /Users/stephan/GitHub/claude-projects/projects/deep-research/.claude/hooks
rm post-framework-sprint-closedown.sh
rm pre-framework-enforce-sprint-structure.sh
rm post-framework-design-approval-gate.sh
rm pre-framework-validate-sprint-naming.sh
rm pre-framework-approval-enforcement.sh
rm post-framework-sync-docs.sh
rm post-framework-trigger-docs.sh
rm pre-framework-enforce-initialization.sh
rm prompt-framework-trigger-switch.sh

# Keep only universal hooks (with new names)
```

### Step 4: Update MANIFEST.md Distribution Rules

**Create new MANIFEST.md section**:
```yaml
# Universal Framework Hooks (deploy to ALL domains)
universal-*:
  distribution: public
  domains: ["*"]
  purpose: "Core framework operations needed by all domains"

# Development Domain Hooks (deploy to development only)
claude-projects-development-*:
  distribution: private
  domains: ["claude-projects-development"]
  purpose: "Framework development workflow operations"
```

### Step 5: Update Settings.json References
Find and update any settings.json files that reference the old hook names:

```bash
# Search for old hook references
grep -r "post-framework-trigger-validation" */settings.json
grep -r "pre-framework-" */settings.json

# Update to new names
```

## 🔧 Migration Scripts

### Universal Hook Migration Script:
```bash
#!/bin/bash
# migrate-universal-hooks.sh

DOMAINS=("claude-projects-development" "deep-research" "lean-canvas")
UNIVERSAL_HOOKS=(
    "post-framework-trigger-validation.sh:universal-trigger-validation.sh"
    "pre-framework-validate-structure.sh:universal-validate-structure.sh"
    "pre-framework-check-boundary.sh:universal-check-boundary.sh"
    "stop-framework-check-quality.sh:universal-check-quality.sh"
)

for domain in "${DOMAINS[@]}"; do
    HOOKS_DIR="projects/$domain/.claude/hooks"
    if [ -d "$HOOKS_DIR" ]; then
        cd "$HOOKS_DIR"
        for hook_pair in "${UNIVERSAL_HOOKS[@]}"; do
            old_name="${hook_pair%:*}"
            new_name="${hook_pair#*:}"
            if [ -f "$old_name" ]; then
                mv "$old_name" "$new_name"
                ln -sf "$new_name" "$old_name"  # Compatibility symlink
                echo "✅ $domain: $old_name → $new_name"
            fi
        done
    fi
done
```

### Development Hook Migration Script:
```bash
#!/bin/bash
# migrate-development-hooks.sh

DEV_HOOKS_DIR="projects/claude-projects-development/.claude/hooks"
DEVELOPMENT_HOOKS=(
    "post-framework-sprint-closedown.sh:claude-projects-development-sprint-closedown.sh"
    "pre-framework-enforce-sprint-structure.sh:claude-projects-development-enforce-sprint-structure.sh"
    # ... (all 9 development hooks)
)

cd "$DEV_HOOKS_DIR"
for hook_pair in "${DEVELOPMENT_HOOKS[@]}"; do
    old_name="${hook_pair%:*}"
    new_name="${hook_pair#*:}"
    if [ -f "$old_name" ]; then
        mv "$old_name" "$new_name"
        ln -sf "$new_name" "$old_name"  # Temporary compatibility
        echo "✅ Development: $old_name → $new_name"
    fi
done
```

## ✅ Validation Plan

### Test 1: Hook Call Resolution
```bash
# Test that previous error is resolved
cd /Users/stephan/GitHub/claude-projects/projects/lean-canvas
# Trigger operation that previously caused hook error
# Verify: No "post-framework-trigger-validation.sh: No such file" error
```

### Test 2: Domain Isolation
```bash
# Verify clean separation
# claude-projects-development: 4 universal + 9 development hooks
# deep-research: 4 universal hooks only
# lean-canvas: 4 universal hooks only
```

### Test 3: Functionality Preservation
```bash
# Test that renamed hooks still function correctly
# Universal hooks work in all domains
# Development hooks work in development domain
```

## 🎯 Success Criteria

| Metric | Target | Validation |
|--------|--------|------------|
| Hook Call Errors | 0 | Cross-domain operation testing |
| Universal Hook Distribution | 4 hooks in each domain | Directory listing |
| Development Hook Isolation | 9 hooks only in dev domain | Directory listing |
| Naming Clarity | 100% semantic naming | Manual review |
| Functionality Preservation | All hooks work as before | End-to-end testing |

## ⚠️ Rollback Plan

If migration fails:
1. **Emergency Rollback**: Restore from backups
2. **Partial Rollback**: Keep universal hooks in lean-canvas, revert naming
3. **Symlink Safety**: Compatibility symlinks allow gradual transition

---

## 📋 Execution Checklist

### Phase 1: Emergency Fix
- [ ] Copy 4 universal hooks to lean-canvas
- [ ] Test hook call error resolution
- [ ] Verify lean-canvas workflows work

### Phase 2: Full Migration
- [ ] Create migration scripts
- [ ] Execute universal hook renaming across all domains
- [ ] Execute development hook renaming in dev domain
- [ ] Remove incorrect development hooks from other domains
- [ ] Update MANIFEST.md distribution rules
- [ ] Update settings.json references
- [ ] Test all domains for functionality
- [ ] Verify no broken hook calls

**Ready to execute Phase 1 immediately, then Phase 2 systematically.**