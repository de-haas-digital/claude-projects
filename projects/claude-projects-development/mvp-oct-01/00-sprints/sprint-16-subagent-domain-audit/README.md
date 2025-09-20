# Sprint 10: Subagent Domain Audit

## Sprint Goals

Audit and update all existing subagents to be aware of the new domain distribution model where components are distributed from master `.claude/` to domain-specific `.claude/` directories.

## Key Changes Required

1. **Path Awareness**: Subagents must understand they operate within domain-specific `.claude/` directories
2. **Distribution Model**: Update references from `claude-projects/.claude/` to local `.claude/`
3. **Domain Context**: Ensure subagents know which domain they belong to
4. **MANIFEST Alignment**: Verify subagents are correctly listed in distribution manifests

## Deliverables

### Phase 1: Analysis
- [ ] Inventory all existing subagents
- [ ] Identify path references that need updating
- [ ] Map subagent-to-domain assignments
- [ ] Document distribution requirements

### Phase 2: Updates
- [ ] Update path references in subagent configurations
- [ ] Add domain awareness metadata
- [ ] Update subagent documentation
- [ ] Align with MANIFEST distribution rules

### Phase 3: Validation
- [ ] Validate each subagent with validation-specialist
- [ ] Test subagent functionality in distributed contexts
- [ ] Verify proper domain isolation

## Subagents to Audit

### Claude Projects Domain (Builder)
- claude-projects-subagent-builder
- claude-projects-validation-specialist
- claude-projects-test-runner
- claude-projects-documentation-generator
- claude-projects-hook-manager

### Deep Research Domain
- deep-research-question-refiner
- deep-research-sprint-planner
- deep-research-planner
- deep-research-executor
- deep-research-fact-checker
- deep-research-parallel-validator
- deep-research-citation-manager
- deep-research-synthesizer
- deep-research-knowledge-builder

## Success Criteria

1. All subagents correctly reference local `.claude/` paths
2. Domain-specific subagents are properly isolated
3. Universal subagents are identified and marked
4. Distribution manifests accurately reflect subagent assignments
5. All subagents pass validation-specialist checks

## Notes

This sprint addresses the architectural shift from centralized to distributed domain components, ensuring subagents operate correctly in their distributed contexts.