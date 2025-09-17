---
name: research-synthesize
description: "Generate comprehensive research synthesis from hierarchical knowledge base with professional reporting standards"
category: deep-research
---

# Research Synthesis Command

Generates comprehensive research synthesis and professional reports from hierarchical knowledge base with advanced narrative construction and insight generation.

## Parameters

- **knowledge_base_path** (required): Path to hierarchical knowledge base directory
- **synthesis_type** (optional, default: comprehensive): Type of synthesis output (executive, comprehensive, academic, technical, narrative)
- **audience_level** (optional, default: professional): Target audience complexity (general, professional, academic, expert)
- **output_format** (optional, default: markdown): Output format specification (markdown, latex, docx, html, pdf)

## Orchestration Workflow

### Phase: Final Synthesis and Reporting
**Workflow**: Progressive synthesis development with quality refinement

### Synthesis Development Steps

**1. Knowledge Structure Analysis** - summary-synthesizer agent
- **Task**: Analyze knowledge base structure, relationships, and evidence integration
- **Input**: Complete hierarchical knowledge base with bidirectional links
- **Output**: `synthesis/structure-analysis.md`
- **Analysis**:
  - Knowledge hierarchy mapping and relationship strength assessment
  - Evidence distribution and integration quality evaluation
  - Key concept identification and centrality analysis
  - Gap assessment and coverage evaluation

**2. Narrative Synthesis Generation** - summary-synthesizer agent
- **Task**: Generate comprehensive narrative synthesis based on knowledge hierarchy and evidence
- **Input**: Structure analysis and hierarchical knowledge base
- **Output**: `synthesis/{synthesis_type}-synthesis.md`
- **Process**:
  - Evidence-based argument construction
  - Logical flow development from research questions to conclusions
  - Multi-source integration with conflict resolution
  - Professional narrative development with clear reasoning chains

**3. Citation Integration and Validation** - citation-manager agent
- **Task**: Integrate comprehensive citations into synthesis with academic standards
- **Input**: Narrative synthesis and master bibliography
- **Output**: `synthesis/cited-synthesis.md`
- **Standards**:
  - Complete source attribution for all claims and evidence
  - Consistent citation formatting throughout narrative
  - Cross-reference validation between claims and sources
  - Bibliography integration with accurate page references

## Synthesis Types and Standards

### Executive Synthesis
- **Audience**: Senior decision makers and stakeholders  
- **Length**: 3-5 pages maximum with executive summary
- **Focus**: Key findings, implications, and actionable recommendations
- **Structure**: Executive summary, key findings, strategic implications, next steps

### Comprehensive Synthesis  
- **Audience**: Professional researchers and domain experts
- **Length**: 15-25 pages with detailed analysis
- **Focus**: Complete research coverage with evidence integration
- **Structure**: Introduction, methodology, findings, discussion, conclusions, recommendations

### Academic Synthesis
- **Audience**: Academic researchers and peer reviewers
- **Length**: 20-40 pages with rigorous academic standards
- **Focus**: Scholarly contribution with comprehensive literature integration
- **Structure**: Abstract, introduction, literature review, analysis, discussion, conclusion, future research

### Technical Synthesis
- **Audience**: Technical specialists and implementers
- **Length**: 10-20 pages with implementation focus
- **Focus**: Technical findings, specifications, and implementation guidance
- **Structure**: Technical summary, requirements, specifications, implementation, validation

### Narrative Synthesis
- **Audience**: General professional and educated public
- **Length**: 8-15 pages with accessible presentation
- **Focus**: Story-driven presentation of research insights
- **Structure**: Compelling narrative with evidence integration and clear conclusions

## Quality Standards and Validation

### Content Quality Requirements
- **Evidence Integration**: All major claims supported by validated sources
- **Logical Consistency**: Clear reasoning chains from evidence to conclusions  
- **Completeness**: Comprehensive coverage of research objectives and questions
- **Accuracy**: Factual accuracy verified through validation workflow
- **Objectivity**: Balanced presentation with bias acknowledgment and mitigation

### Professional Standards Compliance
- **Citation Accuracy**: Complete and accurate source attribution
- **Academic Rigor**: Appropriate methodology and evidence standards
- **Professional Presentation**: Clear, well-structured, and professionally formatted
- **Ethical Standards**: Proper attribution, bias disclosure, and limitation acknowledgment

### Synthesis Quality Metrics
- **Completeness Threshold**: Minimum 90% coverage of key research objectives
- **Evidence Density**: Adequate source support for all significant claims
- **Citation Accuracy**: 100% accurate source attribution and accessibility
- **Logical Coherence**: Clear reasoning chains and argument structure
- **Professional Quality**: Meets publication and professional reporting standards

## Advanced Synthesis Features

### Multi-Source Integration
- **Conflict Resolution**: Systematic handling of contradictory evidence
- **Source Weighting**: Evidence prioritization based on credibility and relevance
- **Synthesis Triangulation**: Multi-source validation of key findings
- **Gap Acknowledgment**: Clear identification of evidence limitations and gaps

### Insight Generation
- **Pattern Recognition**: Identification of trends and patterns across evidence
- **Implication Analysis**: Systematic analysis of findings implications
- **Future Research**: Identification of research gaps and next steps
- **Strategic Recommendations**: Actionable recommendations based on evidence

### Narrative Construction
- **Compelling Presentation**: Engaging and accessible research presentation
- **Logical Flow**: Clear progression from questions through evidence to conclusions
- **Audience Adaptation**: Appropriate complexity and presentation for target audience
- **Visual Integration**: Effective use of charts, graphs, and visual elements where appropriate

## Output Format Specifications

### Markdown (Default)
- **Features**: Cross-platform compatibility, version control friendly
- **Integration**: Native Obsidian support with bidirectional linking
- **Export**: Easy conversion to other formats via Pandoc or similar tools

### LaTeX  
- **Features**: Professional academic formatting with precise typography
- **Integration**: Bibliography management and cross-referencing
- **Output**: High-quality PDF generation for publication

### HTML
- **Features**: Web-based presentation with interactive elements
- **Integration**: Online sharing and collaboration capabilities
- **Accessibility**: Screen reader compatibility and responsive design

## Integration and Validation

### Quality Gates
- **Synthesis Completeness**: Comprehensive coverage validation (90%+ threshold)
- **Citation Integration**: Complete and accurate source attribution
- **Evidence Support**: All claims properly supported with validated sources
- **Professional Standards**: Meets target audience and format requirements
- **Logical Consistency**: Clear reasoning and argument structure validation

### Workflow Integration
- **Knowledge Base**: Direct integration with hierarchical knowledge structures
- **Citation System**: Seamless integration with professional citation management
- **Evidence Validation**: Built on verified and fact-checked research foundation
- **Quality Assurance**: Multi-level validation and review processes

## Performance Standards

- **Research Coverage**: Complete coverage of initial research objectives and questions
- **Evidence Integration**: Professional-quality synthesis of validated research evidence
- **Citation Accuracy**: 100% accurate source attribution and bibliography integration
- **Professional Quality**: Meets publication and professional reporting standards
- **Audience Appropriateness**: Content and presentation appropriate for target audience
- **Actionable Insights**: Clear findings, implications, and recommendations for next steps