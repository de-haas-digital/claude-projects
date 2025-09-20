# LEAN Canvas Project Structure Design

## Universal Project Pattern

All LEAN canvas projects follow this structure under `projects/lean-canvas/{project}/`:

```
{project}/
├── 00-pm/                     # Project management (REQUIRED)
│   ├── 01-status.md           # Project status and tracking
│   └── 02-timeline.md         # Project timeline and milestones
├── 01-hypothesis/             # Problem-solution hypotheses
│   ├── 01-problem-definition.md
│   ├── 02-solution-concepts.md
│   └── 03-customer-segments.md
├── 02-canvas/                 # Canvas iterations
│   ├── v1-initial-canvas.md
│   ├── v2-validated-canvas.md
│   └── current-canvas.md
├── 03-validation/             # Testing and feedback
│   ├── 01-experiments/
│   ├── 02-interviews/
│   └── 03-metrics/
├── 04-iteration/              # Refinements and pivots
│   ├── 01-learnings/
│   ├── 02-pivots/
│   └── 03-improvements/
└── 99-research/               # Customer research (OPTIONAL)
    ├── market-analysis/
    ├── competitive-research/
    ├── customer-insights/
    └── deep-research/          # DEEP-RESEARCH INTEGRATION
        ├── market-deep/        # Deep-research projects for market validation
        ├── customer-deep/      # Customer development research projects
        ├── competitive-deep/   # Comprehensive competitive analysis
        └── synthesis/          # Cross-domain knowledge synthesis
```

## Phase-Specific Guidelines

### 01-hypothesis/
**Purpose**: Initial problem-solution hypothesis development
**Deliverables**:
- Problem definition with maximum 3 key problems
- Solution concepts aligned with problems
- Customer segment hypotheses
- Initial value proposition drafts

### 02-canvas/
**Purpose**: Canvas creation, iteration, and version management
**Deliverables**:
- Complete 9-segment LEAN canvases
- Version-controlled iterations
- Current active canvas
- Canvas evolution documentation

**Canvas Template Structure**:
```
# LEAN Canvas v{X} - {Project Name}

## 1. Problem
- Primary problem
- Secondary problem (optional)
- Tertiary problem (optional)

## 2. Customer Segments
- Primary segment
- Secondary segments

## 3. Unique Value Proposition
- Core value statement
- Key differentiators

## 4. Solution
- Solution features
- Key capabilities

## 5. Channels
- Customer acquisition channels
- Distribution methods

## 6. Revenue Streams
- Primary revenue model
- Additional revenue sources

## 7. Cost Structure
- Key costs
- Major expenses

## 8. Key Metrics
- Success metrics
- KPIs and tracking

## 9. Unfair Advantage
- Competitive advantages
- Barriers to copying
```

### 03-validation/
**Purpose**: Hypothesis testing and customer development
**Deliverables**:
- Validation experiments design
- Customer interview results
- Metrics tracking and analysis
- Validation reports and insights

### 04-iteration/
**Purpose**: Canvas refinement and pivot management
**Deliverables**:
- Learning documentation
- Pivot analysis and decisions
- Canvas improvements and updates
- Iteration history tracking

### 99-research/
**Purpose**: Supporting market and customer research with deep-research integration
**Deliverables**:
- Market analysis reports (light and deep modes)
- Competitive landscape research (standard and comprehensive)
- Customer insights and personas (interview-based and research-backed)
- Industry trend analysis
- **Deep-research project outputs** with full validation chains
- **Cross-domain knowledge synthesis** reports
- **Evidence-based recommendations** for canvas iterations

**Research Depth Levels**:
- **Light**: WebSearch and basic validation (preserves LEAN speed)
- **Standard**: Enhanced research with targeted deep validation
- **Deep**: Full deep-research project delegation with comprehensive analysis

## Workflow Integration

### Build-Measure-Learn Cycle
1. **Build**: Hypothesis → Canvas creation
2. **Measure**: Validation experiments and metrics
3. **Learn**: Analysis → Iteration planning

### Phase Dependencies
- Hypothesis phase feeds into canvas creation
- Canvas drives validation experiments
- Validation results inform iteration cycles
- Research supports all phases continuously

## File Naming Conventions

### Canvas Versions
- `v1-initial-canvas.md` - First canvas version
- `v2-validated-canvas.md` - Post-validation updates
- `current-canvas.md` - Always points to latest version

### Validation Experiments
- `experiment-{N}-{hypothesis}.md`
- `interview-{N}-{segment}.md`
- `metric-{name}-tracking.md`

### Iteration Documentation
- `pivot-{N}-{type}-analysis.md`
- `learning-{N}-{source}.md`
- `improvement-{N}-{area}.md`

## Integration Points

### Framework Compatibility
- Compatible with universal project structure
- Follows phase-based organization
- Maintains required directories (00-pm/)
- Supports sprint execution model

### Cross-Domain Integration
- **Deep-research project compatibility**: 99-research/deep-research/ follows deep-research domain structure
- **Shared knowledge synthesis**: Cross-domain insights and validation
- **Research delegation patterns**: lean-canvas agents → deep-research agents → integrated outputs
- **Optional depth model**: Choose research level based on context and requirements

### Tool Integration
- Canvas templates for rapid creation (light mode)
- Research-backed canvas templates (deep mode)
- Validation frameworks and checklists with evidence requirements
- Metrics tracking and analysis tools with research correlation
- Iteration planning and management with evidence-based pivots
- **Cross-domain knowledge management** and synthesis tools