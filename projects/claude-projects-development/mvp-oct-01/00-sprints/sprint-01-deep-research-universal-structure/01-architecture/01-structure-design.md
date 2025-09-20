# Deep-Research Universal Structure Design

## Overview
Align deep-research domain with universal project structure, implementing sprint-based research execution.

## Target Structure (No Legacy Support)

```
projects/deep-research/{PROJECT}/
├── 00-pm/                          # Project management (REQUIRED)
│   ├── 01-status.json             # Current project status
│   ├── 02-charter.md              # Research charter & objectives
│   ├── 03-stakeholders.md         # Research stakeholders & audience
│   └── 04-requirements.md         # Research requirements & constraints
│
├── 00-sprints/                     # Sprint execution (REQUIRED)
│   └── sprint-{N}-{topic}/        # Individual research sprints
│       ├── README.md              # Sprint goals & questions
│       ├── .ceremony-state.json   # Workflow state tracking
│       ├── 01-plan/               # Question refinement & search planning
│       │   ├── refined-questions.md
│       │   └── search-batch.json
│       ├── 02-search/             # Search execution
│       │   └── results/
│       │       └── search-{id}.json
│       ├── 03-validate/           # Fact-checking & validation
│       │   ├── claims/
│       │   ├── fact-checks/
│       │   └── citations/
│       ├── 04-synthesize/         # Sprint synthesis
│       │   ├── executive-summary.md
│       │   └── synthesis.md
│       └── 99-artifacts/          # Sprint-specific outputs
│
└── 99-research/                    # Knowledge accumulation (OPTIONAL)
    └── knowledge-graph/            # Obsidian vault for cross-sprint knowledge
        ├── entities/
        ├── concepts/
        ├── relationships/
        └── insights/
```

## Key Design Decisions

### 1. Sprint-Based Research Model
- Each sprint = One focused research iteration (1-2 days)
- Sprint topic = Specific research question or area
- All phases execute within sprint directory
- Progressive knowledge building across sprints

### 2. No Project-Level Phase Directories
- Remove 01-plan/, 02-search/, etc. at project root
- ALL execution happens within sprints
- Cleaner, more consistent structure

### 3. Knowledge Accumulation Pattern
- Sprint-specific work in 00-sprints/
- Persistent knowledge in 99-research/
- Knowledge graph builds incrementally across sprints
- Each sprint contributes to overall understanding

### 4. Sprint Workflow Phases
Within each sprint:
1. **01-plan**: Refine questions, plan searches
2. **02-search**: Execute searches, gather results
3. **03-validate**: Fact-check claims, manage citations
4. **04-synthesize**: Generate insights and deliverables

## Implementation Impact

### Affected Agents
All 7 deep-research agents need updates:
- Directory paths change from project-level to sprint-level
- Add sprint context awareness
- Create proper directory structure

### New Capabilities
- Sprint planning and management
- Cross-sprint knowledge integration
- Sprint-scoped deliverables
- Progressive research building

### Removed Patterns
- No more project-level phase directories
- No mixed structure support
- No backward compatibility code