# Agent Separation Design

## Agents to Modify

### 1. deep-research-question-refiner
**Current Behavior**: Creates multi-sprint research programs (200+ lines)
**Fixed Behavior**: Refines questions for immediate research only

**Modifications Required:**
```yaml
remove:
  - Sprint planning logic
  - Progressive sequence generation
  - Multi-week timeline planning

retain:
  - Question decomposition into sub-questions
  - Multi-dimensional perspective generation
  - Search query formulation

add:
  - Clear scope limitation (single sprint)
  - Direct answer focus
  - 2-4 hour timeline expectation
```

**New Output Format:**
```markdown
# Refined Research Questions

## Core Question
[Original question]

## Refined Sub-Questions (5-10 questions)
1. [Specific, searchable question]
2. [Specific, searchable question]
...

## Search Dimensions
- Strategic: [2-3 search angles]
- Technical: [2-3 search angles]
- Economic: [2-3 search angles]
```

## New Agents to Create

### 2. deep-research-program-architect (NEW)
**Purpose**: Design multi-sprint progressive research programs
**Trigger**: When user explicitly wants progressive/systematic research

**Capabilities:**
```yaml
inputs:
  - Research domain or broad topic
  - Desired depth level (comprehensive/exhaustive)
  - Timeline constraints

outputs:
  - Multi-sprint program (3-10 sprints)
  - Sprint dependencies and sequencing
  - Knowledge accumulation strategy
  - Program state file (research-program.json)

behavior:
  - Analyzes domain complexity
  - Designs progressive deepening strategy
  - Creates sprint-by-sprint breakdown
  - Defines accumulation checkpoints
  - Writes program to 00-pm/research-program.json
```

### 3. deep-research-sprint-continuator (NEW)
**Purpose**: Execute next sprint in a progressive program
**Trigger**: When continuing multi-sprint research

**Capabilities:**
```yaml
inputs:
  - Previous sprint results
  - research-program.json
  - Accumulated knowledge references

outputs:
  - Next sprint initialization
  - Refined questions based on previous findings
  - Search strategy building on prior knowledge
  - Updated program state

behavior:
  - Reads program state
  - Identifies next sprint focus
  - Incorporates previous findings
  - Avoids redundant searches
  - Updates progress tracking
```

### 4. deep-research-knowledge-accumulator (NEW)
**Purpose**: Manage knowledge accumulation across sprints
**Trigger**: End of each progressive research sprint

**Capabilities:**
```yaml
inputs:
  - Current sprint findings
  - Existing knowledge graph
  - Validation results

outputs:
  - Updated knowledge graph
  - Consolidated insights
  - Cross-sprint patterns
  - Knowledge coverage report

behavior:
  - Merges new findings with existing knowledge
  - Identifies knowledge gaps
  - Tracks validation confidence
  - Maintains citation network
  - Updates 99-research/knowledge-graph/
```

### 5. deep-research-progress-tracker (NEW)
**Purpose**: Monitor and report progressive research status
**Trigger**: On demand during progressive research

**Capabilities:**
```yaml
inputs:
  - research-program.json
  - Sprint artifacts
  - Knowledge graph state

outputs:
  - Progress visualization
  - Completion percentage
  - Knowledge coverage metrics
  - Next steps recommendation

behavior:
  - Analyzes program completion
  - Measures knowledge depth
  - Identifies weak areas
  - Suggests iteration points
  - Generates progress reports
```

## Agent Interaction Model

### Direct Research Flow
```
User Question
    ↓
deep-research-question-refiner (FIXED)
    ↓
deep-research-planner
    ↓
deep-research-executor (parallel batches)
    ↓
deep-research-validator
    ↓
deep-research-synthesizer
    ↓
Answer (2-4 hours)
```

### Progressive Research Flow
```
Research Domain
    ↓
deep-research-program-architect (NEW)
    ↓
[Sprint 1]
    ├── deep-research-question-refiner
    ├── deep-research-executor
    ├── deep-research-validator
    └── deep-research-knowledge-accumulator (NEW)
    ↓
deep-research-sprint-continuator (NEW)
    ↓
[Sprint 2...N]
    ↓
deep-research-progress-tracker (NEW)
    ↓
Domain Mastery (days/weeks)
```

## Implementation Priority

### Phase 1: Fix Existing (Critical)
1. Modify `deep-research-question-refiner` to remove sprint planning

### Phase 2: Enable Progressive (High)
2. Create `deep-research-program-architect`
3. Create `deep-research-sprint-continuator`

### Phase 3: Enhance Management (Medium)
4. Create `deep-research-knowledge-accumulator`
5. Create `deep-research-progress-tracker`

## Testing Requirements

Each agent needs testing for:
- Correct scope boundaries
- Proper input/output format
- Integration with other agents
- State management accuracy
- Knowledge accumulation integrity