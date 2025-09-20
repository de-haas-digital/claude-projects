# Deep-Research Pattern Analysis

## Current State Analysis

### The Conflation Problem
The current `deep-research-question-refiner` agent is attempting to serve two fundamentally different user needs with a single workflow:

1. **Direct Research Pattern**
   - User intent: "Answer my complex question comprehensively"
   - Timeline: 2-4 hours
   - Sprint count: 1
   - Depth: Thorough investigation within focused scope
   - Example: "What are three innovations for KUKA?" → Get answers today

2. **Progressive Research Pattern**
   - User intent: "Build systematic domain knowledge over time"
   - Timeline: Days to weeks
   - Sprint count: 3-10
   - Depth: Comprehensive domain mastery through iterative deepening
   - Example: "Master KUKA's innovation landscape" → 7-sprint journey

### Evidence from KUKA Research Execution

**What Actually Happened:**
```
User Question → Question Refiner → 7-Sprint Program (200 lines)
                                    ├── Sprint 1: Strategic Foundation
                                    ├── Sprint 2: Technical Landscape
                                    ├── Sprint 3: Sustainability Framework
                                    ├── Sprint 4: Economic Viability
                                    ├── Sprint 5: Innovation Integration
                                    ├── Sprint 6: Specific Innovations
                                    └── Sprint 7: Implementation Roadmap
```

**What User Expected:**
```
User Question → Question Refiner → 5-10 Refined Sub-Questions
                                    → Immediate Search Execution
                                    → Synthesis within 2-4 hours
```

## Architectural Impact

### Missing Components
1. **No Sprint Continuity Mechanism**
   - Sprint 2 has no awareness of Sprint 1's program
   - Each sprint starts fresh without context
   - No progressive knowledge building

2. **No State Management**
   - No tracking of multi-sprint programs
   - No accumulated knowledge references
   - No dependency management between sprints

3. **No Mode Selection**
   - Users can't choose their research approach
   - System assumes one pattern fits all
   - No clarity on expected timeline/depth

### Agent Role Confusion

**Current `deep-research-question-refiner`:**
- **Intended Role**: Refine complex questions into searchable sub-questions
- **Actual Behavior**: Creates elaborate multi-sprint research programs
- **Result**: Overwhelming scope expansion when users want immediate answers

## Pattern Characteristics

### Direct Research Pattern
```yaml
characteristics:
  initiation: Single complex question
  refinement: Break into 5-10 searchable sub-questions
  execution: Parallel search batches (15-20 searches)
  validation: Fact-check key claims
  synthesis: Integrate findings into comprehensive answer
  timeline: 2-4 hours
  output: Direct answer to original question

workflow:
  - question-refiner (fix existing)
  - planner
  - executor
  - validator
  - synthesizer
```

### Progressive Research Pattern
```yaml
characteristics:
  initiation: Domain or research area
  architecture: Multi-sprint program design
  execution: Sequential sprint progression
  accumulation: Knowledge builds sprint-over-sprint
  validation: Progressive verification and deepening
  timeline: Days to weeks
  output: Comprehensive domain mastery

workflow:
  - program-architect (NEW)
  - sprint-executor
  - knowledge-accumulator (NEW)
  - progress-tracker (NEW)
  - sprint-continuator (NEW)
```

## User Experience Impact

### Current Confusion
- User asks for innovation recommendations
- Receives 7-sprint program instead of answers
- No clear path to get immediate results
- No way to continue if they want progressive approach

### Desired Clarity
- User chooses research mode upfront
- Clear expectations on timeline and depth
- Appropriate workflow for chosen mode
- Seamless continuation for progressive research

## Knowledge Management Differences

### Direct Pattern
- Knowledge is ephemeral (sprint-specific)
- Focus on answering the immediate question
- Validation for current claims only
- No need for cross-sprint accumulation

### Progressive Pattern
- Knowledge accumulates in `99-research/`
- Each sprint adds to knowledge graph
- Validation builds on previous findings
- Requires persistent state management

## Recommendation

Implement clear architectural separation:
1. Fix existing agents to serve direct pattern only
2. Create new agents for progressive pattern
3. Add state management for multi-sprint programs
4. Implement mode selection in output-style
5. Enable sprint continuity mechanisms