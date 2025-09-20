# Implementation Plan

## Phase 1: Agent Updates (Priority: CRITICAL)

### Task 1.1: Simplify Question Refiner
**File**: `.claude/agents/deep-research-question-refiner.md`
**Changes**:
- Remove sprint planning sections
- Remove program architecture logic
- Focus on question decomposition only
- Reduce from 200+ to ~150 lines
**Validation**: Ensure output is only refined questions

### Task 1.2: Enhance Sprint Planner
**File**: `.claude/agents/deep-research-sprint-planner.md`
**Changes**:
- Add `05-reports/` directory creation
- Add `99-research/` directory creation
- Implement parent index updating
- Handle multi-sprint program design
**Validation**: Test sprint creation with new structure

## Phase 2: Structure Updates (Priority: HIGH)

### Task 2.1: Update Knowledge Builder
**File**: `.claude/agents/deep-research-knowledge-builder.md`
**Changes**:
- Detect sprint vs project context
- Write to sprint `99-research/` when in sprint
- Update parent `99-research/index.md`
**Validation**: Verify knowledge placement

### Task 2.2: Update Synthesizer
**File**: `.claude/agents/deep-research-synthesizer.md`
**Changes**:
- Write reports to `05-reports/` directory
- Support multiple report formats
- Reference sprint-specific research
**Validation**: Check report generation

### Task 2.3: Update Output Style
**File**: `.claude/output-styles/deep-research.md`
**Changes**:
- Reflect new agent responsibilities
- Update workflow descriptions
- Add structure guidance
**Validation**: Test complete workflow

## Phase 3: Supporting Updates (Priority: MEDIUM)

### Task 3.1: Update Other Agents
**Files**: All other `deep-research-*.md` agents
**Changes**:
- Ensure compatibility with new structure
- Update any sprint references
- Align with simplified roles

### Task 3.2: Create Migration Guide
**File**: `99-artifacts/migration-guide.md`
**Content**:
- Step-by-step migration instructions
- Script for adding new directories
- Examples of migrated projects

### Task 3.3: Create Examples
**Location**: `99-artifacts/examples/`
**Content**:
- Direct pattern example
- Progressive pattern example
- Migrated project example

## Phase 4: Validation (Priority: HIGH)

### Task 4.1: Test Direct Pattern
- Simple question → refined questions → research → report
- Verify no sprint planning occurs
- Check report placement

### Task 4.2: Test Progressive Pattern
- Domain → sprint program → multiple sprints
- Verify knowledge accumulation
- Check parent index updates

### Task 4.3: Test Migration
- Apply to existing project
- Verify backward compatibility
- Document any issues

## Phase 5: Documentation (Priority: MEDIUM)

### Task 5.1: Update Framework Docs
- Update deep-research workflow documentation
- Add new structure diagrams
- Clarify pattern differences

### Task 5.2: Create User Guide
- How to choose research pattern
- Understanding new structure
- Best practices

## Execution Strategy

### Parallel Execution Groups

**Group 1: Core Agent Updates**
- Task 1.1: Simplify question-refiner
- Task 1.2: Enhance sprint-planner

**Group 2: Structure Updates**
- Task 2.1: Update knowledge-builder
- Task 2.2: Update synthesizer
- Task 2.3: Update output-style

**Group 3: Supporting Updates**
- Task 3.1: Update other agents
- Task 3.2: Create migration guide
- Task 3.3: Create examples

**Sequential: Validation & Docs**
- Phase 4: All validation tasks
- Phase 5: Documentation updates

## Success Criteria

### Functional Requirements
- [ ] Question refiner focuses only on refinement
- [ ] Sprint planner handles all sprint logic
- [ ] New directories created automatically
- [ ] Parent index updates properly
- [ ] Reports go to correct locations

### Quality Requirements
- [ ] No breaking changes
- [ ] Smooth migration path
- [ ] Clear documentation
- [ ] Validated workflows
- [ ] Improved user experience

## Risk Mitigation

### Risk 1: Breaking Existing Projects
**Mitigation**:
- Maintain backward compatibility
- Optional migration approach
- Extensive testing

### Risk 2: User Confusion
**Mitigation**:
- Clear migration guide
- Comprehensive examples
- Updated documentation

### Risk 3: Agent Interaction Issues
**Mitigation**:
- Careful testing of workflows
- Validation at each phase
- Rollback plan if needed

## Timeline

- **Day 1**: Phase 1 (Core agents)
- **Day 2**: Phase 2 (Structure updates)
- **Day 3**: Phase 3 (Supporting updates)
- **Day 4**: Phase 4 (Validation)
- **Day 5**: Phase 5 (Documentation)