# LEAN Canvas Subagents Design

## Subagent Portfolio

### 1. lean-canvas-creator
**Purpose**: Initial canvas development and structure creation
**Responsibilities**:
- Guide users through 9-segment canvas creation
- Ensure proper problem-solution alignment
- Apply time-boxing (30-60 minute sessions)
- Generate initial hypothesis documentation

**Tools**: Write, Edit, MultiEdit, Read, TodoWrite, WebSearch

### 2. lean-canvas-validator
**Purpose**: Hypothesis testing and validation workflows
**Responsibilities**:
- Design customer development experiments
- Validate problem-solution fit
- Analyze feedback and metrics
- Generate validation reports

**Tools**: Read, Write, WebSearch, TodoWrite, Bash

### 3. lean-canvas-iterator
**Purpose**: Canvas updates, pivots, and refinements
**Responsibilities**:
- Guide iteration cycles based on learnings
- Manage canvas versioning and evolution
- Support pivot decision-making
- Maintain iteration history

**Tools**: Read, Edit, MultiEdit, TodoWrite, Grep, Glob

### 4. lean-canvas-researcher
**Purpose**: Customer development and market research with deep-research integration
**Responsibilities**:
- Conduct market research and competitive analysis
- Support customer interview planning
- Gather industry insights and trends
- Validate customer segment hypotheses
- **Delegate to deep-research agents for comprehensive validation**
- **Manage research depth levels (light/standard/deep)**
- **Synthesize deep-research outputs for canvas integration**

**Tools**: WebSearch, Read, Write, TodoWrite, Task (for deep-research delegation)
**Deep-Research Integration**: Can invoke deep-research-executor, deep-research-fact-checker, deep-research-synthesizer

### 5. lean-canvas-synthesizer
**Purpose**: Multi-canvas analysis and portfolio insights with cross-domain synthesis
**Responsibilities**:
- Compare multiple canvas iterations
- Generate synthesis reports across canvases
- Identify patterns and opportunities
- Support strategic decision-making
- **Synthesize deep-research knowledge across canvas projects**
- **Generate evidence-based insights and recommendations**
- **Cross-reference research findings with business model assumptions**

**Tools**: Read, Write, Grep, Glob, TodoWrite, Task (for deep-research synthesis)
**Deep-Research Integration**: Can leverage deep-research-synthesizer for comprehensive analysis

## Parallel Execution Strategy

**Group 1**: All 5 subagents created in parallel (single message with 5 Task calls)
- Calculation: (5 + 4) / 5 = 1.8 → 1 parallel group

## Integration Patterns

### Workflow Integration
- Creator → Validator → Iterator cycle
- Researcher provides continuous market intelligence with optional deep-research
- Synthesizer operates at portfolio level with cross-domain knowledge
- **Deep-research delegation**: Researcher → deep-research agents → Canvas integration

### Cross-Domain Collaboration
- **Light Research**: WebSearch and basic validation (standard LEAN speed)
- **Deep Research**: Full deep-research project delegation for comprehensive validation
- **Research Synthesis**: Cross-domain knowledge integration and evidence-based insights

### Validation Chain
Each subagent requires immediate validation using validation-specialist after creation or modification.

## Specialized Capabilities

### Canvas-Specific Features
- 9-segment template management
- Problem-solution hypothesis tracking
- Customer segment analysis
- Revenue model validation
- Competitive advantage assessment

### Methodology Compliance
- Build-Measure-Learn loop enforcement
- Customer development integration
- Agile iteration support
- Continuous validation requirements