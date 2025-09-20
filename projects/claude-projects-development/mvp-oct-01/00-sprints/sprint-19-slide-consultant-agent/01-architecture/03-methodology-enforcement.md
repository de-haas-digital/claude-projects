# McKinsey Methodology Enforcement Design

## Pyramid Principle Validators

### 1. Structure Validator
```yaml
name: validate_pyramid_structure
checks:
  - single_main_message: Exactly one top-level conclusion
  - supporting_points: 3-5 key arguments maximum
  - evidence_mapping: Each point has supporting evidence
  - depth_limit: Maximum 3 levels of hierarchy
enforcement:
  - Block generation if structure invalid
  - Suggest restructuring guidance
  - Provide examples of correct structure
```

### 2. MECE Compliance Checker
```yaml
name: validate_mece_compliance
checks:
  mutually_exclusive:
    - No conceptual overlap between points
    - Clear boundaries between categories
    - Distinct value propositions
  collectively_exhaustive:
    - All aspects of topic covered
    - No significant gaps
    - Complete argument set
enforcement:
  - Highlight overlapping concepts
  - Identify coverage gaps
  - Suggest missing elements
```

### 3. Logic Flow Validator
```yaml
name: validate_logic_flow
checks:
  vertical_logic:
    - Each level supports the one above
    - Clear causality chains
    - Consistent abstraction levels
  horizontal_logic:
    - Points at same level are peers
    - Similar granularity
    - Comparable importance
enforcement:
  - Flag logic breaks
  - Suggest reordering
  - Highlight inconsistencies
```

## Slide Content Rules

### Executive Summary Rules
```yaml
max_bullets: 5
max_words_per_bullet: 15
required_elements:
  - Clear main message
  - Supporting points summary
  - Call to action or recommendation
forbidden:
  - Technical jargon without context
  - Multiple messages
  - Detailed evidence
```

### Supporting Slide Rules
```yaml
one_message_per_slide: strict
max_text_elements: 7
visual_to_text_ratio: 40:60 minimum
required:
  - Clear slide title (message, not topic)
  - Supporting points or evidence
  - Logical link to main message
```

### Evidence Slide Rules
```yaml
data_visualization_preferred: true
max_data_points: 10
required:
  - Clear data source
  - Relevant to argument
  - Simplified presentation
forbidden:
  - Raw data dumps
  - Unexplained charts
  - Multiple unrelated datasets
```

## Methodology Patterns

### Pattern 1: Situation-Complication-Resolution
```
Slide 1: Current situation
Slide 2: Problem/complication
Slide 3: Proposed resolution
Slide 4-6: Supporting arguments
Slide 7: Implementation plan
```

### Pattern 2: Problem-Solution-Benefit
```
Slide 1: Problem statement
Slide 2: Proposed solution
Slide 3: Key benefits
Slide 4-6: Evidence/proof points
Slide 7: Next steps
```

### Pattern 3: Compare-Contrast-Recommend
```
Slide 1: Options overview
Slide 2-4: Option comparisons
Slide 5: Evaluation criteria
Slide 6: Recommendation
Slide 7: Implementation
```

## Quality Scoring System

### Pyramid Score (0-100)
```yaml
components:
  structure_clarity: 30 points
  mece_compliance: 25 points
  logic_flow: 25 points
  evidence_quality: 20 points

thresholds:
  excellent: 90-100
  good: 75-89
  acceptable: 60-74
  needs_improvement: <60
```

### Improvement Suggestions
```yaml
structure_issues:
  - "Main message unclear" → "Start with 'We should...' or 'The key insight is...'"
  - "Too many points" → "Group related points or prioritize top 3-5"
  - "Missing evidence" → "Add data, examples, or case studies"

mece_issues:
  - "Overlapping concepts" → "Distinguish between X and Y more clearly"
  - "Incomplete coverage" → "Consider adding perspective on Z"
  - "Unbalanced categories" → "Restructure to similar importance levels"

flow_issues:
  - "Logic jump" → "Add transitional slide explaining connection"
  - "Inconsistent depth" → "Expand point X or simplify point Y"
  - "Weak conclusion" → "Strengthen with clear recommendation"
```

## Enforcement Mechanisms

### Pre-Generation Gates
1. **Structure Check**: Block if no clear pyramid
2. **MECE Check**: Warn if violations detected
3. **Content Check**: Require minimum evidence

### During Generation
1. **Real-time Validation**: Check each slide
2. **Progressive Refinement**: Suggest improvements
3. **Pattern Matching**: Apply best-fit template

### Post-Generation Review
1. **Full Presentation Score**: Overall quality metric
2. **Improvement Plan**: Specific suggestions
3. **Revision Tracking**: Version comparisons

## User Education Features

### Interactive Guidance
```yaml
prompts:
  - "What's the ONE thing you want the audience to remember?"
  - "What are the 3-5 reasons supporting your message?"
  - "What evidence proves each point?"
  - "What action should the audience take?"
```

### Example Library
- Industry-specific examples
- Common business situations
- Before/after transformations
- Best practice templates

### Feedback Loops
- Explain why structure matters
- Show impact of improvements
- Celebrate good structures
- Learn from user preferences