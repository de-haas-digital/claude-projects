# Deep Research Agent Design Updates

## 1. Simplified Question Refiner

### Current State (Problematic)
- 200+ lines with sprint planning logic
- Creates elaborate multi-sprint programs
- Confuses users expecting immediate answers

### New Design (Focused)

```yaml
name: deep-research-question-refiner
version: 2.0
focus: Pure question refinement for searchability
```

**Core Responsibilities:**
1. Analyze complex research questions
2. Identify key concepts and relationships
3. Break down into 5-10 searchable sub-questions
4. Ensure questions are specific and answerable
5. NO sprint planning or program creation

**Key Changes:**
- Remove all sprint-related logic
- Remove program architecture sections
- Focus on question decomposition only
- Output format: Simple list of refined questions

**Example Output:**
```markdown
## Refined Research Questions

Original: "What are three sustainable innovations for KUKA?"

### Core Questions:
1. What sustainability challenges does KUKA currently face?
2. What green technologies are applicable to industrial robotics?
3. How are competitors implementing sustainable innovations?
4. What are KUKA's current sustainability initiatives?
5. Which innovations offer the best ROI for KUKA?

### Supporting Questions:
6. What regulatory pressures affect KUKA's sustainability?
7. How do customers value sustainable robotics?
8. What partnerships could accelerate innovation?
```

## 2. Sprint Planner (Enhanced)

### Current State
- Handles sprint creation
- Basic planning capabilities

### Enhanced Design

```yaml
name: deep-research-sprint-planner
version: 2.0
focus: Sprint architecture and multi-sprint programs
```

**Core Responsibilities:**
1. Design multi-sprint research programs (when needed)
2. Create sprint structures with new directories
3. Set sprint-specific research goals
4. Link to parent research appropriately
5. Handle ALL sprint-related planning

**New Features:**
- Creates `05-reports/` directory for deliverables
- Creates `99-research/` for sprint-specific knowledge
- Updates parent `99-research/index.md` with links
- Manages sprint continuity for progressive research

## 3. Knowledge Builder (Updated)

### Enhancement Focus
- Work with sprint-specific `99-research/` folders
- Maintain parent-level knowledge index
- Support both direct and progressive patterns

**New Behaviors:**
1. Detect if working in sprint context
2. Build knowledge in sprint's `99-research/`
3. Update parent `99-research/index.md` with references
4. Support knowledge migration between sprints

## 4. Synthesizer (Updated)

### Enhancement Focus
- Generate reports in `05-reports/` directory
- Reference sprint-specific research
- Create different report types based on pattern

**Report Types:**
1. **Direct Pattern**: Comprehensive answer document
2. **Progressive Pattern**: Sprint synthesis with continuity notes
3. **Final Report**: Project-wide synthesis across all sprints

## Agent Interaction Flow

### Direct Research Pattern
```
User Question
    ↓
Question Refiner (simplified)
    ↓
Research Planner
    ↓
Search Executor
    ↓
Validator
    ↓
Synthesizer → 05-reports/
```

### Progressive Research Pattern
```
Research Domain
    ↓
Sprint Planner (creates program)
    ↓
[For each sprint:]
    Question Refiner
    Research Planner
    Search Executor
    Validator
    Knowledge Builder → sprint/99-research/
    Synthesizer → sprint/05-reports/
    ↓
Update parent 99-research/index.md
```

## Implementation Priority

1. **Critical**: Simplify question-refiner (remove sprint logic)
2. **High**: Update sprint-planner with new structure
3. **Medium**: Enhance knowledge-builder for sprint research
4. **Medium**: Update synthesizer for reports directory
5. **Low**: Update other agents for consistency