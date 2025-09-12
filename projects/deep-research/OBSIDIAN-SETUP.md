# Obsidian Setup Guide for Deep Research
**Complete configuration guide for optimizing Obsidian as a professional research platform**

## Overview

This guide transforms Obsidian into a sophisticated research environment optimized for the PSVI methodology. You'll configure advanced knowledge management features, research-specific templates, and visual analytics that support systematic research workflows.

## Required Plugins Installation

### Core Research Plugins

Install these plugins to unlock the full deep research capabilities:

#### 1. Essential Knowledge Management
```
Dataview - Dynamic content queries and live indexes
Canvas - Visual concept mapping and research flows
Templater - Advanced template automation with dynamic content
Advanced Tables - Research data organization and citation management
Graph Analysis - Knowledge network metrics and cluster identification
```

#### 2. Research Enhancement
```
Tag Wrangler - Hierarchical tag organization and bulk operations
Smart Connections - AI-powered note relationship suggestions
Excalidraw - Research diagrams and visual documentation
Spaced Repetition - Knowledge consolidation and review scheduling
Citation - Academic citation management and bibliography formatting
```

#### 3. Workflow Optimization
```
Workspaces - Research session management and layout switching
Quick Switcher++ - Enhanced navigation and search capabilities
Note Refactor - Content reorganization and extraction tools
Outliner - Hierarchical content organization and manipulation
Auto Link Title - Automatic web link title extraction
```

### Installation Process

1. **Open Obsidian Settings**: `Cmd/Ctrl + ,`
2. **Navigate to Community Plugins**: Settings → Community plugins
3. **Turn off Safe Mode**: Allow community plugin installation
4. **Browse and Install**: Search for each plugin and install
5. **Enable Plugins**: Activate all installed plugins

## Plugin Configuration

### Dataview Configuration

Critical for research data aggregation and live content queries.

**Settings Path**: Settings → Dataview

```json
{
  "enableDataviewJs": true,
  "enableInlineDataview": true,
  "enableInlineDataviewJs": true,
  "prettyRenderInlineFields": true,
  "renderNullAs": "—",
  "taskCompletionTracking": true,
  "taskCompletionUseEmojiShorthand": false,
  "taskCompletionText": "completion",
  "taskCompletionDateFormat": "yyyy-MM-dd"
}
```

**Key Features Enabled:**
- Live content queries from research notes
- Automatic research phase aggregation
- Citation and source tracking
- Progress monitoring across projects

### Graph View Optimization

Configure the knowledge graph for research-specific visualization.

**Settings Path**: Settings → Graph view

```json
{
  "showTags": true,
  "showAttachments": false,
  "hideUnresolved": false,
  "showOrphans": false,
  "colorGroups": [
    {
      "query": "path:\"01-plan\"",
      "color": {"a": 1, "rgb": 3394815}
    },
    {
      "query": "path:\"02-search\"", 
      "color": {"a": 1, "rgb": 5431473}
    },
    {
      "query": "path:\"03-validate\"",
      "color": {"a": 1, "rgb": 14725458}
    },
    {
      "query": "path:\"04-iterate\"",
      "color": {"a": 1, "rgb": 11657298}
    }
  ],
  "centerStrength": 0.3,
  "repelStrength": 15,
  "linkStrength": 0.7,
  "linkDistance": 200
}
```

**Visual Research Benefits:**
- PSVI phase color coding for easy navigation
- Research relationship visualization
- Knowledge cluster identification
- Citation network analysis

### Canvas Setup

Essential for visual research planning and concept mapping.

**Settings Path**: Settings → Canvas

- **Auto-save**: Enabled (saves work every 30 seconds)
- **Zoom to fit**: Enabled (optimizes view on open)
- **Snap to grid**: Enabled (maintains visual organization)

**Canvas Research Templates:**
Create these canvas templates in `.obsidian/canvas-templates/`:

1. **Research Flow Canvas**: Visual PSVI workflow tracking
2. **Concept Map Canvas**: Hierarchical knowledge visualization  
3. **Timeline Canvas**: Research chronology and milestone tracking
4. **Synthesis Canvas**: Evidence integration and argument construction

## Research Template System

### Template Directory Structure

Create this structure in `.obsidian/templates/deep-research/`:

