# LEAN Canvas Implementation Plan

## Parallel Execution Strategy

### Component Inventory
- **Output-Style**: 1 (lean-canvas.md) - Direct edit by claude-projects-builder
- **Subagents**: 5 (creator, validator, iterator, researcher, synthesizer) - Use subagent-builder
- **Hooks**: 4 (structure validation, trigger validation, iteration check, quality check) - Use hook-manager
- **Commands**: 6 (create, iterate, validate, pivot, research, compare) - Direct edit by claude-projects-builder

### Parallel Group Calculations

**Group 1: Subagents** (5 items)
- Use subagent-builder for all 5 agents
- Execute in parallel: All 5 Task calls in ONE message
- Calculation: (5 + 4) / 5 = 1.8 → 1 parallel group

**Group 2: Hooks** (4 items)
- Use hook-manager for all 4 hooks
- Execute in parallel: All 4 Task calls in ONE message
- Calculation: (4 + 4) / 5 = 1.6 → 1 parallel group

**Group 3: Commands** (6 items)
- Direct edit by claude-projects-builder
- Execute in parallel: All 6 command files created simultaneously
- Within execution limits

**Group 4: Output-Style** (1 item)
- Direct edit by claude-projects-builder
- Single comprehensive file creation

## Sequential Execution Stages

### Stage 1: Core Components (Dependencies)
1. **Output-Style Creation** - Must exist first as foundation
2. **Subagents Portfolio** - Parallel execution of all 5 agents
3. **Immediate Validation** - Validate all subagents in parallel after creation

### Stage 2: Automation Layer (Enhancements)
1. **Hooks Portfolio** - Parallel execution of all 4 hooks
2. **Commands Portfolio** - Parallel creation of all 6 commands
3. **Immediate Validation** - Validate hooks and output-style in parallel

### Stage 3: Documentation (Completion)
1. **Documentation Generation** - Use documentation-generator
2. **Final Integration Testing** - Use test-runner

### Stage 4: Final Validation (Quality Gates)
1. **Comprehensive Validation** - Use validation-specialist for entire architecture
2. **Sprint Closedown** - Auto-finalization

## Critical Dependencies

### Sequential Dependencies (Must Wait)
- Stage 2 waits for Stage 1 completion (subagents must exist before hooks reference them)
- Stage 3 waits for Stage 2 completion (documentation requires all components)
- Stage 4 waits for Stage 3 completion (validation requires complete system)

### Parallel Operations (Same Stage)
- **Within Stage 1**: Subagent creation (all 5 in parallel)
- **Within Stage 2**: Hook creation (all 4 in parallel), Command creation (all 6 in parallel)
- **Within Stage 4**: Final validation operations

## Validation Chain Requirements

### Mandatory Validation Points
1. **After Stage 1**: Validate all 5 subagents (parallel validation)
2. **After Stage 2**: Validate all 4 hooks + output-style (parallel validation)
3. **After Stage 4**: Final comprehensive architecture validation

### Validation Execution Pattern
```
# CORRECT - All validations in ONE message:
Task(validation-specialist, "Validate subagent 1...")
Task(validation-specialist, "Validate subagent 2...")
Task(validation-specialist, "Validate subagent 3...")
Task(validation-specialist, "Validate subagent 4...")
Task(validation-specialist, "Validate subagent 5...")
```

## Success Criteria

### Stage Completion Gates
- **Stage 1**: All subagents created and validated
- **Stage 2**: All hooks and commands created and validated
- **Stage 3**: Documentation complete and comprehensive
- **Stage 4**: Full architecture validation passed

### Quality Standards
- All components follow framework standards (file size <500 lines, kebab-case naming)
- Deep-research integration properly implemented
- Cross-domain collaboration patterns functional
- LEAN canvas methodology compliance verified