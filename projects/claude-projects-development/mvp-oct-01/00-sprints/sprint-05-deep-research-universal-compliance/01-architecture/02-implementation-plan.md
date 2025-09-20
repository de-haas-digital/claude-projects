# Implementation Plan: Deep Research Universal Compliance

## 🎯 Objective
Transform deep-research domain from legacy structure to universal compliance

## 📋 Implementation Tasks

### Phase 1: Output-Style Correction

**Task 1.1: Update deep-research.md**
- Modify project structure creation to include 00-sprints/
- Add sprint number detection logic
- Implement .ceremony-state.json initialization
- Update all paths to reference sprint directories
- Ensure 99-research/ accumulation at project level

**Task 1.2: Add Sprint Management Logic**
```python
# Pseudo-code for sprint detection
if project_exists:
    next_sprint = get_next_sprint_number()
else:
    create_project_structure()
    next_sprint = 1

sprint_dir = f"00-sprints/sprint-{next_sprint:02d}-{topic_slug}"
```

### Phase 2: Subagent Updates

**Task 2.1: Path Updates Required**
- deep-research-question-refiner
- deep-research-planner
- deep-research-executor
- deep-research-parallel-validator
- deep-research-fact-checker
- deep-research-synthesizer
- deep-research-knowledge-builder
- deep-research-citation-manager
- deep-research-sprint-planner

**Task 2.2: Update Pattern**
All file operations must change from:
```
projects/deep-research/{PROJECT}/0X-{phase}/...
```
To:
```
projects/deep-research/{PROJECT}/00-sprints/sprint-{N}-{topic}/0X-{phase}/...
```

### Phase 3: Migration Tools

**Task 3.1: Create Migration Script**
```bash
#!/bin/bash
# migrate-deep-research-project.sh

PROJECT_PATH=$1
TOPIC=$(basename $PROJECT_PATH)

# Create sprint structure
mkdir -p "$PROJECT_PATH/00-sprints/sprint-01-$TOPIC"

# Move phase directories
for phase in 01-plan 02-search 03-validate 04-iterate; do
    if [ -d "$PROJECT_PATH/$phase" ]; then
        mv "$PROJECT_PATH/$phase" "$PROJECT_PATH/00-sprints/sprint-01-$TOPIC/"
    fi
done

# Create ceremony state
cat > "$PROJECT_PATH/00-sprints/sprint-01-$TOPIC/.ceremony-state.json" << EOF
{
  "sprint": "sprint-01-$TOPIC",
  "description": "Migrated research: $TOPIC",
  "state": "in-progress",
  "migration": "from-legacy-structure"
}
EOF
```

### Phase 4: Validation & Testing

**Task 4.1: Create Test Cases**
- Test new project creation
- Test existing project continuation
- Test sprint number increment
- Test knowledge accumulation
- Test hook compatibility

**Task 4.2: Validation Checklist**
- [ ] Framework hooks don't block
- [ ] Subagents find correct paths
- [ ] Sprint ceremonies complete
- [ ] Knowledge graph builds properly
- [ ] Parallel execution maintained

### Phase 5: Documentation

**Task 5.1: Update Documentation**
- Create migration guide
- Update deep-research workflow docs
- Add sprint-based research examples
- Document knowledge accumulation pattern

## 🚀 Execution Strategy

### Stage 1: Core Updates (2h)
1. Update deep-research.md output-style
2. Test with new project creation
3. Verify sprint structure

### Stage 2: Subagent Updates (3h)
1. Update all 9 deep-research subagents
2. Batch updates: 5 agents per batch
3. Validate each batch

### Stage 3: Migration Support (1h)
1. Create migration script
2. Test on sample project
3. Document migration process

### Stage 4: Validation (2h)
1. Run validation-specialist on all components
2. Execute end-to-end test
3. Verify hook compatibility

## ⚠️ Breaking Changes

This update introduces breaking changes:
1. Existing deep-research projects need migration
2. Direct references to phase directories will fail
3. Hardcoded paths in user scripts need updates

## 🎯 Success Metrics

- 100% framework hook compatibility
- Zero structural violations
- All subagents updated and validated
- Migration script works for all existing projects
- Documentation complete and clear