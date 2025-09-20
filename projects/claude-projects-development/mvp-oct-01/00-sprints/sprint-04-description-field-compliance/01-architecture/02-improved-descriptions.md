# Improved Subagent Descriptions

## Design Principles Applied
1. **Action-oriented** - Start with clear action verb
2. **Trigger phrases** - Include "use proactively" where appropriate
3. **Concise** - 15-30 words maximum
4. **Context-focused** - Emphasize WHEN to use, not HOW it works

## New Descriptions

### High Priority (Proactive Use)

#### test-runner
**Old:** Executes comprehensive testing for claude-projects workflows including end-to-end, component, and performance testing...
**New:** Run tests and fix failures. Use PROACTIVELY after code changes, before commits, and for validation gates.

#### validation-specialist
**Old:** [Not found in audit - need to locate]
**New:** Validate components and architectures. Use PROACTIVELY after building or modifying any framework component.

#### documentation-generator
**Old:** [Not found in audit - need to locate]
**New:** Generate comprehensive documentation. Use PROACTIVELY when creating components, APIs, or user guides.

### Deep Research Domain

#### deep-research-sprint-planner
**Old:** Adaptive sprint planning specialist for deep research projects...
**New:** Plan and organize research sprints. Use when starting deep research or expanding question scope.

#### deep-research-question-refiner
**Old:** Adaptive question refinement specialist for deep-research tasks...
**New:** Refine research questions for clarity and depth. Use FIRST when beginning any deep-research project.

#### deep-research-planner
**Old:** Create sprint-aware multi-dimensional search strategies...
**New:** Design search strategies from refined questions. Use after question refinement to plan search batches.

#### deep-research-executor
**Old:** Execute knowledge-aware web searches from batch assignments...
**New:** Execute web searches from batch plans. Use for parallel search execution with deduplication.

#### deep-research-parallel-validator
**Old:** Execute parallel validation of claim batches...
**New:** Validate research claims in parallel. Use for fact-checking multiple claims simultaneously.

#### deep-research-fact-checker
**Old:** Validate claims through cross-reference...
**New:** Deep fact-check individual claims. Use for thorough verification of critical research findings.

#### deep-research-citation-manager
**Old:** Sprint-aware citation management with incremental building...
**New:** Manage research citations and bibliography. Use for organizing sources across research sprints.

#### deep-research-knowledge-builder
**Old:** Sprint-aware incremental knowledge graph builder...
**New:** Build knowledge graphs from research. Use to organize findings into interconnected knowledge structures.

#### deep-research-synthesizer
**Old:** Sprint-aware comprehensive synthesis specialist...
**New:** Synthesize research into insights. Use after validation to create comprehensive research reports.

### Claude Projects Domain

#### claude-projects-hook-manager
**Old:** Creates and maintains methodology enforcement hooks...
**New:** Create and manage framework hooks. Use when adding methodology enforcement or lifecycle automation.

#### subagent-builder
**Old:** [Not found in audit - need to locate]
**New:** Build domain-specific subagents. Use PROACTIVELY when creating specialized task automation.

## Validation Criteria

Each description now has:
- ✅ Action verb start
- ✅ Clear use case
- ✅ Under 30 words
- ✅ Proactive triggers where appropriate
- ✅ Focus on WHEN not HOW

## Implementation Notes

### Batch 1 (Proactive agents)
- test-runner
- validation-specialist
- documentation-generator
- deep-research-question-refiner
- subagent-builder

### Batch 2 (Deep-research workflow)
- deep-research-sprint-planner
- deep-research-planner
- deep-research-executor
- deep-research-parallel-validator
- deep-research-fact-checker

### Batch 3 (Support agents)
- deep-research-citation-manager
- deep-research-knowledge-builder
- deep-research-synthesizer
- claude-projects-hook-manager