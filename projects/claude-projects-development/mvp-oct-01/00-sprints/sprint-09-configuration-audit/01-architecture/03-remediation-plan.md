# Configuration Remediation Plan

## Phase 1: Critical Fixes (Immediate)

### Fix 1: Repair Domain settings.json Files
**Priority**: CRITICAL
**Action**: Convert domain settings.json to proper format

**Steps**:
1. Delete existing broken settings.json in both domains
2. Create new settings.json with proper hook configuration format
3. Include only domain-relevant hooks based on MANIFEST

**Implementation Strategy**:
- For `deep-research` domain: Include framework + research hooks
- For `claude-projects-development` domain: Include framework + builder hooks
- Use master settings.json as template
- Maintain proper JSON structure with arrays and objects

### Fix 2: Validate Hook Loading
**Priority**: CRITICAL
**Action**: Ensure hooks can be loaded and executed

**Steps**:
1. Test that new settings.json files parse correctly
2. Verify hook paths resolve correctly
3. Confirm hooks execute with proper timeouts

## Phase 2: Structural Corrections

### Fix 3: Update MANIFEST.md
**Priority**: MEDIUM
**Action**: Correct version numbers and hook counts

**Steps**:
1. Update sprint reference from "Sprint 56" to "Sprint 09"
2. Update hook count to reflect actual (20 hooks)
3. Add note about configuration audit in Sprint 09

### Fix 4: Clarify Domain Distribution Model
**Priority**: MEDIUM
**Action**: Document actual implementation vs intended design

**Steps**:
1. Add section to CLAUDE.md explaining current state
2. Document migration path if needed
3. Clarify hook loading mechanism

## Phase 3: Documentation Updates

### Fix 5: Version Consistency
**Priority**: LOW
**Action**: Align version references across documentation

**Steps**:
1. Update CLAUDE.md framework version
2. Update MANIFEST.md sprint references
3. Add version tracking file if needed

## Execution Order

1. **Immediate** (Do now):
   - Create proper settings.json for deep-research domain
   - Create proper settings.json for claude-projects-development domain
   - Test hook loading

2. **Next** (After critical fixes):
   - Update MANIFEST.md
   - Document distribution model clarifications

3. **Final** (Cleanup):
   - Version consistency updates
   - Final validation of all configurations

## Success Criteria

- [ ] Both domain settings.json files are valid JSON
- [ ] Hooks load and execute correctly
- [ ] No parsing errors in configuration files
- [ ] Documentation accurately reflects implementation
- [ ] All version references are consistent

## Risk Mitigation

- **Backup**: Keep copy of old settings.json before deletion
- **Test**: Validate JSON syntax before committing
- **Gradual**: Fix critical issues first, then documentation
- **Verify**: Run validation after each fix

## Estimated Timeline

- Critical Fixes: 15 minutes
- Structural Corrections: 10 minutes
- Documentation Updates: 10 minutes
- Validation: 10 minutes
- **Total**: ~45 minutes