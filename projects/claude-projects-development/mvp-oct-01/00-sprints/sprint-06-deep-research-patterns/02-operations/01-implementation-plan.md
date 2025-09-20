# Implementation Plan: Deep-Research Pattern Separation

## Overview
Implement architectural separation between direct and progressive research patterns, enabling both single-sprint answers and multi-sprint domain exploration.

## Phase 1: Critical Fixes (Day 1)

### 1.1 Fix deep-research-question-refiner
**Priority**: CRITICAL
**Impact**: Prevents confusion for all deep-research users

```bash
# Location: .claude/agents/deep-research-question-refiner.md

# Remove:
- Progressive sprint sequence generation
- Multi-week timeline planning
- Sprint organization logic
- 200-line program outputs

# Retain:
- Question decomposition
- Multi-dimensional analysis
- Search query generation

# Add:
- Single-sprint focus
- 2-4 hour timeline
- Direct answer orientation
```

**Test Case:**
```
Input: "What are three innovations for KUKA?"
Expected Output: 5-10 refined sub-questions (not 7 sprints)
```

### 1.2 Update deep-research output-style
**Priority**: CRITICAL
**Impact**: Enables mode selection

```markdown
# Add mode detection and selection:

## Initialization Check
1. Check for 00-pm/research-program.json
2. If exists and in_progress → Show continuation
3. If not → Show mode selection

## Mode Selection UI
"Choose your research approach:
[1] DIRECT - Answer in 2-4 hours
[2] PROGRESSIVE - Build knowledge over days/weeks"
```

## Phase 2: Progressive Infrastructure (Day 1-2)

### 2.1 Create deep-research-program-architect
**Priority**: HIGH
**Location**: `.claude/agents/deep-research-program-architect.md`

```yaml
agent_capabilities:
  - Analyze research domain complexity
  - Design 3-10 sprint progression
  - Create sprint dependencies
  - Generate research-program.json
  - Define knowledge accumulation strategy

implementation:
  - Copy structure from existing agents
  - Add program design logic
  - Implement state file generation
  - Test with KUKA case
```

### 2.2 Implement State Management
**Priority**: HIGH
**Location**: `00-pm/research-program.json`

```bash
# Schema implementation:
- Define JSON structure
- Add validation logic
- Create read/write utilities
- Implement version control
```

### 2.3 Create deep-research-sprint-continuator
**Priority**: HIGH
**Location**: `.claude/agents/deep-research-sprint-continuator.md`

```yaml
agent_capabilities:
  - Read research-program.json
  - Load previous sprint findings
  - Initialize next sprint
  - Avoid redundant searches
  - Update program state

dependencies:
  - Requires program-architect to be complete
  - Needs state management infrastructure
```

## Phase 3: Knowledge Management (Day 2-3)

### 3.1 Create deep-research-knowledge-accumulator
**Priority**: MEDIUM
**Location**: `.claude/agents/deep-research-knowledge-accumulator.md`

```yaml
agent_capabilities:
  - Merge sprint findings
  - Update knowledge graph
  - Track validation confidence
  - Identify knowledge gaps
  - Generate accumulation reports
```

### 3.2 Implement Knowledge Graph Structure
**Priority**: MEDIUM
**Location**: `99-research/knowledge-graph/`

```bash
# Structure:
99-research/
├── knowledge-graph/
│   ├── nodes.json        # All knowledge nodes
│   ├── edges.json        # Relationships
│   ├── confidence.json   # Validation scores
│   └── sprints/          # Sprint-specific graphs
├── validations/
│   └── claims.json       # Validated claims
└── citations/
    └── bibliography.json  # All sources
```

### 3.3 Create deep-research-progress-tracker
**Priority**: LOW
**Location**: `.claude/agents/deep-research-progress-tracker.md`

```yaml
agent_capabilities:
  - Visualize progress
  - Calculate completion %
  - Measure knowledge depth
  - Generate reports
  - Suggest next steps
```

## Phase 4: Testing & Validation (Day 3)

### 4.1 Test Scenarios

**Scenario 1: Direct Research**
```
Input: Complex question
Flow: Refiner → Planner → Executor → Synthesizer
Output: Answer in 2-4 hours
Verify: No sprint planning occurs
```

**Scenario 2: Progressive Research - Start**
```
Input: Research domain
Flow: Program Architect → Sprint 1
Output: research-program.json + Sprint 1 results
Verify: Program state created correctly
```

**Scenario 3: Progressive Research - Continue**
```
Input: "Continue research"
Flow: Continuator → Sprint 2
Output: Sprint 2 building on Sprint 1
Verify: No redundancy, proper accumulation
```

### 4.2 Edge Cases
- Program interruption and recovery
- Mode switching mid-research
- Knowledge graph conflicts
- Sprint dependency failures

## Phase 5: Documentation (Day 3-4)

### 5.1 User Documentation
- How to choose research mode
- Understanding progressive research
- Sprint continuation guide
- Knowledge accumulation explained

### 5.2 Technical Documentation
- Agent interaction diagrams
- State management specification
- Knowledge graph schema
- API documentation

## Implementation Schedule

```
Day 1 Morning:
  ✓ Fix question-refiner agent
  ✓ Update output-style with mode selection

Day 1 Afternoon:
  ✓ Create program-architect agent
  ✓ Implement research-program.json

Day 2 Morning:
  ✓ Create sprint-continuator agent
  ✓ Test progressive flow

Day 2 Afternoon:
  ✓ Create knowledge-accumulator
  ✓ Implement knowledge graph

Day 3 Morning:
  ✓ Create progress-tracker
  ✓ Integration testing

Day 3 Afternoon:
  ✓ Edge case testing
  ✓ Documentation
```

## Rollback Plan

If issues arise:
1. Revert question-refiner to previous version
2. Disable mode selection in output-style
3. Remove new agents from registry
4. Clear research-program.json files

## Success Metrics

- [ ] Direct research completes in 2-4 hours
- [ ] Progressive research maintains state
- [ ] Sprint 2 continues from Sprint 1
- [ ] Knowledge accumulates properly
- [ ] No user confusion about modes
- [ ] Clear documentation available

## Risk Mitigation

**Risk 1**: Breaking existing workflows
- Mitigation: Careful testing of modified agents
- Fallback: Quick revert capability

**Risk 2**: State corruption
- Mitigation: JSON schema validation
- Fallback: State recovery mechanism

**Risk 3**: User confusion
- Mitigation: Clear mode selection UI
- Fallback: Default to direct mode