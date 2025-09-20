# Research-to-Presentation Workflow Mapping

## Workflow Architecture

### 1. Research Consolidation Pipeline

```mermaid
graph LR
    A[Research Outputs] --> B[Consolidation]
    B --> C[Presentation Trigger]
    C --> D[Template Detection]
    D --> E[Slide Consultant]
    E --> F[PowerPoint Generation]
    F --> G[Delivery to 99-artifacts]
```

### 2. Consolidation Sources

#### Primary Research Artifacts (What to Consolidate)
- **Research Reports** (`05-reports/*.md`): Final research deliverables
- **Validated Claims** (`03-validate/*.md`): Fact-checked findings
- **Iteration Insights** (`04-iterate/*.md`): Refined conclusions
- **Knowledge Base** (`99-research/knowledge-base.md`): Accumulated knowledge
- **Citations** (`99-research/citations.json`): Supporting evidence

#### Consolidation Triggers
- **Reports Complete**: When reports directory populated
- **Sprint Closedown**: During sprint finalization
- **Manual Request**: User-initiated consolidation
- **Multi-Sprint**: Consolidate across multiple sprints

## Data Consolidation Architecture

### 1. Input Sources for Consolidation
```yaml
Primary Reports:
  - location: {sprint}/05-reports/
  - consolidate:
    - executive-summary.md
    - detailed-findings.md
    - recommendations.md
    - market-analysis.md

Validated Content:
  - location: {sprint}/03-validate/
  - consolidate:
    - validated-claims.json
    - confidence-scores.md

Iteration Refinements:
  - location: {sprint}/04-iterate/
  - consolidate:
    - refined-questions.md
    - iteration-insights.md

Evidence & Support:
  - location: {sprint}/99-research/
  - consolidate:
    - citations.json
    - knowledge-base.md
    - evidence-map.md

Project Context:
  - location: {project}/00-pm/
  - include:
    - *.pptx (templates)
    - project-brief.md
```

### 2. Consolidation & Transformation Pipeline

```
Multiple Reports → Consolidation → Pyramid Structuring → MECE Validation → Slide Generation
```

#### Stage 1: Multi-Source Consolidation
- **Aggregate Reports**: Combine all reports from `05-reports/`
- **Extract Key Themes**: Identify common findings across reports
- **Merge Evidence**: Consolidate citations and supporting data
- **Prioritize Insights**: Rank by confidence scores from validation
- **Cross-Sprint Integration**: Include relevant prior sprint findings

#### Stage 2: Pyramid Construction from Consolidation
- **Main Message Synthesis**: Derive overarching conclusion from all reports
- **Theme Clustering**: Group related findings into 2-4 major themes
- **Evidence Mapping**: Link consolidated evidence to each theme
- **Methodology Selection**: Choose pattern based on consolidated content
  - SCR: For problem-solution narratives
  - PSB: For benefit-focused presentations
  - CCR: For comparative analyses

#### Stage 3: MECE Compliance
- Validate mutual exclusivity of consolidated themes
- Ensure comprehensive coverage of research scope
- Score pyramid structure (70+ required)
- Adjust consolidation if needed for compliance

#### Stage 4: Executive Presentation Generation
- Create executive summary slide from main message
- Generate theme slides from consolidated points
- Include evidence appendix from citations
- Apply detected/specified template

## Integration Points

### 1. Hook Integration
```bash
# post-research-synthesis-complete.sh
#!/bin/bash

# Detect synthesis completion
if [[ -f "03-synthesis/synthesis-report.md" ]]; then
  # Find template
  TEMPLATE=$(find_template "$PROJECT_DIR")
  
  # Create presentation request
  create_presentation_request \
    --synthesis "03-synthesis/synthesis-report.md" \
    --template "$TEMPLATE" \
    --output "99-artifacts/presentation.pptx"
fi
```

### 2. Command Integration
```yaml
name: create-presentation
description: Generate management presentation from research
arguments:
  - synthesis_path: Path to synthesis report
  - template: Optional template override
  - output: Delivery location
action: |
  Invoke framework-slide-consultant with:
  - Research artifacts
  - Template path
  - Pyramid requirements
```

### 3. Message Bus Integration
```json
{
  "request_type": "presentation_generation",
  "source_domain": "deep-research",
  "target_domain": "framework",
  "payload": {
    "synthesis_path": "/projects/deep-research/{project}/03-synthesis/",
    "template_preference": "auto-detect",
    "delivery_path": "/projects/deep-research/{project}/99-artifacts/"
  }
}
```

## Quality Gates

### Pre-Generation Validation
1. Synthesis report exists and is complete
2. Evidence/citations are available
3. Template is accessible
4. Output directory is writable

### Pyramid Compliance
1. Single main message identified
2. 2-4 supporting points structured
3. MECE score >= 70
4. Evidence mapped to points

### Post-Generation Verification
1. PowerPoint file created successfully
2. File format validated (.pptx)
3. Slide count appropriate (5-15 typical)
4. Delivery confirmed to target location

## Error Recovery

### Fallback Strategies
- Missing synthesis: Use available research artifacts
- No template: Use framework default
- API failure: Retry with exponential backoff
- Low MECE score: Interactive improvement session

## Success Metrics
- Automatic trigger success rate > 90%
- Average generation time < 60 seconds
- MECE compliance score average > 80
- User satisfaction with pyramid structure > 4/5