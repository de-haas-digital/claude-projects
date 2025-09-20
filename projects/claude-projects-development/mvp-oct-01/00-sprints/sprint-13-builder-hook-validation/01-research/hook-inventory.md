# Hook Inventory: Claude Projects Builder Output-Style

## Referenced in Output-Style

### Explicitly Mentioned Hooks

1. **Ceremony State Enforcement**
   - Reference: Line 66, 80, 85
   - Purpose: Enforces `.ceremony-state.json` creation
   - Status: ⚠️ IMPLICIT - No specific hook, but warning "HOOKS WILL BLOCK"

2. **Design Approval Gate**
   - Reference: Line 81, 339
   - Purpose: Stops after Phase 2 for user approval
   - Status: ✅ EXISTS - `post-framework-design-approval-gate.sh`

3. **Validation Enforcement**
   - Reference: Lines 82, 152, 172-179, 422-434
   - Purpose: Runs validation-specialist after component modifications
   - Status: ✅ EXISTS - `post-framework-trigger-validation.sh`

4. **Sprint Close**
   - Reference: Line 83
   - Purpose: Auto-executes after validation completes
   - Status: ✅ EXISTS - `post-framework-sprint-closedown.sh`

### Implicit Hook Requirements

5. **Sprint Structure Enforcement**
   - Reference: Lines 62-71
   - Purpose: Create complete sprint structure
   - Status: ✅ EXISTS - `pre-framework-enforce-sprint-structure.sh`

6. **Hook Manager Integration**
   - Reference: Lines 148-152
   - Purpose: Manage hook lifecycle
   - Status: ⚠️ Referenced but hooks for hook-manager not specified

## Registered in settings.json

### Builder-Specific Hooks (MISSING)

1. **pre-builder-validate-subagent.sh**
   - Purpose: Validates correct subagent usage patterns
   - Status: ❌ DOES NOT EXIST

2. **pre-builder-enforce-sprint.sh**
   - Purpose: Enforces sprint creation for architectural work
   - Status: ❌ DOES NOT EXIST

3. **pre-builder-guard-modification.sh**
   - Purpose: Guards self-modification of builder
   - Status: ❌ DOES NOT EXIST

4. **post-builder-monitor-parallel.sh**
   - Purpose: Monitor parallel task execution
   - Status: ❌ DOES NOT EXIST

### Framework Hooks (EXISTING)

All framework hooks referenced in settings.json exist:
- ✅ pre-framework-enforce-sprint-structure.sh
- ✅ pre-framework-enforce-initialization.sh
- ✅ pre-framework-approval-enforcement.sh
- ✅ pre-framework-validate-structure.sh
- ✅ pre-framework-validate-sprint-naming.sh
- ✅ post-framework-design-approval-gate.sh
- ✅ post-framework-sprint-closedown.sh
- ✅ post-framework-trigger-validation.sh
- ✅ post-framework-sync-docs.sh
- ✅ post-framework-trigger-docs.sh
- ✅ prompt-framework-trigger-switch.sh
- ✅ stop-framework-check-quality.sh

## Critical Findings

### Missing Components
1. **4 Builder-specific hooks** referenced in settings.json but not implemented
2. **Ceremony state enforcement** mentioned but no explicit hook

### Configuration Issues
1. settings.json references non-existent hooks
2. Builder-specific validation not actually enforced

### Integration Gaps
1. No explicit hook for ceremony state creation
2. Parallel execution monitoring not implemented