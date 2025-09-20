# Research Consolidation Strategy

## Consolidation Patterns

### 1. Single Sprint Consolidation
**Use Case**: Consolidate all outputs from one research sprint

```yaml
Pattern:
  Input:
    - All files in 05-reports/
    - Validated claims from 03-validate/
    - Iteration insights from 04-iterate/
  Output:
    - Executive presentation with unified narrative
    - 5-10 slides covering all research aspects
```

### 2. Multi-Sprint Consolidation
**Use Case**: Consolidate findings across multiple related sprints

```yaml
Pattern:
  Input:
    - Reports from multiple sprint-*/05-reports/
    - Cross-sprint knowledge base
    - Accumulated citations
  Output:
    - Comprehensive presentation
    - 10-20 slides with sprint progression
```

### 3. Thematic Consolidation
**Use Case**: Consolidate by theme across various research outputs

```yaml
Pattern:
  Input:
    - Theme-tagged content from reports
    - Related validations and evidence
  Output:
    - Theme-focused presentation
    - Deep dive into specific aspects
```

## Consolidation Algorithm

### Phase 1: Content Discovery
```python
def discover_content(project_path):
    """
    Scan for all consolidatable content
    """
    content = {
        'reports': [],
        'validations': [],
        'iterations': [],
        'evidence': []
    }
    
    # Find all sprints
    sprints = find_sprints(project_path)
    
    for sprint in sprints:
        # Collect reports (primary content)
        reports = glob(f"{sprint}/05-reports/*.md")
        content['reports'].extend(reports)
        
        # Collect validated claims
        validations = glob(f"{sprint}/03-validate/*.json")
        content['validations'].extend(validations)
        
        # Collect iterations
        iterations = glob(f"{sprint}/04-iterate/*.md")
        content['iterations'].extend(iterations)
        
        # Collect evidence
        evidence = glob(f"{sprint}/99-research/citations.json")
        content['evidence'].extend(evidence)
    
    return content
```

### Phase 2: Content Analysis
```python
def analyze_content(content):
    """
    Extract key themes and messages
    """
    analysis = {
        'main_findings': [],
        'themes': {},
        'evidence_map': {},
        'confidence_scores': {}
    }
    
    # Process reports for main findings
    for report in content['reports']:
        findings = extract_findings(report)
        analysis['main_findings'].extend(findings)
    
    # Cluster into themes
    themes = cluster_findings(analysis['main_findings'])
    analysis['themes'] = themes
    
    # Map evidence to themes
    for theme in themes:
        evidence = find_supporting_evidence(theme, content['evidence'])
        analysis['evidence_map'][theme] = evidence
    
    # Apply confidence scores from validation
    for validation in content['validations']:
        apply_confidence_scores(analysis, validation)
    
    return analysis
```

### Phase 3: Pyramid Construction
```python
def construct_pyramid(analysis):
    """
    Build McKinsey pyramid from analysis
    """
    pyramid = {
        'main_message': derive_main_message(analysis['main_findings']),
        'supporting_points': [],
        'evidence': {},
        'methodology': 'auto'
    }
    
    # Select top 3-4 themes as supporting points
    top_themes = select_top_themes(analysis['themes'], max=4)
    
    for theme in top_themes:
        point = {
            'title': theme['title'],
            'description': theme['summary'],
            'evidence': analysis['evidence_map'][theme['id']]
        }
        pyramid['supporting_points'].append(point)
    
    # Detect best methodology pattern
    pyramid['methodology'] = detect_pattern(pyramid)
    
    return pyramid
```

## Consolidation Rules

### Content Priority
1. **Executive Summaries**: Highest priority
2. **Validated Claims**: High confidence findings
3. **Recommendations**: Action items
4. **Detailed Analysis**: Supporting detail
5. **Raw Research**: Reference only

### Deduplication
- Identify duplicate findings across reports
- Merge similar recommendations
- Consolidate overlapping evidence
- Preserve unique insights

### Quality Filters
- Minimum confidence score: 0.7
- Evidence requirement: 2+ sources
- Validation status: Must pass quality gates
- Recency: Prioritize latest iterations

## Template Integration

### Template Detection for Consolidated Content
```bash
# Enhanced template detection for consolidation
find_consolidation_template() {
  local project_dir="$1"
  
  # Priority order for templates
  # 1. Consolidation-specific templates
  if [[ -f "${project_dir}/00-pm/consolidation-template.pptx" ]]; then
    echo "${project_dir}/00-pm/consolidation-template.pptx"
    return 0
  fi
  
  # 2. Executive presentation templates
  if [[ -f "${project_dir}/00-pm/executive-template.pptx" ]]; then
    echo "${project_dir}/00-pm/executive-template.pptx"
    return 0
  fi
  
  # 3. Any PPTX template
  local template=$(find "${project_dir}/00-pm" -name "*.pptx" -type f | head -1)
  if [[ -n "$template" ]]; then
    echo "$template"
    return 0
  fi
  
  # 4. Default
  echo "default"
}
```

## Output Specifications

### Consolidated Presentation Structure
1. **Title Slide**: Research consolidation title
2. **Executive Summary**: Main message (pyramid top)
3. **Key Themes**: 3-4 supporting points
4. **Theme Deep Dives**: 1-2 slides per theme
5. **Evidence & Validation**: Supporting data
6. **Recommendations**: Consolidated action items
7. **Appendix**: Detailed findings and citations

### Slide Limits
- Minimum: 5 slides (very focused)
- Typical: 10-15 slides (standard)
- Maximum: 20 slides (comprehensive)

## Success Metrics

### Consolidation Quality
- Coverage: >90% of key findings included
- Deduplication: <10% redundant content
- Theme clarity: 3-4 distinct themes
- Evidence density: 2+ citations per theme

### Presentation Quality
- MECE score: >80 for consolidated themes
- Pyramid compliance: Clear hierarchy
- Executive readiness: Self-contained narrative
- Time to generate: <60 seconds