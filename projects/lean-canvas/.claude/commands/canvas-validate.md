---
name: canvas-validate
description: Validate canvas hypotheses with optional research integration
agent: lean-canvas-validator
parameters:
  - validation_type: problem|solution|market|customer (optional)
  - with_research: boolean (default: false)
  - research_depth: light|standard|deep (default: light)
usage: "/canvas-validate [validation-type] [--with-research] [--research-depth=light|standard|deep]"
---

# Canvas Validate Command

## Purpose
Comprehensive canvas validation and testing workflow with optional deep-research integration.

## Usage
```bash
/canvas-validate
/canvas-validate problem --with-research
/canvas-validate solution --research-depth=standard
/canvas-validate market --with-research --research-depth=deep
```

## Parameters
- **validation_type** (optional): Focus area for validation
  - `problem`: Validate problem-solution fit
  - `solution`: Test solution effectiveness
  - `market`: Validate market assumptions
  - `customer`: Test customer segment hypotheses
- **with_research**: Enable deep-research integration
- **research_depth**: Level of research rigor when research enabled

## Workflow
1. Design validation experiments based on canvas hypotheses
2. Create customer interview guides and testing frameworks
3. Set up metrics tracking and success criteria
4. Execute validation with optional deep-research backing
5. Generate validation reports with actionable insights
6. Provide evidence-based recommendations

## Validation Framework
- **Build-Measure-Learn**: Systematic hypothesis testing
- **Customer Development**: Structured interview processes
- **Evidence Collection**: Quantitative and qualitative metrics
- **Statistical Rigor**: Proper sample sizes and validation thresholds

## Research Integration
- **Light Research**: Basic market validation using WebSearch
- **Standard Research**: Enhanced validation with targeted deep-research
- **Deep Research**: Comprehensive market analysis with evidence chains

## Integration
- **Agent**: lean-canvas-validator designs and executes validation
- **Research Delegation**: Integrates with deep-research agents when enabled
- **Evidence-Based**: Provides quantifiable validation results