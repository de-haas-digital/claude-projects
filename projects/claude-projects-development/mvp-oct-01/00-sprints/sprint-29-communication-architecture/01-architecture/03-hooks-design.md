# Communication Hooks Design

## Overview
Automation hooks to enforce quality standards and optimize messaging throughout the content creation lifecycle.

## Hook Specifications

### 1. pre-communication-segment-check.sh

**Event**: PreToolUse (Write, MultiEdit)
**Purpose**: Ensure content targets specific segments effectively

**Functionality:**
```bash
#!/bin/bash
# Check for segment targeting in communication content

# Detection logic:
- Identify communication-related file patterns
- Check for segment specification
- Validate pain point coverage
- Ensure value quantification

# Validation checks:
1. Is target segment specified?
2. Are pain points addressed?
3. Is value quantified (percentages, metrics)?
4. Is call-to-action present?

# Actions:
- Warning if segment unclear
- Block if no value proposition
- Suggest improvements
```

**Performance**: <2 seconds
**Exit Codes**:
- 0: Pass
- 1: Warning (missing optimization)
- 2: Block (critical elements missing)

---

### 2. post-communication-quality-gate.sh

**Event**: PostToolUse (Write, Edit)
**Purpose**: Validate editorial quality and consistency

**Functionality:**
```bash
#!/bin/bash
# Quality gate for communication content

# Validation pipeline:
1. Editorial standards check
2. Anti-pattern detection
3. Consistency validation
4. Accessibility review

# Quality metrics:
- Readability score
- Jargon density
- Active voice percentage
- Sentence complexity

# Integration:
- Invoke editorial-validator agent
- Generate quality report
- Suggest improvements
- Track metrics over time
```

**Performance**: <5 seconds
**Exit Codes**:
- 0: Quality standards met
- 1: Minor issues (proceed with warnings)
- 2: Major issues (require revision)

---

### 3. pre-communication-template-selector.sh

**Event**: PreToolUse (Task)
**Purpose**: Auto-select appropriate message templates

**Functionality:**
```bash
#!/bin/bash
# Smart template selection based on context

# Detection:
- Analyze task description
- Identify audience indicators
- Map to template library

# Template matching:
- SMB indicators → SMB templates
- Consultant mentions → Partner templates
- Technical context → Developer templates

# Enhancement:
- Pre-fill variables
- Suggest customizations
- Provide examples
```

**Performance**: <1 second
**Exit Codes**: Always 0 (suggestions only)

---

### 4. post-communication-performance-tracker.sh

**Event**: PostToolUse (Write)
**Purpose**: Track messaging effectiveness metrics

**Functionality:**
```bash
#!/bin/bash
# Track and analyze communication performance

# Metrics collected:
- Message type and segment
- Template usage
- Optimization applied
- Time to create

# Analysis:
- Pattern recognition
- Success indicators
- Improvement opportunities

# Reporting:
- Daily summaries
- Weekly trends
- Segment performance
```

**Performance**: <3 seconds (async)
**Exit Codes**: 0 (non-blocking)

## Common Implementation Patterns

### Segment Detection
```bash
detect_segment() {
    local content="$1"
    if [[ "$content" =~ "SMB"|"small business"|"50-250 employees" ]]; then
        echo "smb"
    elif [[ "$content" =~ "consultant"|"boutique"|"capacity" ]]; then
        echo "consultant"
    elif [[ "$content" =~ "developer"|"technical"|"open-source" ]]; then
        echo "developer"
    else
        echo "unknown"
    fi
}
```

### Value Quantification Check
```bash
check_value_quantification() {
    local content="$1"
    # Look for percentages, multipliers, currency
    if [[ "$content" =~ [0-9]+[%x€$] ]]; then
        return 0  # Has quantification
    else
        return 1  # Missing quantification
    fi
}
```

### Anti-Pattern Detection
```bash
detect_antipatterns() {
    local content="$1"
    local antipatterns=(
        "revolutionary"
        "groundbreaking"
        "transform everything"
        "AI transformation"  # too generic
    )

    for pattern in "${antipatterns[@]}"; do
        if [[ "$content" =~ $pattern ]]; then
            echo "Warning: Anti-pattern detected: $pattern"
        fi
    done
}
```

## Integration Strategy

**Hook Chain:**
1. pre-segment-check → Ensure targeting
2. Content creation occurs
3. post-quality-gate → Validate output
4. post-performance-tracker → Collect metrics

**Agent Integration:**
- Hooks can invoke subagents for deep analysis
- Results cached to avoid duplicate processing
- Async processing for non-critical paths

## Message Bus Integration

### Message Bus Event Hook
**File**: `post-communication-message-bus-relay.sh`

**Purpose**: Relay communication events to other domains via message bus

**Events Published:**
```bash
# When new message created
publish_event "communication/message.created" "{
    \"segment\": \"$SEGMENT\",
    \"type\": \"$MESSAGE_TYPE\",
    \"effectiveness\": \"$SCORE\"
}"

# When campaign performance measured
publish_event "communication/performance.measured" "{
    \"campaign\": \"$CAMPAIGN_ID\",
    \"metrics\": $METRICS_JSON
}"
```

**Events Subscribed:**
```bash
# Listen for research insights
subscribe_event "deep-research/insight.discovered" "handle_research_insight"

# Listen for canvas updates
subscribe_event "lean-canvas/segment.updated" "update_segment_templates"

# Listen for competitive intelligence
subscribe_event "deep-research/competitor.analyzed" "adjust_differentiation"
```

**Integration Workflow:**
1. Communication creates message → Publishes to bus
2. Deep-research provides insight → Updates templates
3. Lean canvas changes segment → Refreshes messaging
4. Performance measured → Feeds back to canvas

## Success Metrics

- **Segment Accuracy**: >90% correct targeting
- **Quality Pass Rate**: >80% first-time pass
- **Performance Impact**: <10% overhead
- **Template Usage**: >60% adoption
- **Anti-Pattern Reduction**: 50% decrease over time