---
name: research-plan
description: "Orchestrate comprehensive research planning with multidimensional decomposition using PSVI methodology"
category: deep-research
---

# Research Planning Command

Orchestrates comprehensive research planning workflow for deep research projects using PSVI methodology.

## Parameters

- **research_query** (required): Primary research question or topic to investigate
- **scope_boundaries** (optional): Research scope limitations and constraints  
- **success_metrics** (optional): Criteria for research success evaluation
- **methodology** (optional): Specific research methodology preferences

## Orchestration Workflow

### Phase: Plan (01-plan/)
**Workflow**: Sequential execution with validation checkpoints

### Execution Steps

1. **Strategic Planning** - research-planner agent
   - Task: Decompose research query into multidimensional search plan
   - Input: Primary research question and scope parameters
   - Output: `01-plan/question-decomposition.md`
   - Validation: Multidimensional coverage check

2. **Search Strategy Development** - research-planner agent  
   - Task: Develop comprehensive search strategy with parallel execution plan
   - Input: Question decomposition results
   - Output: `01-plan/search-strategy.md`
   - Validation: Strategy completeness and feasibility

3. **Success Criteria Definition** - research-planner agent
   - Task: Define research scope and success criteria with quality metrics
   - Input: Research query, boundaries, and success metrics
   - Output: `01-plan/research-scope.md` and `01-plan/success-criteria.md`
   - Validation: Measurable criteria establishment

## Validation Gates

- **File Existence**: Verify all planning documents created
- **Content Quality**: Ensure comprehensive question decomposition
- **Strategy Viability**: Validate search strategy is executable  
- **Success Metrics**: Confirm criteria are measurable and achievable

## Quality Standards

- Research questions properly decomposed into searchable dimensions
- Search strategy supports parallel execution across multiple sources
- Success criteria align with academic and professional research standards
- Planning documents follow professional research methodology frameworks

## Integration

**Next Phase**: Automatically triggers search execution preparation
**Hook Integration**: Validated by `plan-to-search-transition.sh` hook
**Command Completion**: Enables `parallel-search` command execution