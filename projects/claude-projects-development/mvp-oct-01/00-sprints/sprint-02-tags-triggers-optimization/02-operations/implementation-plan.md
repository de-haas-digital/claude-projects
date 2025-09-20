# Phase 2: Operations Implementation Plan

## Overview

With the architecture phase complete and the validator successfully enhanced and self-validated, we move to operational implementation across the framework.

## Implementation Strategy

### Approach: Validator-Centric Rollout

Since we've embedded the standards directly in the validator (the elegant solution), implementation focuses on:
1. Using the validator to assess current components
2. Fixing violations based on validator feedback
3. Progressive enforcement through validation gates

## Week 1: Critical Components

### Day 1-2: Framework-wide Baseline Assessment

<task>
Run validation-specialist on all existing components to establish compliance baseline
</task>

<instructions>
  <required>
    - Validate all output-styles in `.claude/output-styles/`
    - Validate all subagents in `.claude/agents/`
    - Generate compliance report for each domain
    - Document critical violations requiring immediate fix
  </required>
</instructions>

**Components to Assess:**
- Output-styles: ~5 files
- Subagents: ~25 files
- Hooks: ~20 files
- Commands: ~15 files

### Day 3-4: Critical Output-Style Migration

<task>
Fix claude-projects-builder output-style to follow validator standards
</task>

<rules>
  **MUST** add required XML tags per validator standards
  **MUST** fix all behavioral triggers to UPPERCASE
  **MUST** pass validator's Syntax Gate
</rules>

**Priority Fixes:**
1. `claude-projects-builder.md` - Framework's meta-builder
2. `deep-research.md` - Active research workflow

### Day 5-7: Deep-Research Agent Suite

<task>
Update all 7 deep-research agents to comply with validator standards
</task>

**Agents to Fix:**
- deep-research-question-refiner
- deep-research-sprint-planner
- deep-research-planner
- deep-research-executor
- deep-research-parallel-validator
- deep-research-knowledge-builder
- deep-research-synthesizer

## Week 2: Core Components

### Day 8-9: Framework Enforcement Hooks

<task>
Update critical hooks with metadata and critical sections
</task>

<critical>
Hooks MUST include comment-based XML tags since they are shell scripts
</critical>

**Priority Hooks:**
- pre-framework-enforce-initialization.sh
- pre-framework-enforce-sprint-structure.sh
- pre-framework-validate-sprint-naming.sh
- post-framework-design-approval-gate.sh

### Day 10-11: Remaining Subagents

<task>
Fix remaining high-traffic subagents based on validator assessment
</task>

**Focus Areas:**
- Builder agents (subagent-builder, hook-manager, etc.)
- Validation agents (already done!)
- Documentation agents

### Day 12-14: Testing and Validation

<task>
Run comprehensive validation across all migrated components
</task>

<instructions>
  <required>
    - Use validation-specialist on every modified component
    - Document pass/fail rates
    - Fix any remaining Syntax Gate failures
    - Prepare migration metrics report
  </required>
</instructions>

## Week 3: Documentation and Activation

### Day 15-16: Documentation Updates

<task>
Update framework documentation to reference validator as standards authority
</task>

**Updates Required:**
- CLAUDE.md - Add reference to validator for standards
- docs/ARCHITECTURE.md - Point to validator for tag/trigger standards
- docs/SUBAGENTS.md - Reference validator's exemplary structure
- Create docs/STANDARDS.md pointing to validator

### Day 17-18: Progressive Enforcement

<task>
Implement phased enforcement through validator usage
</task>

**Enforcement Phases:**
1. **Soft Mode** (Current): Report violations, don't block
2. **Warning Mode** (Week 2): Warn on violations with remediation
3. **Strict Mode** (Week 3): Block non-compliant components

### Day 19-21: Final Rollout

<task>
Complete framework-wide compliance and activate strict validation
</task>

<good-example description="Proper enforcement activation">
1. Run final validation sweep
2. Achieve 95%+ compliance rate
3. Document exceptions (if any)
4. Activate strict mode in validator
5. Announce standards activation
</good-example>

## Success Metrics

### Week 1 Targets
- [ ] Baseline assessment complete
- [ ] Critical output-styles migrated (2)
- [ ] Deep-research agents compliant (7)
- [ ] 30% overall compliance

### Week 2 Targets
- [ ] Framework hooks updated (4+)
- [ ] Core subagents migrated (10+)
- [ ] Validation suite passing
- [ ] 70% overall compliance

### Week 3 Targets
- [ ] Documentation updated
- [ ] Progressive enforcement active
- [ ] 95%+ compliance achieved
- [ ] Strict mode enabled

## Validation Checkpoints

<critical>
Every component modification MUST be validated before moving to next component
</critical>

```bash
# Validation workflow for each component
1. Run: validation-specialist on component
2. Fix: Issues identified in Syntax Gate
3. Re-validate: Confirm all gates pass
4. Document: Record in migration log
5. Commit: With validation report
```

## Risk Mitigation

### Potential Issues
1. **Large-scale changes**: Many files need updates
   - Mitigation: Prioritize by traffic/importance

2. **Breaking changes**: Components may behave differently
   - Mitigation: Test after each change

3. **Time constraints**: 3-week timeline aggressive
   - Mitigation: Focus on critical components first

### Rollback Strategy
- Git commits after each component
- Validation reports document state
- Can revert individual components
- Validator itself is already compliant (safe)

## Resource Requirements

### Tools
- **validation-specialist**: Primary validation tool (READY)
- **subagent-builder**: For complex agent updates
- **Git**: Version control for rollback

### Team
- 1-2 developers for component migration
- Validation runs can be automated
- Documentation updates parallel track

## Next Steps

1. **Immediate**: Run baseline assessment
2. **Day 1**: Start critical output-style migration
3. **Continuous**: Validate → Fix → Re-validate cycle
4. **Week 3**: Activate strict enforcement

## Notes

<system-reminder>
The validator is now both the standard definition AND enforcement mechanism. All implementation work should reference the validator as the authoritative source for XML tag and behavioral trigger requirements.
</system-reminder>

With the validator serving as the living standard, implementation becomes straightforward: make components pass validation. The elegant solution of embedding standards in the validator simplifies the entire rollout.