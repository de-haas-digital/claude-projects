# Deep Research Structural Compliance Design

## 🏗️ Architectural Corrections

### 1. Universal Structure Integration

The deep-research domain MUST adopt the universal project structure while maintaining its 4-phase research methodology. The key insight is that the methodology phases belong WITHIN sprints, not at the project level.

### 2. Conceptual Model Correction

**OLD MODEL (Incorrect)**:
```
Project = Research Topic
Phases = Top-level directories
One research = One project structure
```

**NEW MODEL (Correct)**:
```
Project = Research Domain/Area
Sprint = Specific Research Investigation
Phases = Sprint-level execution steps
Multiple researches = Multiple sprints in same project
```

### 3. Sprint-Based Research Execution

Each research investigation becomes a sprint:
- `sprint-01-market-analysis` - First research topic
- `sprint-02-competitor-study` - Second research topic
- `sprint-03-technology-trends` - Third research topic

Within EACH sprint, the 4-phase methodology executes:
1. **01-plan/** - Question refinement and strategy
2. **02-search/** - Parallel search execution
3. **03-validate/** - Fact-checking and validation
4. **04-iterate/** - Refinement and expansion

### 4. Knowledge Accumulation Pattern

The `99-research/` directory at PROJECT level accumulates knowledge across ALL sprints:
```
99-research/
├── knowledge-graph/     # Builds across all sprints
├── citations/          # Accumulates all sources
├── validated-claims/   # Verified facts from all research
└── insights/          # Cross-sprint synthesis
```

### 5. Ceremony Integration

Each sprint MUST have `.ceremony-state.json`:
```json
{
  "sprint": "sprint-{N}-{topic}",
  "description": "Research investigation on {topic}",
  "state": "initialized",
  "phases": {
    "init": {"status": "completed", "timestamp": "..."},
    "plan": {"status": "pending"},
    "search": {"status": "pending"},
    "validate": {"status": "pending"},
    "iterate": {"status": "pending"},
    "close": {"status": "pending"}
  },
  "metadata": {
    "research_depth": "deep",
    "dimensions": 5,
    "iteration": 1
  }
}
```

### 6. Hook Compatibility Requirements

The updated structure MUST pass these framework hooks:
- `pre-framework-enforce-initialization.sh` - Checks for 00-sprints/
- `pre-framework-enforce-sprint-structure.sh` - Validates sprint directories
- `post-framework-sprint-closedown.sh` - Archives completed sprints

### 7. Migration Path

For existing deep-research projects:
1. Create 00-sprints/ directory
2. Move current research into sprint-01-{original-topic}/
3. Restructure phases as sprint subdirectories
4. Create .ceremony-state.json
5. Update all file paths in existing content

### 8. Subagent Updates Required

All deep-research subagents must update their file paths:
- FROM: `projects/deep-research/{PROJECT}/01-plan/...`
- TO: `projects/deep-research/{PROJECT}/00-sprints/sprint-{N}-{topic}/01-plan/...`

### 9. Output-Style Critical Changes

The deep-research.md must:
1. Check for existing project vs creating new
2. Determine next sprint number
3. Create sprint with proper structure
4. Initialize .ceremony-state.json
5. Execute phases within sprint context
6. Update project-level 99-research/ with findings

### 10. Validation Requirements

Post-implementation validation:
- Structure matches CLAUDE.md specification
- Hooks execute without blocking
- Subagents find correct paths
- Knowledge accumulates properly
- Sprint ceremonies complete successfully