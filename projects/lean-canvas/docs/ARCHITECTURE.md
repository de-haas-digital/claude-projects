# Lean Canvas Domain Architecture

**Comprehensive system design for AI-enhanced LEAN canvas methodology**

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Component Design](#component-design)
3. [Data Flow](#data-flow)
4. [Integration Patterns](#integration-patterns)
5. [Quality System](#quality-system)
6. [Scalability Design](#scalability-design)

## Architecture Overview

The Lean Canvas Domain implements a multi-layer architecture that transforms traditional business model canvas methodology into a systematic, AI-enhanced framework.

### Design Principles

1. **Methodology Compliance**: Strict adherence to LEAN startup Build-Measure-Learn cycle
2. **Evidence-Based**: All canvas updates backed by validation or research
3. **Time-Boxed**: Rapid canvas creation (30-60 minutes) with optional depth
4. **Version-Controlled**: Systematic canvas evolution tracking
5. **Cross-Domain Integration**: Seamless deep-research delegation and synthesis

### High-Level Architecture

```mermaid
graph TB
    A[User Request] --> B[lean-canvas Output Style]
    B --> C{Request Type}
    C -->|Create| D[lean-canvas-creator]
    C -->|Validate| E[lean-canvas-validator]
    C -->|Research| F[lean-canvas-researcher]
    C -->|Iterate| G[lean-canvas-iterator]
    C -->|Analyze| H[lean-canvas-synthesizer]

    F --> I{Research Depth}
    I -->|Light| J[WebSearch]
    I -->|Standard/Deep| K[deep-research delegation]
    K --> L[deep-research-executor]
    K --> M[deep-research-fact-checker]
    K --> N[deep-research-synthesizer]

    D --> O[Project Structure Creation]
    E --> P[Validation Experiments]
    G --> Q[Canvas Evolution]
    H --> R[Multi-Canvas Analysis]

    O --> S[Hook System]
    P --> S
    Q --> S
    R --> S

    S --> T[Quality Gates]
    T --> U[Completed Canvas Project]
```

## Component Design

### Output Style: lean-canvas.md

**Purpose**: Central workflow orchestration and subagent delegation
**Type**: Domain workflow controller
**Location**: `.claude/output-styles/lean-canvas.md`

**Key Responsibilities**:
- Request classification and routing
- Subagent delegation with parallel execution
- Project structure enforcement
- Research depth configuration
- Quality gate orchestration

**Critical Behaviors**:
```yaml
Parallel Execution Detector:
  - Counts similar tasks before execution
  - Combines multiple validations/research into single message
  - Prevents sequential execution anti-pattern

Project Structure Enforcer:
  - Always creates projects/lean-canvas/{project}/ structure
  - Enforces 5-phase directory pattern
  - No exceptions for "just give ideas" requests

Research Integration Controller:
  - Light mode: WebSearch only
  - Standard mode: Targeted deep-research delegation
  - Deep mode: Full research project creation
```

### Subagent Portfolio

#### 1. lean-canvas-creator.md
**Role**: Canvas creation and initial structure setup
**Specialization**: Time-boxed methodology with optional research integration

**Core Capabilities**:
- 9-segment LEAN canvas template generation
- Hypothesis development guidance
- Problem-solution fit initial assessment
- Customer segment identification
- Value proposition drafting

**Integration Points**:
- Deep-research delegation for market validation
- Automatic validation specialist triggering post-creation
- Project structure initialization
- Canvas versioning setup

**Output Standards**:
```yaml
Canvas Template:
  - Maximum 3 problems (focus principle)
  - Evidence-backed assumptions when depth > light
  - Clear hypothesis statements
  - Validation experiment setup

Project Structure:
  - Complete 5-phase directory creation
  - Initial documentation templates
  - Version control initialization
  - Research integration setup
```

#### 2. lean-canvas-validator.md
**Role**: Hypothesis testing and validation experiment design
**Specialization**: Customer development methodology with evidence collection

**Core Capabilities**:
- Validation experiment design
- Customer interview framework creation
- Metrics tracking system setup
- Evidence collection workflow design
- Problem-solution fit testing

**Validation Frameworks**:
- **Problem Validation**: Customer interviews, surveys, observation
- **Solution Validation**: Prototypes, mockups, feature testing
- **Customer Validation**: Segment analysis, persona validation
- **Business Model Validation**: Revenue model, cost structure testing

**Integration Points**:
- Framework validation-specialist for methodology compliance
- Deep-research-fact-checker for assumption verification
- Canvas iterator for evidence-based updates
- Quality hooks for experiment validation

#### 3. lean-canvas-iterator.md
**Role**: Canvas evolution, pivots, and systematic improvement
**Specialization**: Evidence-based canvas updates with learning integration

**Core Capabilities**:
- Version-controlled canvas evolution
- Pivot analysis and execution
- Learning documentation and integration
- Canvas comparison and improvement tracking
- Evidence-based decision support

**Iteration Types**:
- **Refinement**: Minor updates based on validation feedback
- **Pivot**: Major direction changes with clear rationale
- **Scale**: Canvas adaptation for growth or market expansion
- **Focus**: Narrowing scope based on validation results

**Integration Points**:
- Validation results integration
- Research findings synthesis
- Multi-canvas portfolio analysis
- Strategic decision support

#### 4. lean-canvas-researcher.md
**Role**: Market research with configurable depth and deep-research integration
**Specialization**: Research orchestration and evidence synthesis

**Core Capabilities**:
- Configurable research depth management
- Deep-research agent delegation
- Market analysis and competitive intelligence
- Customer insight research and synthesis
- Evidence chain creation for canvas support

**Research Modes**:
```yaml
Light Mode:
  - WebSearch for basic validation
  - 30-60 minute time boxing
  - Sufficient for rapid iteration

Standard Mode:
  - Targeted deep-research delegation
  - Specific segment focus
  - Evidence-backed validation

Deep Mode:
  - Full research project creation
  - Comprehensive market analysis
  - Strategic decision support
```

**Integration Points**:
- Seamless deep-research delegation
- Canvas hypothesis validation
- Evidence chain documentation
- Cross-domain knowledge synthesis

#### 5. lean-canvas-synthesizer.md
**Role**: Multi-canvas analysis and portfolio-level insights
**Specialization**: Cross-canvas comparison and strategic analysis

**Core Capabilities**:
- Multi-canvas comparison and analysis
- Portfolio optimization recommendations
- Strategic insight generation
- Cross-project learning synthesis
- Resource allocation guidance

**Analysis Types**:
- **Version Comparison**: Canvas evolution analysis within single project
- **Portfolio Analysis**: Cross-project strategic insights
- **Market Opportunity**: Comparative market analysis across canvases
- **Resource Optimization**: Allocation recommendations based on validation results

## Data Flow

### Canvas Creation Flow

```mermaid
sequenceDiagram
    participant U as User
    participant LS as lean-canvas Style
    participant LC as lean-canvas-creator
    participant LV as lean-canvas-validator
    participant H as Hook System
    participant P as Project Structure

    U->>LS: Create canvas request
    LS->>P: Initialize project structure
    P->>P: Create 5-phase directories
    LS->>LC: Delegate canvas creation
    LC->>LC: Generate 9-segment template
    LC->>LC: Develop hypotheses
    Note over LC: Time-boxed creation (30-60 min)
    LC->>LV: Trigger validation setup (parallel)
    LV->>LV: Design validation experiments
    LC->>H: Trigger structure validation hook
    H->>H: Validate project compliance
    LC->>LS: Return canvas + validation plan
    LS->>U: Complete canvas project
```

### Research Integration Flow

```mermaid
sequenceDiagram
    participant LS as lean-canvas Style
    participant LR as lean-canvas-researcher
    participant DR as deep-research agents
    participant LSyn as lean-canvas-synthesizer

    LS->>LR: Research request with depth config
    LR->>LR: Assess research requirements

    alt Light Mode
        LR->>LR: WebSearch research
        LR->>LS: Basic research results
    else Standard/Deep Mode
        LR->>DR: Delegate to deep-research
        DR->>DR: Execute research project
        DR->>LR: Research findings
        LR->>LSyn: Request synthesis
        LSyn->>LSyn: Integrate findings with canvas
        LSyn->>LS: Research-backed canvas updates
    end
```

### Validation and Iteration Flow

```mermaid
sequenceDiagram
    participant LV as lean-canvas-validator
    participant VS as validation-specialist
    participant LI as lean-canvas-iterator
    participant H as Hook System

    LV->>LV: Design experiments
    LV->>VS: Validate experiment methodology
    VS->>VS: Review experiment design
    VS->>LV: Methodology compliance check
    LV->>H: Trigger validation tracking

    Note over LV: Experiments executed (external)

    LV->>LI: Learning results
    LI->>LI: Analyze evidence
    LI->>LI: Determine iteration type

    alt Refinement
        LI->>LI: Minor canvas updates
    else Pivot
        LI->>LI: Major direction change
        LI->>H: Trigger pivot validation
    end

    LI->>H: Canvas evolution tracking
```

## Integration Patterns

### Cross-Domain Integration

**Deep-Research Integration Architecture**:

```yaml
Integration Levels:
  Light:
    - No deep-research delegation
    - WebSearch only
    - 30-60 minute time boxing

  Standard:
    - Targeted deep-research delegation
    - Specific research questions
    - Evidence synthesis required

  Deep:
    - Full deep-research project creation
    - Comprehensive analysis
    - Strategic decision support

Delegation Patterns:
  Automatic: Research depth > light triggers delegation
  Selective: Specific canvas segments research
  Comprehensive: Full market and competitive analysis
  Evidence Chain: Research findings → Canvas validation
```

**Framework Integration Points**:

```yaml
Hook Integration:
  - pre-canvas-validate-structure.sh: Project structure compliance
  - post-canvas-check-iteration.sh: Canvas evolution monitoring
  - post-canvas-trigger-validation.sh: Automatic validation workflows
  - stop-canvas-quality-check.sh: Final quality assurance

Command Integration:
  - canvas-create: Full project initialization
  - canvas-validate: Experiment automation
  - canvas-research: Research orchestration
  - canvas-iterate: Evidence-based evolution
  - canvas-pivot: Strategic direction changes
  - canvas-compare: Portfolio analysis

Validation Integration:
  - validation-specialist: Methodology compliance
  - All canvas updates trigger validation
  - Parallel validation for efficiency
  - Quality gates at phase transitions
```

### Multi-Agent Coordination

**Parallel Execution Patterns**:

```yaml
Validation Parallelization:
  - Multiple canvas segments validated simultaneously
  - Research and validation can run in parallel
  - Cross-validation for consistency

Research Coordination:
  - Market research and competitive analysis parallel
  - Customer interviews and survey deployment parallel
  - Evidence collection and analysis coordination

Canvas Evolution:
  - Multi-version comparison parallel
  - Portfolio analysis across projects
  - Strategic insight synthesis coordination
```

## Quality System

### Hook-Based Quality Assurance

#### pre-canvas-validate-structure.sh
**Purpose**: Ensure proper project structure before canvas operations
**Execution**: Before any canvas file operations

**Validations**:
- Project location verification (`projects/lean-canvas/*`)
- Required directory structure presence
- Canvas file naming convention compliance
- Research integration setup validation

**Block Conditions**:
- Missing required directories
- Invalid project location
- Improper canvas file naming

#### post-canvas-check-iteration.sh
**Purpose**: Monitor canvas evolution and trigger appropriate workflows
**Execution**: After canvas file modifications

**Monitoring**:
- Canvas version changes
- Learning documentation updates
- Validation result integration
- Pivot decision tracking

**Triggers**:
- Validation workflow automation
- Quality check escalation
- Evidence collection reminders

#### post-canvas-trigger-validation.sh
**Purpose**: Automatic validation workflow initiation
**Execution**: After canvas creation or major updates

**Automation**:
- Validation experiment setup
- Customer interview scheduling
- Metrics tracking initialization
- Evidence collection workflow

#### stop-canvas-quality-check.sh
**Purpose**: Final quality assurance at project completion
**Execution**: At project completion or major milestones

**Quality Gates**:
- Canvas completeness validation
- Evidence chain verification
- Methodology compliance check
- Documentation quality assurance

### Validation Standards

```yaml
Canvas Quality Standards:
  - Maximum 3 problems per canvas
  - Evidence-backed assumptions (depth > light)
  - Clear value proposition statements
  - Specific customer segment definitions
  - Measurable success metrics

Research Integration Standards:
  - Research depth appropriate to decision impact
  - Evidence chain traceability
  - Cross-domain knowledge synthesis
  - Validation methodology compliance

Evolution Standards:
  - Version-controlled canvas updates
  - Clear rationale for all changes
  - Evidence-based iteration decisions
  - Learning documentation completeness
```

## Scalability Design

### Multi-Project Management

```yaml
Portfolio Architecture:
  - Independent project isolation
  - Cross-project knowledge sharing
  - Portfolio-level strategic insights
  - Resource optimization across projects

Scaling Patterns:
  - Horizontal: Multiple canvas projects
  - Vertical: Deep research integration
  - Cross-Domain: Framework-wide synthesis
  - Team: Collaborative workflows
```

### Performance Optimization

```yaml
Execution Optimization:
  - Parallel subagent execution
  - Research caching and reuse
  - Template-based rapid creation
  - Intelligent delegation patterns

Resource Management:
  - Time-boxed operations
  - Configurable research depth
  - Selective deep-research integration
  - Automated quality gates
```

### Integration Scalability

```yaml
Framework Integration:
  - Domain isolation with cross-domain bridges
  - Consistent hook and command patterns
  - Universal project structure compliance
  - Quality system standardization

Extensibility:
  - Modular subagent architecture
  - Configurable research integration
  - Custom validation frameworks
  - Domain-specific adaptations
```

---

This architecture enables systematic business model development with AI enhancement while maintaining LEAN methodology compliance and framework integration standards.