```
.obsidian/templates/deep-research/
├── research-question.md          # Primary research question template
├── source-analysis.md            # Source evaluation and credibility assessment
├── knowledge-synthesis.md        # Knowledge integration and synthesis
├── fact-check-report.md          # Claim verification documentation
├── citation-entry.md             # Individual citation management
├── research-meeting.md           # Stakeholder meeting documentation
├── methodology-note.md           # Research methodology documentation
└── progress-tracker.md           # Research progress monitoring
```

### Core Research Templates

#### 1. Research Question Template
**File**: `.obsidian/templates/deep-research/research-question.md`

```markdown
# {{title}}

## Metadata
- **Research Phase**: #phase/{{phase}}
- **Date Created**: {{date:YYYY-MM-DD}}
- **Researcher**: {{researcher}}
- **Status**: #status/active
- **Priority**: #priority/{{priority}}
- **Domain**: #domain/{{domain}}

## Research Question
> {{question}}

## Context & Background
**Problem Statement**: {{problem}}
**Research Motivation**: {{motivation}}
**Scope Boundaries**: {{scope}}
**Success Criteria**: {{criteria}}

## Question Decomposition
### Primary Dimensions
1. **{{dimension_1}}**: {{description_1}}
2. **{{dimension_2}}**: {{description_2}}  
3. **{{dimension_3}}**: {{description_3}}

### Search Strategy
- **Keywords**: {{keywords}}
- **Source Types**: {{source_types}}
- **Time Frame**: {{timeframe}}
- **Geographic Scope**: {{geography}}

## Related Research
```dataview
TABLE phase, status, priority
FROM #research AND [[{{title}}]]
WHERE file.name != this.file.name
SORT priority DESC, date DESC
```

## Stakeholders
- **Primary**: {{primary_stakeholders}}
- **Secondary**: {{secondary_stakeholders}}
- **Reviewers**: {{reviewers}}

## Progress Tracking
- [ ] Research scope defined
- [ ] Question decomposition complete
- [ ] Search strategy developed
- [ ] Sources identified and evaluated
- [ ] Claims extracted and verified
- [ ] Knowledge synthesis complete

## Links & References
**Parent Topic**: [[{{parent}}]]
**Sub-questions**: 
- [[{{sub_1}}]]
- [[{{sub_2}}]]

**Related Concepts**: {{cursor}}

## Research Notes
<!-- Use this section for ongoing research observations -->

```

#### 2. Source Analysis Template
**File**: `.obsidian/templates/deep-research/source-analysis.md`

```markdown
# Source Analysis: {{title}}

## Metadata
- **Source Type**: #source/{{type}}
- **Date Accessed**: {{date:YYYY-MM-DD}}
- **Credibility Score**: {{credibility}}/10
- **Research Phase**: #phase/{{phase}}
- **Status**: #status/{{status}}

## Source Information
**Title**: {{source_title}}
**Author(s)**: {{author}}
**Publication**: {{publication}}
**Publication Date**: {{pub_date}}
**URL/DOI**: {{url}}
**Access Date**: {{date:YYYY-MM-DD}}

## Credibility Assessment

### Authority (Score: {{authority_score}}/10)
- **Author Expertise**: {{author_expertise}}
- **Institutional Affiliation**: {{institution}}
- **Publication Reputation**: {{pub_reputation}}
- **Peer Review Status**: {{peer_review}}

### Accuracy (Score: {{accuracy_score}}/10)
- **Fact-Check Status**: {{fact_check}}
- **Source Citations**: {{citations}}
- **Cross-Verification**: {{verification}}
- **Data Quality**: {{data_quality}}

### Currency (Score: {{currency_score}}/10)
- **Publication Recency**: {{recency}}
- **Last Update**: {{last_update}}
- **Temporal Relevance**: {{relevance}}

### Purpose & Bias (Score: {{purpose_score}}/10)
- **Publication Intent**: {{intent}}
- **Potential Bias**: {{bias}}
- **Funding Source**: {{funding}}
- **Commercial Interest**: {{commercial}}

## Content Analysis

### Key Claims
```dataview
TABLE claim, verification_status, confidence
FROM "03-validate/fact-checks"
WHERE source = "{{title}}"
SORT confidence DESC
```

### Supporting Evidence
1. **Evidence 1**: {{evidence_1}}
   - **Type**: {{evidence_type_1}}
   - **Quality**: {{evidence_quality_1}}

2. **Evidence 2**: {{evidence_2}}
   - **Type**: {{evidence_type_2}}
   - **Quality**: {{evidence_quality_2}}

### Methodology
**Research Method**: {{method}}
**Sample Size**: {{sample}}
**Data Collection**: {{collection}}
**Analysis Approach**: {{analysis}}

## Research Integration

### Related Questions
```dataview
LIST FROM #research 
WHERE contains(sources, "{{title}}")
```

### Citation Relationships
**Cites**: {{cites}}
**Cited By**: {{cited_by}}

### Synthesis Integration
**Knowledge Maps**: [[{{synthesis_note}}]]
**Argument Support**: {{argument_support}}
**Contradiction Notes**: {{contradictions}}

## Academic Citation

### APA Format
> {{citation_apa}}

### MLA Format  
> {{citation_mla}}

### Chicago Format
> {{citation_chicago}}

## Notes
{{cursor}}
```

