# Emergency Audit Results: Framework Hook Distribution Crisis

## 🚨 Critical Finding

**ROOT CAUSE IDENTIFIED**: Inconsistent framework hook distribution across domains

### Hook Distribution Pattern:

| Domain | Framework Hooks Count | Status |
|--------|----------------------|---------|
| **claude-projects-development** | 13 hooks | ✅ Complete |
| **deep-research** | 13 hooks | ✅ Complete |
| **lean-canvas** | 1 hook | ❌ INCOMPLETE |

### The Broken Call Chain:
```
lean-canvas operation → calls post-framework-trigger-validation.sh → ERROR: Not found
deep-research operation → calls post-framework-trigger-validation.sh → ✅ Works
```

## 📊 Complete Framework Hook Inventory

### claude-projects-development (13 hooks):
```
✅ pre-framework-check-boundary.sh
✅ pre-framework-approval-enforcement.sh
✅ pre-framework-enforce-sprint-structure.sh
✅ pre-framework-enforce-initialization.sh
✅ post-framework-trigger-docs.sh
✅ pre-framework-validate-structure.sh
✅ stop-framework-check-quality.sh
✅ post-framework-design-approval-gate.sh
✅ post-framework-sync-docs.sh
✅ post-framework-trigger-validation.sh ← THE MISSING ONE
✅ pre-framework-validate-sprint-naming.sh
✅ prompt-framework-trigger-switch.sh
✅ post-framework-sprint-closedown.sh
```

### deep-research (13 hooks - IDENTICAL):
```
✅ All 13 framework hooks present (same as development)
```

### lean-canvas (1 hook - SEVERELY INCOMPLETE):
```
❌ Missing 12 framework hooks including:
❌ post-framework-trigger-validation.sh ← CAUSING THE ERROR
❌ pre-framework-* hooks
❌ post-framework-* hooks
✅ stop-framework-check-quality.sh (only one present)
```

## 🔍 Analysis

### Pattern Recognition:
1. **Development Domain**: SOURCE of all framework hooks
2. **Deep-research**: FULL COPY of framework hooks
3. **Lean-canvas**: PARTIAL/BROKEN distribution

### Distribution Mechanism:
Looking at this pattern, the framework hooks are being distributed via:
- MANIFEST.md rules, OR
- DEPENDENCIES.json copying, OR
- Manual installation

But lean-canvas distribution is **BROKEN**.

## ⚠️ Immediate Risks

1. **lean-canvas workflows BROKEN**: Missing critical validation hooks
2. **Domain inconsistency**: Some domains have full framework suite, others don't
3. **Silent failures**: Operations may partially work but miss validation
4. **Architecture violation**: Framework hooks mixed with domain-specific hooks

## 🎯 Critical Questions for Classification

For each of the 13 framework hooks, we need to determine:

### A. **Universal Hooks** (should be in ALL domains):
- Are these core validation/structure checks needed everywhere?
- Examples: validation, structure checks, cleanup

### B. **Development-Domain Hooks** (should ONLY be in claude-projects-development):
- Are these specific to framework development workflow?
- Examples: sprint management, docs generation, approval gates

### C. **Incorrectly Named Hooks** (should be renamed):
- Are these actually domain-specific but misnamed?

## 🚨 Immediate Action Required

**STOP**: All domains except claude-projects-development have inconsistent hook distributions.

**DECISION NEEDED**: Are these 13 hooks:
1. Universal framework operations → Deploy to ALL domains
2. Development-specific operations → Remove from deep-research/lean-canvas
3. Mix of both → Classify and rename appropriately

**NEXT STEP**: Examine each hook's actual purpose to determine proper classification.