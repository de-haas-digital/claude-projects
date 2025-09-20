# Deep Research Structure Design

## Enhanced Sprint Structure

### New Sprint Directory Layout

```
projects/deep-research/{project}/00-sprints/sprint-{N}-{slug}/
├── README.md                   # Sprint goals and overview
├── .ceremony-state.json        # Workflow tracking
├── 01-plan/                    # Planning phase
│   ├── refined-questions.md    # From question-refiner
│   └── search-batch.json       # From planner
├── 02-search/                  # Search execution
│   └── search-results-*.md     # Raw search outputs
├── 03-validate/                # Validation phase
│   └── fact-check-*.md        # Validation reports
├── 04-iterate/                 # Iteration (if needed)
│   └── iteration-*.md         # Additional searches
├── 05-reports/                 # NEW: Final deliverables
│   ├── research-synthesis.md   # Main research report
│   ├── executive-summary.md    # High-level summary
│   └── recommendations.md      # Action items
└── 99-research/                # NEW: Sprint knowledge
    ├── knowledge-graph.md       # Concept relationships
    ├── citations.md            # Source tracking
    └── raw-notes.md            # Working notes
```

### Parent Research Structure

```
projects/deep-research/{project}/
├── 00-sprints/                 # All research sprints
├── 00-pm/                      # Project management
└── 99-research/                # Project-wide knowledge
    ├── index.md                # NEW: Sprint research index
    ├── domain-overview.md      # Accumulated understanding
    └── knowledge-synthesis.md  # Cross-sprint insights
```

## Parent-Sprint Research Linking

### Parent Index Structure (`99-research/index.md`)

```markdown
# Research Knowledge Index

## Sprint Research Directories

### Sprint 01: Initial Investigation
- **Path**: `00-sprints/sprint-01-initial/99-research/`
- **Focus**: Foundational understanding
- **Key Findings**: [Summary]
- **Reports**: `00-sprints/sprint-01-initial/05-reports/`

### Sprint 02: Deep Dive
- **Path**: `00-sprints/sprint-02-deep-dive/99-research/`
- **Focus**: Technical details
- **Key Findings**: [Summary]
- **Reports**: `00-sprints/sprint-02-deep-dive/05-reports/`

## Accumulated Knowledge

### Domain Map
[Visual or textual representation of connected concepts across sprints]

### Key Insights
1. [Cross-sprint insight 1]
2. [Cross-sprint insight 2]

### Research Evolution
[How understanding has developed across sprints]
```

## Knowledge Flow Patterns

### Direct Research Pattern
```
Single Sprint:
└── 99-research/           # All knowledge here
    └── Updates parent index minimally
```

### Progressive Research Pattern
```
Multiple Sprints:
├── Sprint 1/99-research/  # Foundation knowledge
├── Sprint 2/99-research/  # Builds on Sprint 1
├── Sprint 3/99-research/  # Deepens understanding
└── Parent/99-research/    # Synthesizes all sprints
```

## Report Types and Locations

### Sprint-Level Reports (`05-reports/`)

1. **Research Synthesis** (`research-synthesis.md`)
   - Comprehensive findings
   - Evidence and citations
   - Detailed analysis

2. **Executive Summary** (`executive-summary.md`)
   - 1-2 page overview
   - Key findings
   - Critical recommendations

3. **Recommendations** (`recommendations.md`)
   - Actionable items
   - Priority rankings
   - Implementation guidance

### Project-Level Reports (`99-research/`)

1. **Domain Overview** (`domain-overview.md`)
   - Accumulated understanding
   - Cross-sprint patterns
   - Evolution of knowledge

2. **Knowledge Synthesis** (`knowledge-synthesis.md`)
   - Integrated insights
   - Resolved contradictions
   - Unified model

## Migration Strategy

### For Existing Projects

1. **Gradual Migration**
   ```bash
   # Add new directories to existing sprints
   mkdir -p 00-sprints/sprint-*/05-reports
   mkdir -p 00-sprints/sprint-*/99-research
   ```

2. **Move Existing Content**
   - Research materials → `99-research/`
   - Final reports → `05-reports/`
   - Keep original structure intact

3. **Create Parent Index**
   - Generate `99-research/index.md`
   - Link to existing sprint research
   - No breaking changes

### For New Projects

1. **Automatic Structure**
   - Sprint planner creates all directories
   - Index initialized automatically
   - Clean separation from start

## Benefits

### Organization
- Clear separation of working research vs final reports
- Sprint knowledge properly isolated
- Easy navigation via parent index

### Reusability
- Sprint research can be referenced
- Knowledge builds progressively
- No duplication across sprints

### Clarity
- Users know where to find deliverables
- Researchers know where to accumulate knowledge
- Clear progression visible