#### 3. Knowledge Synthesis Template
**File**: `.obsidian/templates/deep-research/knowledge-synthesis.md`

```markdown
# Knowledge Synthesis: {{title}}

## Metadata
- **Synthesis Type**: #synthesis/{{type}}
- **Date Created**: {{date:YYYY-MM-DD}}
- **Research Domain**: #domain/{{domain}}
- **Phase**: #phase/iterate
- **Status**: #status/{{status}}
- **Confidence Level**: {{confidence}}/10

## Research Foundation
**Primary Question**: [[{{research_question}}]]
**Knowledge Scope**: {{scope}}
**Synthesis Period**: {{start_date}} - {{end_date}}

## Source Portfolio
```dataview
TABLE credibility, type, date
FROM #source
WHERE contains(synthesis, "{{title}}")
SORT credibility DESC, date DESC
```

## Key Findings

### Primary Findings
1. **Finding 1**: {{finding_1}}
   - **Confidence**: {{confidence_1}}/10
   - **Supporting Sources**: {{sources_1}}
   - **Evidence Strength**: {{evidence_1}}

2. **Finding 2**: {{finding_2}}
   - **Confidence**: {{confidence_2}}/10
   - **Supporting Sources**: {{sources_2}}
   - **Evidence Strength**: {{evidence_2}}

### Secondary Findings
- **{{secondary_1}}**: {{evidence_secondary_1}}
- **{{secondary_2}}**: {{evidence_secondary_2}}

## Evidence Base

### High-Confidence Claims (8-10/10)
```dataview
TABLE claim, confidence, sources
FROM "03-validate/fact-checks"
WHERE synthesis = "{{title}}" AND confidence >= 8
SORT confidence DESC
```

### Medium-Confidence Claims (5-7/10)
```dataview
TABLE claim, confidence, sources, notes
FROM "03-validate/fact-checks"  
WHERE synthesis = "{{title}}" AND confidence >= 5 AND confidence < 8
SORT confidence DESC
```

### Areas Requiring Further Investigation
```dataview
LIST FROM "04-iterate/gap-analysis"
WHERE related_synthesis = "{{title}}"
```

## Knowledge Relationships

### Conceptual Network
```dataview
GRAPH from [[{{title}}]]
```

### Bidirectional Links
**Supports**: {{supports}}
**Supported By**: {{supported_by}}
**Contradicts**: {{contradicts}}
**Related To**: {{related}}

## Synthesis Development

### Thematic Organization
#### Theme 1: {{theme_1}}
{{theme_1_synthesis}}

#### Theme 2: {{theme_2}}  
{{theme_2_synthesis}}

#### Theme 3: {{theme_3}}
{{theme_3_synthesis}}

### Integration Insights
**Cross-Theme Patterns**: {{patterns}}
**Unexpected Connections**: {{connections}}
**Methodological Insights**: {{methodology_insights}}

## Quality Assessment

### Synthesis Quality Metrics
- **Source Diversity**: {{diversity}}/10
- **Evidence Strength**: {{evidence}}/10
- **Logical Coherence**: {{coherence}}/10
- **Completeness**: {{completeness}}/10

### Limitations & Caveats
**Methodological Limitations**: {{limitations}}
**Temporal Constraints**: {{time_constraints}}
**Scope Boundaries**: {{scope_limits}}
**Bias Considerations**: {{bias}}

## Knowledge Gaps

### Identified Gaps
1. **Gap 1**: {{gap_1}}
   - **Priority**: {{gap_priority_1}}
   - **Research Approach**: {{gap_approach_1}}

2. **Gap 2**: {{gap_2}}
   - **Priority**: {{gap_priority_2}}
   - **Research Approach**: {{gap_approach_2}}

### Future Research Recommendations
- **Short Term**: {{short_term}}
- **Long Term**: {{long_term}}
- **Methodological Improvements**: {{methodology}}

## Executive Summary
{{executive_summary}}

## Detailed Narrative
{{detailed_narrative}}

{{cursor}}
```

