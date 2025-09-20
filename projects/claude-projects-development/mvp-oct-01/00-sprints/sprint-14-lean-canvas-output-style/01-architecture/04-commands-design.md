# LEAN Canvas Commands Design

## Command Portfolio

### 1. canvas-create.md
**Purpose**: Initialize new LEAN canvas with guided workflow and optional research integration
**Usage**: `/canvas-create [project-name] [--research-level=light|standard|deep]`
**Workflow**:
- Create project structure with canvas-specific phases
- Initialize 9-segment canvas template
- Guide initial hypothesis development
- Set up validation framework with optional deep-research integration
- Configure research depth based on user preference and context

**Implementation**:
```yaml
name: canvas-create
description: Create new LEAN canvas project with optional research depth
agent: lean-canvas-creator
parameters:
  - research_level: [light, standard, deep]
```

### 2. canvas-iterate.md
**Purpose**: Guided canvas iteration based on feedback and learnings
**Usage**: `/canvas-iterate`
**Workflow**:
- Review current canvas version
- Analyze feedback and validation results
- Guide hypothesis updates
- Create new canvas iteration

**Implementation**:
```yaml
name: canvas-iterate
description: Iterate existing canvas with learnings
agent: lean-canvas-iterator
```

### 3. canvas-validate.md
**Purpose**: Comprehensive canvas validation and testing workflow with research integration
**Usage**: `/canvas-validate [validation-type] [--with-research] [--research-depth=light|standard|deep]`
**Workflow**:
- Design validation experiments
- Create customer interview guides
- Set up metrics tracking
- Generate validation reports
- **Optional deep-research integration** for comprehensive market validation
- **Evidence-based hypothesis testing** with research backing

**Implementation**:
```yaml
name: canvas-validate
description: Validate canvas hypotheses with optional research integration
agent: lean-canvas-validator
parameters:
  - validation_type: [problem, solution, market, customer]
  - with_research: boolean
  - research_depth: [light, standard, deep]
```

### 4. canvas-pivot.md
**Purpose**: Structured pivot management and decision support
**Usage**: `/canvas-pivot [pivot-type]`
**Workflow**:
- Analyze pivot signals
- Guide pivot decision-making
- Update canvas with new direction
- Maintain pivot history

**Implementation**:
```yaml
name: canvas-pivot
description: Manage canvas pivots and major changes
agent: lean-canvas-iterator
```

### 5. canvas-research.md
**Purpose**: Dedicated research workflow for specific canvas segments
**Usage**: `/canvas-research [segment] [--depth=light|standard|deep]`
**Workflow**:
- Target specific canvas segment for research (market, customer, competitive)
- Delegate to deep-research agents for comprehensive analysis
- Synthesize research findings for canvas integration
- Generate evidence-based recommendations

**Implementation**:
```yaml
name: canvas-research
description: Deep research for specific canvas segments
agent: lean-canvas-researcher
parameters:
  - segment: [market, customer, competitive, problem, solution]
  - depth: [light, standard, deep]
```

### 6. canvas-compare.md
**Purpose**: Multi-canvas analysis and portfolio insights with cross-domain synthesis
**Usage**: `/canvas-compare [--include-research]`
**Workflow**:
- Compare multiple canvas versions
- Analyze evolution patterns
- Generate synthesis insights with research backing
- Support strategic decisions with evidence-based analysis
- **Cross-reference research findings** across canvas iterations

**Implementation**:
```yaml
name: canvas-compare
description: Compare and analyze multiple canvases with research integration
agent: lean-canvas-synthesizer
parameters:
  - include_research: boolean
```

## Parallel Execution Strategy

**Group 1**: All 6 commands created in parallel (single message with 6 Task calls)
- Calculation: (6 + 4) / 5 = 2.0 → 1 parallel group (6 commands, within limit)

## Command Integration

### Workflow Relationships
- `canvas-create` → Initial setup with optional research depth
- `canvas-research` → Dedicated segment research
- `canvas-validate` → Testing and feedback with research integration
- `canvas-iterate` → Refinement cycle based on research findings
- `canvas-pivot` → Major direction changes supported by evidence
- `canvas-compare` → Portfolio analysis with cross-domain insights

### Agent Mapping
- Creator: canvas-create
- Researcher: canvas-research, supporting all commands with deep-research integration
- Validator: canvas-validate (with research integration)
- Iterator: canvas-iterate, canvas-pivot
- Synthesizer: canvas-compare (with cross-domain synthesis)

## User Experience Design

### Time-Boxing Integration
- Commands enforce 30-60 minute sessions for canvas work
- Built-in breaks and reflection points
- Progress tracking and session management

### Methodology Compliance
- Each command enforces LEAN methodology principles
- Build-Measure-Learn cycle integration
- Customer development workflow support
- Hypothesis-driven approach guidance