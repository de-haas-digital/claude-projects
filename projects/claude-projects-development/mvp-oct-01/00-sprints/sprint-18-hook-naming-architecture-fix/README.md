# Sprint 18: Hook Naming & Distribution Architecture Fix

**Sprint ID**: sprint-18-hook-naming-architecture-fix
**Started**: 2025-09-16
**Priority**: CRITICAL
**Discovered**: During Sprint 17 message bus migration
**Risk Level**: HIGH (affects core framework operation)

## 🚨 Critical Problem Statement

The message bus migration exposed a fundamental architectural flaw in hook naming and distribution:

### Current Broken Pattern
```bash
# Hook called across ALL domains:
post-framework-trigger-validation.sh

# But hook exists as domain-specific:
lean-canvas: post-canvas-trigger-validation.sh
deep-research: post-research-*
```

### Root Cause: Semantic Ambiguity
**"Framework" naming is ambiguous**:
- Does it mean "universal framework operations" (deploy everywhere)?
- Or "claude-projects-development domain work" (private to dev domain)?

This ambiguity causes:
- ❌ Hook call failures across domains
- ❌ Incorrect MANIFEST.md distribution rules
- ❌ Domain isolation violations
- ❌ Workflow disruption

## 🎯 Sprint Goals

### 1. **Emergency Audit**
- Identify ALL hooks with "framework" naming
- Determine actual purpose and scope of each hook
- Assess immediate risk and impact

### 2. **Classification & Architecture**
- Classify each hook as:
  - **Universal**: Should exist in ALL domains
  - **Development-Domain**: Only in claude-projects-development
  - **Domain-Specific**: Only in specific domains
- Design new naming convention

### 3. **Migration & Distribution**
- Rename hooks following new semantic convention
- Update MANIFEST.md distribution rules
- Update settings.json references
- Create migration scripts

### 4. **Validation & Testing**
- Test hook calls across all domains
- Validate no broken references
- Ensure proper domain isolation

## 📊 Current Hook Audit (Preliminary)

### Hooks with "Framework" Naming Found:
```
❓ post-framework-trigger-validation.sh - Being called but missing
❓ pre-framework-* - Distribution unclear
❓ stop-framework-* - Scope unknown
```

### Domain-Specific Hooks (Correct Pattern):
```
✅ post-canvas-trigger-validation.sh (lean-canvas only)
✅ post-research-* (deep-research only)
```

## 🏗️ Proposed New Architecture

### New Naming Convention:
```bash
# Universal (deployed to ALL domains):
universal-trigger-validation.sh
universal-structure-check.sh
universal-cleanup-routine.sh

# Development domain specific:
claude-projects-development-sprint-validation.sh
claude-projects-development-framework-build.sh

# Domain specific (existing pattern - correct):
lean-canvas-structure-validation.sh
deep-research-quality-check.sh
```

### Distribution Rules:
```yaml
# .claude/hooks/MANIFEST.md
universal-*:
  distribution: public
  domains: ["*"]  # ALL domains

claude-projects-development-*:
  distribution: private
  domains: ["claude-projects-development"]

{domain}-*:
  distribution: domain-specific
  domains: ["{domain}"]
```

## 🔥 Implementation Phases

### Phase 1: EMERGENCY AUDIT (Hour 1)
- [ ] Scan all domains for "framework" hooks
- [ ] Identify source and purpose of each hook
- [ ] Document current distribution state
- [ ] Assess immediate risks

### Phase 2: CLASSIFICATION (Hour 2)
- [ ] Classify each hook's actual scope
- [ ] Design new naming convention
- [ ] Create mapping: old → new names
- [ ] Update MANIFEST.md rules

### Phase 3: MIGRATION (Hour 3-4)
- [ ] Rename hooks systematically
- [ ] Update settings.json references
- [ ] Update MANIFEST.md distribution
- [ ] Create migration scripts

### Phase 4: VALIDATION (Hour 5)
- [ ] Test hook calls across domains
- [ ] Validate distribution rules
- [ ] Check for broken references
- [ ] End-to-end workflow testing

## 🎯 Success Criteria

| Metric | Target | Validation |
|--------|--------|------------|
| Hook Call Failures | 0 | Cross-domain testing |
| Naming Ambiguity | 0 | Clear semantic rules |
| Distribution Accuracy | 100% | MANIFEST.md compliance |
| Domain Isolation | Maintained | No cross-domain pollution |
| Workflow Integrity | Preserved | End-to-end testing |

## ⚠️ Risk Assessment

**HIGH RISK**: Core framework operation affected
- Hook failures can break validation workflows
- Domain isolation principles violated
- Migration itself could break existing workflows

**Mitigation**:
- Systematic audit before changes
- Atomic migration with rollback capability
- Comprehensive testing at each phase

## 📋 Immediate Actions Required

1. **STOP WORK** on other sprints until this is resolved
2. **AUDIT** all framework hooks immediately
3. **CLASSIFY** and rename systematically
4. **TEST** thoroughly before deployment
5. **DOCUMENT** new naming standards

## Dependencies

- Access to all domain .claude/ directories
- MANIFEST.md modification capability
- settings.json update access
- Cross-domain testing capability

---

**This is CRITICAL infrastructure work exposed by Sprint 17.**
**Must be resolved before continuing with other framework development.**