## CSS Styling for Research

### Research-Specific Visual Enhancements

**File**: `.obsidian/snippets/deep-research.css`

```css
/* PSVI Phase Color Coding */
.tag[href="#phase/plan"] { 
    background: linear-gradient(135deg, #3498db, #2980b9);
    color: white;
    border-radius: 4px;
    padding: 2px 6px;
}

.tag[href="#phase/search"] { 
    background: linear-gradient(135deg, #e74c3c, #c0392b);
    color: white;
    border-radius: 4px;
    padding: 2px 6px;
}

.tag[href="#phase/validate"] { 
    background: linear-gradient(135deg, #f39c12, #d68910);
    color: white;
    border-radius: 4px;
    padding: 2px 6px;
}

.tag[href="#phase/iterate"] { 
    background: linear-gradient(135deg, #27ae60, #229954);
    color: white;
    border-radius: 4px;
    padding: 2px 6px;
}

/* Credibility Score Styling */
.credibility-high { 
    border-left: 4px solid #27ae60;
    background-color: #d5f4e6;
    padding: 10px;
    margin: 10px 0;
}

.credibility-medium { 
    border-left: 4px solid #f39c12;
    background-color: #fef9e7;
    padding: 10px;
    margin: 10px 0;
}

.credibility-low { 
    border-left: 4px solid #e74c3c;
    background-color: #fdedec;
    padding: 10px;
    margin: 10px 0;
}

/* Research Status Indicators */
.tag[href="#status/active"] { 
    background-color: #2ecc71;
    color: white;
    animation: pulse 2s infinite;
}

.tag[href="#status/pending"] { 
    background-color: #f1c40f;
    color: #2c3e50;
}

.tag[href="#status/complete"] { 
    background-color: #95a5a6;
    color: white;
}

/* Citation Block Styling */
.citation-block {
    background: linear-gradient(145deg, #f8f9fa, #e9ecef);
    border-left: 4px solid #6c757d;
    border-radius: 0 4px 4px 0;
    padding: 15px;
    margin: 15px 0;
    font-family: 'Georgia', serif;
    font-style: italic;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

/* Progressive Summarization */
.highlight-layer-1 { 
    background: linear-gradient(120deg, #fff3cd, #ffeeba);
    padding: 1px 3px;
    border-radius: 2px;
}

.highlight-layer-2 { 
    background: linear-gradient(120deg, #d4edda, #c3e6cb);
    padding: 1px 3px;
    border-radius: 2px;
    font-weight: 500;
}

.highlight-layer-3 { 
    background: linear-gradient(120deg, #cce5ff, #b3d9ff);
    padding: 2px 4px;
    border-radius: 3px;
    font-weight: 600;
}

/* Knowledge Graph Enhancements */
.graph-view.color-fill-highlight { 
    opacity: 0.8;
}

.graph-view.color-line-highlight { 
    opacity: 1;
    stroke-width: 3px;
}

/* Research Priority Styling */
.tag[href="#priority/high"] {
    background-color: #e74c3c;
    color: white;
    font-weight: bold;
}

.tag[href="#priority/medium"] {
    background-color: #f39c12;
    color: white;
}

.tag[href="#priority/low"] {
    background-color: #95a5a6;
    color: white;
}

/* Source Type Differentiation */
.tag[href="#source/primary"] {
    background-color: #3498db;
    color: white;
}

.tag[href="#source/secondary"] {
    background-color: #9b59b6;
    color: white;
}

.tag[href="#source/tertiary"] {
    background-color: #34495e;
    color: white;
}

/* Animation for Active Research */
@keyframes pulse {
    0% { opacity: 1; }
    50% { opacity: 0.7; }
    100% { opacity: 1; }
}

/* Dataview Table Enhancements */
.dataview.table-view-table {
    border-collapse: separate;
    border-spacing: 0;
    border: 1px solid #ddd;
    border-radius: 8px;
    overflow: hidden;
}

.dataview.table-view-table th {
    background: linear-gradient(135deg, #34495e, #2c3e50);
    color: white;
    padding: 12px;
    text-align: left;
}

.dataview.table-view-table td {
    padding: 10px 12px;
    border-top: 1px solid #eee;
}

.dataview.table-view-table tr:hover {
    background-color: #f8f9fa;
}
```

