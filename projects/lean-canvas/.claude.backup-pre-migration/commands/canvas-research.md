---
name: canvas-research
description: Deep research for specific canvas segments
agent: lean-canvas-researcher
parameters:
  - segment: market|customer|competitive|problem|solution (required)
  - depth: light|standard|deep (default: standard)
usage: "/canvas-research [segment] [--depth=light|standard|deep]"
---

# Canvas Research Command

## Purpose
Dedicated research workflow for specific canvas segments with configurable depth.

## Usage
```bash
/canvas-research market --depth=standard
/canvas-research customer --depth=deep
/canvas-research competitive --depth=light
/canvas-research problem
/canvas-research solution --depth=deep
```

## Parameters
- **segment** (required): Canvas segment to research
  - `market`: Market size, trends, and opportunities
  - `customer`: Customer segments, personas, and insights
  - `competitive`: Competitive landscape and positioning
  - `problem`: Problem validation and evidence
  - `solution`: Solution effectiveness and alternatives
- **depth**: Research rigor level
  - `light`: WebSearch and basic validation (fast)
  - `standard`: Enhanced research with targeted deep validation
  - `deep`: Full deep-research project with comprehensive analysis

## Workflow
1. Target specific canvas segment for focused research
2. Configure research depth based on requirements
3. Delegate to deep-research agents for comprehensive analysis
4. Synthesize research findings for canvas integration
5. Generate evidence-based recommendations
6. Update canvas with research-backed insights

## Research Deliverables
- **Market Research**: Size, growth, trends, opportunities
- **Customer Research**: Segments, personas, journey mapping
- **Competitive Analysis**: Landscape, positioning, gaps
- **Problem Validation**: Evidence, urgency, alternatives
- **Solution Research**: Effectiveness, alternatives, feasibility

## Research Integration
- **Light Mode**: 30-60 minutes, WebSearch-based
- **Standard Mode**: 2-4 hours, selective deep-research delegation
- **Deep Mode**: Multi-day research projects with full validation

## Integration
- **Agent**: lean-canvas-researcher orchestrates research workflow
- **Deep-Research Delegation**: Integrates with deep-research domain agents
- **Canvas Integration**: Results formatted for direct canvas updates