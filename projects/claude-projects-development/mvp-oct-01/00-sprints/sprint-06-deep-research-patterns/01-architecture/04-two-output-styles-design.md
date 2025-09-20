# Revised Architecture: Two Output-Styles Solution

## The Breakthrough
Instead of trying to make one output-style handle both patterns (which requires complex coordination), create **two distinct output-styles** that each handle their pattern natively.

## Proposed Output-Styles

### 1. `deep-research-direct` (New)
**Purpose**: Answer complex questions comprehensively in 2-4 hours
**Trigger**: User wants immediate, thorough answers

```yaml
workflow:
  1. Receive complex question
  2. Call question-refiner → Get 5-10 sub-questions
  3. Call planner → Create search batches
  4. Call executor → Run parallel searches
  5. Call validator → Check claims
  6. Call synthesizer → Generate answer
  7. Deliver comprehensive answer

characteristics:
  - Single sprint execution
  - No state management needed
  - Complete in one session
  - Direct coordination by output-style
```

### 2. `deep-research-progressive` (New)
**Purpose**: Build systematic domain knowledge over days/weeks
**Trigger**: User wants comprehensive domain exploration

```yaml
workflow:
  Sprint 1 (Initial):
    1. Receive domain/topic
    2. Call program-architect → Create multi-sprint program
    3. Save to 00-pm/research-program.json
    4. Execute Sprint 1 using direct research flow
    5. Call knowledge-accumulator → Build initial graph
    6. Update program state

  Sprint 2+ (Continuation):
    1. Load research-program.json
    2. Show progress and next sprint focus
    3. Call sprint-continuator → Prepare Sprint N context
    4. Execute Sprint N using adapted queries
    5. Call knowledge-accumulator → Expand graph
    6. Update program state

characteristics:
  - Multi-sprint execution
  - State management via research-program.json
  - Knowledge accumulation
  - Each sprint coordinated by output-style
```

## Why This Works Better

### Clean Separation
- No mode detection needed
- No complex branching logic
- Each style optimized for its pattern
- Clear user choice upfront

### No Subagent Coordination Issues
- Output-style orchestrates everything
- Agents remain isolated specialists
- State managed at output-style level
- No inter-agent dependencies

### User Experience
```bash
# User chooses explicitly:
/output-style deep-research-direct     # For immediate answers
/output-style deep-research-progressive # For domain exploration
```

## Implementation Changes

### Existing deep-research Output-Style
**Option A**: Deprecate and replace with two new styles
**Option B**: Keep as legacy, introduce two new styles
**Option C**: Rename to deep-research-direct, create progressive as new

### Agent Modifications

#### For deep-research-direct:
- `deep-research-question-refiner` - Fix to remove sprint planning
- `deep-research-planner` - No changes needed
- `deep-research-executor` - No changes needed
- `deep-research-validator` - No changes needed
- `deep-research-synthesizer` - No changes needed

#### For deep-research-progressive:
- `deep-research-program-architect` - NEW: Creates programs
- `deep-research-sprint-continuator` - NEW: Prepares sprint context
- `deep-research-knowledge-accumulator` - NEW: Manages knowledge graph
- `deep-research-progress-tracker` - NEW: Reports progress
- All direct agents used for within-sprint execution

## State Management Simplified

### deep-research-direct
- No state needed
- Everything ephemeral
- Sprint artifacts for reference only

### deep-research-progressive
- research-program.json managed by output-style
- Knowledge graph managed by output-style
- Agents just process, don't manage state

## Example Flows

### Direct Research
```markdown
User: /output-style deep-research-direct
User: What are three innovations for KUKA?

Output-Style:
1. → question-refiner: "Break this down"
2. ← Gets 10 sub-questions
3. → planner: "Create search strategy"
4. ← Gets 20 searches in 4 batches
5. → executor: "Run batch 1" (parallel)
6. → executor: "Run batch 2" (parallel)
7. → validator: "Check these claims"
8. → synthesizer: "Create final answer"
9. Delivers answer to user (3 hours total)
```

### Progressive Research
```markdown
User: /output-style deep-research-progressive
User: Explore KUKA sustainability innovation landscape

Output-Style (Sprint 1):
1. → program-architect: "Design research program"
2. ← Gets 7-sprint program
3. Saves research-program.json
4. → question-refiner: "Refine for Sprint 1 focus"
5. [Executes Sprint 1 like direct research]
6. → knowledge-accumulator: "Build initial graph"
7. Updates program state
8. "Sprint 1 complete. Ready for Sprint 2 when you are."

User: Continue research

Output-Style (Sprint 2):
1. Loads research-program.json
2. → sprint-continuator: "Prepare Sprint 2 context"
3. ← Gets contextualized questions avoiding redundancy
4. [Executes Sprint 2 with context]
5. → knowledge-accumulator: "Expand graph"
6. Updates program state
```

## Migration Path

### Phase 1: Create New Styles
1. Create deep-research-direct output-style
2. Create deep-research-progressive output-style
3. Keep existing deep-research as-is initially

### Phase 2: Fix Agents
1. Fix question-refiner to not create programs
2. Create new progressive-specific agents

### Phase 3: Deprecate Old
1. Mark deep-research as legacy
2. Guide users to new styles
3. Eventually remove old style

## Benefits

1. **Clarity**: User explicitly chooses their research mode
2. **Simplicity**: Each style has single responsibility
3. **Architecture**: No subagent coordination needed
4. **Maintenance**: Easier to debug and enhance
5. **Evolution**: Can optimize each style independently

## Recommendation

Implement two separate output-styles rather than trying to make one style handle both patterns. This respects the architectural constraint that subagents cannot coordinate while providing clear, optimized workflows for both research patterns.