## Workspace Configuration

### Research Workspace Layout

Create optimized workspace layouts for different research phases:

**File**: `.obsidian/workspaces/deep-research.json`

```json
{
  "main": {
    "id": "research-main-workspace",
    "type": "split",
    "children": [
      {
        "id": "research-editor-pane",
        "type": "tabs",
        "children": [
          {
            "id": "active-research-tab",
            "type": "leaf",
            "state": {
              "type": "markdown",
              "state": {
                "file": "01-plan/research-scope.md",
                "mode": "source"
              }
            }
          }
        ]
      }
    ],
    "direction": "vertical"
  },
  "left": {
    "id": "left-research-sidebar",
    "type": "split",
    "children": [
      {
        "id": "navigation-tools",
        "type": "tabs",
        "children": [
          {
            "id": "file-explorer-research",
            "type": "leaf",
            "state": {
              "type": "file-explorer",
              "state": {}
            }
          },
          {
            "id": "tag-navigator",
            "type": "leaf",
            "state": {
              "type": "tag",
              "state": {
                "sortOrder": "frequency",
                "useHierarchy": true
              }
            }
          },
          {
            "id": "research-search",
            "type": "leaf",
            "state": {
              "type": "search",
              "state": {
                "query": "",
                "matchingCase": false,
                "explainSearch": false,
                "collapseAll": false,
                "extraContext": false,
                "sortOrder": "alphabetical"
              }
            }
          }
        ]
      }
    ],
    "direction": "horizontal",
    "width": 320
  },
  "right": {
    "id": "right-research-sidebar",
    "type": "split",
    "children": [
      {
        "id": "research-analysis-tools",
        "type": "tabs",
        "children": [
          {
            "id": "knowledge-graph",
            "type": "leaf",
            "state": {
              "type": "graph",
              "state": {}
            }
          },
          {
            "id": "research-outline",
            "type": "leaf",
            "state": {
              "type": "outline",
              "state": {}
            }
          },
          {
            "id": "backlinks-panel",
            "type": "leaf",
            "state": {
              "type": "backlink",
              "state": {
                "collapseAll": false,
                "extraContext": true,
                "sortOrder": "alphabetical",
                "showSearch": false,
                "backlinkCollapsed": false,
                "unlinkedCollapsed": false
              }
            }
          },
          {
            "id": "calendar-view",
            "type": "leaf",
            "state": {
              "type": "calendar",
              "state": {}
            }
          }
        ]
      }
    ],
    "direction": "horizontal",
    "width": 400
  }
}
```

## Hotkey Configuration

### Research-Optimized Keyboard Shortcuts

**Settings Path**: Settings → Hotkeys

```json
{
  "templater-obsidian:create-new-research-question": "Ctrl+Shift+Q",
  "templater-obsidian:create-source-analysis": "Ctrl+Shift+S",
  "templater-obsidian:create-knowledge-synthesis": "Ctrl+Shift+K",
  "templater-obsidian:create-fact-check-report": "Ctrl+Shift+F",
  "graph:open": "Ctrl+G",
  "graph:open-local": "Ctrl+Shift+G",
  "switcher:open": "Ctrl+O",
  "tag-pane:open": "Ctrl+Shift+T",
  "canvas:create-new-canvas": "Ctrl+Shift+C",
  "dataview:refresh-views": "Ctrl+Shift+R",
  "workspace:load-workspace": "Ctrl+Shift+W",
  "search:open": "Ctrl+Shift+/",
  "outline:open": "Ctrl+Shift+O",
  "backlinks:open": "Ctrl+Shift+B"
}
```

## Advanced Features Setup

### Dataview Queries for Research Analytics

Create these query files in a `queries/` folder:

#### Research Progress Dashboard
**File**: `queries/research-progress.md`

