# Lean Canvas Domain

**Transform business ideas into validated models through systematic LEAN methodology with AI-powered research integration**

<div align="center">

[![Domain](https://img.shields.io/badge/domain-lean--canvas-blue.svg)](.)
[![Output Style](https://img.shields.io/badge/output--style-lean--canvas-green.svg)](.claude/output-styles/lean-canvas.md)
[![Research Integration](https://img.shields.io/badge/integration-deep--research-purple.svg)](../deep-research/)
[![Methodology](https://img.shields.io/badge/methodology-Build--Measure--Learn-orange.svg)](#5-phase-workflow)

[Quick Start](#quick-start) • [Architecture](#architecture) • [Workflow](#workflow) • [Integration](#integration) • [Examples](#examples)

</div>

---

## What is Lean Canvas Domain?

The Lean Canvas Domain transforms the traditional business model canvas methodology into a systematic, AI-enhanced framework for rapid business model development and validation. It combines the speed of LEAN startup methodology with comprehensive research capabilities and evidence-based decision making.

### Key Benefits

✨ **Rapid Canvas Creation** - Generate complete 9-segment business model canvases in 30-60 minutes
🔬 **Evidence-Based Validation** - Validate hypotheses with customer development experiments
🔄 **Systematic Iteration** - Version-controlled canvas evolution with learning integration
🤖 **AI-Enhanced Research** - Optional deep-research integration for comprehensive market analysis
📊 **Build-Measure-Learn** - Complete methodology support from hypothesis to validation

## Quick Start

### Prerequisites

- Claude Projects Framework installed
- Basic understanding of LEAN startup methodology
- Access to customer interview capabilities (for validation)

### Your First Canvas

1. **Switch to lean-canvas domain**:
   ```bash
   /output-style lean-canvas
   ```

2. **Create your first canvas**:
   ```
   Help me create a LEAN canvas for a task management app targeting remote teams
   ```

3. **The framework will**:
   - Create project structure in `projects/lean-canvas/{project}/`
   - Guide you through 5-phase methodology
   - Set up validation experiments
   - Configure research integration

### Research Depth Options

Choose your research depth based on context:

| Mode | Duration | Use Case |
|------|----------|----------|
| **Light** | 30-60 min | Rapid ideation, early-stage exploration |
| **Standard** | 1-2 hours | Business planning, investor readiness |
| **Deep** | Multi-day | Strategic decisions, market entry |

## Architecture

### Domain Components

```
lean-canvas/
├── .claude/
│   ├── output-styles/
│   │   └── lean-canvas.md           # Domain workflow
│   ├── agents/                      # 5 specialized subagents
│   │   ├── lean-canvas-creator.md   # Canvas creation
│   │   ├── lean-canvas-validator.md # Hypothesis testing
│   │   ├── lean-canvas-iterator.md  # Evolution & pivots
│   │   ├── lean-canvas-researcher.md # Market research
│   │   └── lean-canvas-synthesizer.md # Multi-canvas analysis
│   ├── hooks/                       # Quality automation
│   │   ├── pre-canvas-validate-structure.sh
│   │   ├── post-canvas-check-iteration.sh
│   │   ├── post-canvas-trigger-validation.sh
│   │   └── stop-canvas-quality-check.sh
│   └── commands/                    # User shortcuts
│       ├── canvas-create.md
│       ├── canvas-validate.md
│       ├── canvas-iterate.md
│       ├── canvas-research.md
│       ├── canvas-pivot.md
│       └── canvas-compare.md
└── docs/                           # This documentation
```

### Subagent Specialization

| Agent | Purpose | Integration |
|-------|---------|-------------|
| **lean-canvas-creator** | Canvas creation & structure | Time-boxed methodology |
| **lean-canvas-validator** | Hypothesis testing | Customer development |
| **lean-canvas-iterator** | Canvas evolution | Evidence-based updates |
| **lean-canvas-researcher** | Market research | Deep-research delegation |
| **lean-canvas-synthesizer** | Multi-canvas analysis | Cross-domain insights |

## 5-Phase Workflow

### Phase 1: HYPOTHESIS
**Duration**: 15-30 minutes
**Deliverables**:
- Problem definition (max 3 key problems)
- Initial solution concepts
- Customer segment hypotheses
- Value proposition drafts

**Tools**: `lean-canvas-creator` guides hypothesis development

### Phase 2: CANVAS
**Duration**: 30-45 minutes
**Deliverables**:
- Complete 9-segment LEAN canvas
- Version-controlled documentation
- Canvas evolution tracking

**Canvas Structure**:
```
1. Problem          | 2. Solution        | 4. Unique Value Proposition | 9. Unfair Advantage | 3. Customer Segments
6. Key Metrics      | 7. Channels        |                              | 8. Cost Structure    | 5. Revenue Streams
```

### Phase 3: VALIDATION
**Duration**: Variable (weeks to months)
**Deliverables**:
- Validation experiment designs
- Customer interview frameworks
- Metrics tracking setup
- Evidence collection systems

**Tools**: `lean-canvas-validator` creates customer development experiments

### Phase 4: ITERATION
**Duration**: Ongoing
**Deliverables**:
- Learning documentation
- Pivot analysis and decisions
- Canvas improvements
- Iteration history

**Tools**: `lean-canvas-iterator` manages evidence-based evolution

### Phase 5: SYNTHESIS
**Duration**: As needed
**Deliverables**:
- Multi-canvas comparisons
- Portfolio insights
- Strategic recommendations
- Evidence-based conclusions

**Tools**: `lean-canvas-synthesizer` provides cross-canvas analysis

## Deep-Research Integration

### Research Modes

**Light Mode (Default)**:
```bash
# Uses WebSearch for basic validation
/command canvas-research --depth light --focus "customer-segments"
```

**Standard Mode**:
```bash
# Enhanced with targeted deep-research
/command canvas-research --depth standard --segments "market-size,competitors"
```

**Deep Mode**:
```bash
# Full research project delegation
/command canvas-research --depth deep --comprehensive
```

### Integration Patterns

The lean-canvas domain seamlessly integrates with deep-research through:

1. **Automatic Delegation**: Research requests > light mode delegate to deep-research agents
2. **Evidence Chains**: Research findings automatically integrate into canvas validation
3. **Cross-Domain Knowledge**: Synthesize insights across business model components
4. **Validation Support**: Research-backed hypothesis testing and experiment design

### Research-Canvas Workflow

```mermaid
graph LR
    A[Canvas Hypothesis] --> B{Research Depth?}
    B -->|Light| C[WebSearch]
    B -->|Standard| D[Targeted Deep-Research]
    B -->|Deep| E[Full Research Project]
    C --> F[Canvas Validation]
    D --> F
    E --> F
    F --> G[Evidence-Based Iteration]
```

## Project Structure

Every lean-canvas project follows this universal pattern:

```
projects/lean-canvas/{project}/
├── 00-pm/                     # Project management
│   ├── charter.md            # Project overview
│   ├── requirements.md       # Business requirements
│   └── status.md             # Current status
├── 01-hypothesis/             # Problem-solution hypotheses
│   ├── problem-definition.md
│   ├── solution-concepts.md
│   └── initial-assumptions.md
├── 02-canvas/                 # Canvas iterations
│   ├── v1-initial-canvas.md
│   ├── v2-validated-canvas.md
│   └── current-canvas.md     # → latest version
├── 03-validation/             # Testing and feedback
│   ├── experiments/
│   ├── interviews/
│   └── metrics/
├── 04-iteration/              # Refinements and pivots
│   ├── learning-log.md
│   ├── pivot-analysis.md
│   └── evolution-history.md
└── 99-research/               # Customer research
    ├── market-analysis.md
    ├── competitive-landscape.md
    └── deep-research/         # Deep-research projects
```

## Command Reference

### Core Commands

```bash
# Create new canvas project
/command canvas-create --project "task-management-app" --depth standard

# Validate canvas hypotheses
/command canvas-validate --segments "problem,solution" --experiments

# Research market segments
/command canvas-research --depth deep --focus "customer-segments,market-size"

# Iterate based on learnings
/command canvas-iterate --learnings "customer-interviews" --pivot-analysis

# Compare canvas versions
/command canvas-compare --versions "v1,v2,current" --insights

# Execute pivot
/command canvas-pivot --type "customer-segment" --rationale "validation-results"
```

### Advanced Usage

```bash
# Multi-canvas portfolio analysis
/command canvas-compare --portfolio --strategic-insights

# Deep-research integrated creation
/command canvas-create --project "fintech-startup" --research-depth deep --evidence-backed

# Validation experiment automation
/command canvas-validate --automate-interviews --metrics-tracking --evidence-collection
```

## Integration Patterns

### Framework Integration

**Hook Automation**:
- `pre-canvas-validate-structure.sh` - Ensures proper project structure
- `post-canvas-check-iteration.sh` - Monitors canvas evolution
- `post-canvas-trigger-validation.sh` - Automates validation workflows
- `stop-canvas-quality-check.sh` - Quality assurance at completion

**Cross-Domain Collaboration**:
```bash
# Research-backed canvas creation
/output-style lean-canvas
Create comprehensive canvas with deep market research

# The framework automatically:
# 1. Creates lean-canvas project structure
# 2. Delegates research to deep-research agents
# 3. Synthesizes findings into canvas
# 4. Sets up validation experiments
```

### Workflow Integration

**Sprint Integration**:
```bash
# Canvas development in sprint structure
projects/lean-canvas/fintech-app/
└── 00-sprints/
    └── sprint-1-canvas-creation/
        ├── README.md
        ├── 01-hypothesis/
        ├── 02-canvas/
        └── 99-artifacts/
```

## Best Practices

### Canvas Methodology Compliance

1. **Focus Principle**: Maximum 3 problems per canvas
2. **Time-Boxing**: 30-60 minutes for initial canvas creation
3. **Evidence-Based**: All assumptions backed by research when depth > light
4. **Version Control**: Track canvas evolution with clear rationale
5. **Validation-Driven**: Test hypotheses before iteration

### Research Integration Optimization

1. **Depth Selection**: Match research depth to decision impact
2. **Parallel Execution**: Run multiple validation experiments simultaneously
3. **Evidence Chains**: Maintain traceability from research to canvas updates
4. **Cross-Domain Synthesis**: Leverage framework-wide knowledge integration
5. **Quality Gates**: Use hooks for automatic validation and quality checks

### Team Collaboration

1. **Shared Structure**: Universal project pattern for team consistency
2. **Documentation Standards**: Clear evidence documentation for handoffs
3. **Version Management**: Systematic canvas evolution tracking
4. **Knowledge Sharing**: Cross-project insights through synthesis
5. **Quality Automation**: Hook-driven quality assurance

## Examples

### Rapid Ideation (Light Mode)
```
/output-style lean-canvas
Help me quickly validate a food delivery app idea for college students

# Result:
# - 30-minute canvas creation
# - Basic market validation via WebSearch
# - Simple validation experiments
# - Ready for customer interviews
```

### Business Planning (Standard Mode)
```
/output-style lean-canvas
Create a comprehensive canvas for B2B SaaS productivity tool with market research

# Result:
# - Complete canvas with targeted research
# - Market size and competitor analysis
# - Customer development experiment design
# - Evidence-backed assumptions
```

### Strategic Decision (Deep Mode)
```
/output-style lean-canvas
Develop evidence-backed business model for healthcare AI platform targeting enterprise

# Result:
# - Multi-day research project integration
# - Comprehensive market and regulatory analysis
# - Risk assessment and mitigation strategies
# - Investor-ready business model validation
```

### Multi-Canvas Portfolio
```
/command canvas-compare --portfolio --projects "app-1,app-2,app-3"

# Result:
# - Cross-canvas strategic insights
# - Portfolio optimization recommendations
# - Resource allocation guidance
# - Market opportunity prioritization
```

## Getting Help

### Documentation
- [Architecture Guide](docs/ARCHITECTURE.md) - Detailed system design
- [User Guide](docs/USER_GUIDE.md) - Step-by-step workflows
- [API Reference](docs/API.md) - Complete command documentation
- [Integration Guide](docs/INTEGRATION.md) - Deep-research patterns
- [Best Practices](docs/BEST_PRACTICES.md) - Methodology optimization

### Community & Support
- Framework discussions in [claude-projects/discussions](https://github.com/claude-projects/framework/discussions)
- Domain-specific questions: Tag with `lean-canvas`
- Integration questions: Tag with `lean-canvas + deep-research`

### Quick Links
- [Deep Research Domain](../deep-research/) - Research integration patterns
- [Framework Documentation](../../docs/) - Core framework concepts
- [Example Projects](examples/) - Complete canvas examples

---

<div align="center">

**Ready to transform your business ideas into validated models?**

[Create Your First Canvas](#quick-start) • [Explore Examples](examples/) • [Read Architecture](docs/ARCHITECTURE.md)

*Lean Canvas Domain - Systematic business model development with AI-enhanced research*

</div>