```markdown
# Research Progress Dashboard

## Active Research Projects
```dataview
TABLE status, priority, date
FROM #research AND #status/active
SORT priority DESC, date DESC
```

## Phase Distribution
```dataview  
TABLE count(rows) as "Count"
FROM #research
GROUP BY phase
SORT count DESC
```

## High-Priority Items Needing Attention
```dataview
TABLE file.name as "Research Item", status, phase
FROM #research AND #priority/high
WHERE status != "complete"
SORT date DESC
```

## Source Credibility Overview
```dataview
TABLE avg(credibility) as "Avg Credibility", count(rows) as "Source Count"  
FROM #source
GROUP BY type
SORT avg(credibility) DESC
```

## Recently Updated Research
```dataview
LIST
FROM #research
SORT file.mtime DESC
LIMIT 10
```
```

#### Citation Analytics
**File**: `queries/citation-analytics.md`

```markdown
# Citation Analytics Dashboard

## Sources by Credibility
```dataview
TABLE author, publication, credibility, type
FROM #source
SORT credibility DESC
```

## Citation Distribution by Phase
```dataview
TABLE count(rows) as "Citations"
FROM #source  
GROUP BY phase
```

## Most Referenced Sources
```dataview
TABLE count(file.inlinks) as "References", credibility, author
FROM #source
SORT count(file.inlinks) DESC
```

## Sources Needing Review
```dataview
LIST FROM #source AND #status/pending
```
```

### Canvas Templates for Research

#### Research Flow Canvas Template
Create visual workflow tracking:

1. **Create New Canvas**: `research-flow-template.canvas`
2. **Add Phase Nodes**: Create nodes for each PSVI phase
3. **Connect Dependencies**: Draw connections between phases
4. **Add Progress Indicators**: Include status and milestone markers
5. **Save as Template**: Store in canvas templates folder

#### Concept Map Template
Create knowledge relationship visualization:

1. **Central Research Question**: Place primary question in center
2. **Dimensional Branches**: Create branches for each search dimension
3. **Evidence Clusters**: Group related evidence and sources
4. **Synthesis Nodes**: Add synthesis and conclusion areas
5. **Link Relationships**: Connect related concepts with typed links

### Smart Connections Configuration

Enhance research relationship discovery:

**Settings Path**: Settings → Smart Connections

- **Enable Smart Connections**: On
- **Exclusions**: Exclude templates and system folders
- **Show in Note**: Enable relationship suggestions
- **Minimum Similarity**: 0.3 (for research precision)
- **Max Results**: 10 (focused suggestions)

## Troubleshooting Common Issues

### Performance Optimization

**Large Knowledge Base Performance:**
- Enable "Use tree cache" in Dataview settings
- Limit graph view to show only connected notes
- Use local graph view for focused analysis
- Regular vault indexing and cache cleanup

### Plugin Compatibility

**Template Engine Conflicts:**
- Ensure Templater has higher priority than other template plugins
- Use consistent template syntax across all research templates
- Test templates after plugin updates

### Graph View Optimization

**Large Research Projects:**
- Use graph filters to focus on specific phases or topics
- Adjust force simulation settings for better visualization
- Color-code by research status for visual progress tracking

### Dataview Query Performance

**Slow Query Optimization:**
- Use specific tags and paths in queries
- Limit result sets with appropriate filters
- Refresh queries manually instead of automatic refresh for large datasets

## Best Practices

### Obsidian Research Workflow

1. **Start with Templates**: Always use research-specific templates
2. **Consistent Tagging**: Follow established tag hierarchies
3. **Progressive Linking**: Build bidirectional links as research develops
4. **Regular Graph Review**: Use graph view to identify connection opportunities
5. **Template Evolution**: Refine templates based on research learnings

### Knowledge Organization

- **Hierarchical Structure**: Maintain clear information hierarchies
- **Semantic Relationships**: Use meaningful link types and contexts
- **Regular Maintenance**: Periodically review and optimize link structures
- **Backup Strategy**: Regular vault backups with version control

### Performance Management

- **Selective Indexing**: Index only active research content
- **Cache Management**: Regular cache cleanup for optimal performance
- **Plugin Auditing**: Periodically review and optimize plugin usage
- **Workspace Optimization**: Maintain focused workspace configurations

---

This Obsidian configuration transforms your workspace into a sophisticated research environment that supports systematic methodology while maintaining the flexibility needed for diverse research domains.