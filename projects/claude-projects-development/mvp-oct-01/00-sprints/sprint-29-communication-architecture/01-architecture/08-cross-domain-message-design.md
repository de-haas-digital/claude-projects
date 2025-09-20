# Cross-Domain Message Design

## Core Principle
Communication domain needs **highly polished, simple input messages** from deep-research and lean-canvas domains. These domains must have communication-focused projects that deliver precisely formatted insights.

## Deep-Research → Communication Messages

### Required Projects in Deep-Research Domain
**Project**: `projects/deep-research/communication-intelligence/`

**Purpose**: Deliver market insights in communication-ready format

### Message Types Needed

#### 1. Competitor Messaging Alert
```json
{
  "type": "competitor.messaging.update",
  "competitor": "CompanyX",
  "segment": "smb",
  "key_message": "50% faster implementation",
  "action_required": "UPDATE_DIFFERENTIATION",
  "suggested_counter": "55% faster with live demos"
}
```

#### 2. Market Trend Signal
```json
{
  "type": "market.trend.detected",
  "trend": "AI implementation speed",
  "impact": "HIGH",
  "segments_affected": ["smb", "consultant"],
  "messaging_implication": "Emphasize speed metrics more",
  "evidence": "3 new studies showing speed as #1 factor"
}
```

#### 3. Pain Point Evolution
```json
{
  "type": "pain.point.emerged",
  "pain_point": "AI governance concerns",
  "severity": 7.5,
  "segments": ["enterprise"],
  "suggested_message": "GDPR-compliant by design",
  "supporting_data": "42% cite compliance as barrier"
}
```

## Lean-Canvas → Communication Messages

### Required Projects in Lean-Canvas Domain
**Project**: `projects/lean-canvas/communication-segments/`

**Purpose**: Deliver segment updates in messaging-ready format

### Message Types Needed

#### 1. Segment Definition Update
```json
{
  "type": "segment.definition.refined",
  "segment": "consultant",
  "changes": {
    "size_range": "1-50 employees",
    "key_pain": "31% talent shortage",
    "budget": "€5k certification",
    "trigger": "Declining profitable projects"
  },
  "template_updates_needed": ["partnership", "certification"]
}
```

#### 2. Value Proposition Validation
```json
{
  "type": "value.prop.validated",
  "proposition": "10x delivery capacity",
  "segment": "consultant",
  "effectiveness_score": 0.85,
  "test_results": "72% resonance in A/B test",
  "recommendation": "AMPLIFY"
}
```

#### 3. Customer Journey Insight
```json
{
  "type": "journey.stage.insight",
  "segment": "smb",
  "stage": "evaluation",
  "insight": "Live demos drive 3x conversion",
  "action": "Emphasize 'see it working today' in CTAs"
}
```

## Message Simplicity Requirements

### What Makes a Good Input Message

**GOOD - Simple, Actionable:**
```json
{
  "type": "competitor.message",
  "who": "BigCo",
  "what": "Claims 60% faster",
  "counter": "We're 55% faster with proof"
}
```

**BAD - Complex, Unclear:**
```json
{
  "type": "research.finding",
  "methodology": "qualitative analysis...",
  "sample_size": 47,
  "confidence_interval": 0.95,
  "raw_data": [...],
  "statistical_significance": "p<0.05"
}
```

### Message Principles

1. **One Action Per Message**: Each message should suggest ONE clear action
2. **Pre-Processed**: Analysis done by source domain, not communication
3. **Template-Ready**: Include suggested text, not raw data
4. **Segment-Specific**: Always include affected segment(s)
5. **Priority Indicated**: Clear HIGH/MEDIUM/LOW impact

## Implementation in Source Domains

### Deep-Research Communication Project Structure
```
projects/deep-research/communication-intelligence/
├── 01-monitors/
│   ├── competitor-messaging/     # Track competitor claims
│   ├── market-trends/           # Identify messaging shifts
│   └── pain-point-evolution/    # Monitor problem changes
├── 02-processors/
│   ├── insight-to-message/      # Convert research to messages
│   ├── priority-scorer/         # Assess impact level
│   └── segment-mapper/          # Map to affected segments
└── 03-outputs/
    └── communication-feed/       # Polished messages ready
```

### Lean-Canvas Communication Project Structure
```
projects/lean-canvas/communication-segments/
├── 01-segment-tracking/
│   ├── definition-updates/      # Track segment changes
│   ├── pain-point-mapping/      # Map pains to messages
│   └── journey-insights/        # Journey stage analysis
├── 02-validation/
│   ├── value-prop-testing/      # Test messaging effectiveness
│   ├── message-resonance/       # Measure segment response
│   └── cta-performance/         # Track action rates
└── 03-outputs/
    └── messaging-updates/        # Communication-ready updates
```

## Message Bus Configuration

### Subscription Patterns
```yaml
communication_subscriptions:
  deep-research:
    - topic: "communication-intelligence/insight"
    - filter: "priority IN ['HIGH', 'MEDIUM']"
    - format: "simple_json"

  lean-canvas:
    - topic: "communication-segments/update"
    - filter: "action_required = true"
    - format: "template_ready"
```

### Quality Gates for Input Messages

**Before Publishing to Communication:**
1. ✓ Message under 200 characters
2. ✓ Action clearly specified
3. ✓ Segment identified
4. ✓ Priority assigned
5. ✓ Template suggestion included (if applicable)

## Success Metrics

**Message Quality:**
- Actionability: >95% messages trigger action
- Simplicity: <200 characters average
- Relevance: 100% segment-specific
- Timeliness: <1 hour from insight to message

**Integration Effectiveness:**
- Processing time: <30 seconds per message
- Template update rate: Daily
- False positive rate: <5%
- Message utilization: >80%

## Example Workflow

1. **Deep-Research** detects competitor claiming "40% cost reduction"
2. **Processor** creates simple message:
   ```json
   {
     "type": "competitor.claim",
     "segment": "smb",
     "claim": "40% cost reduction",
     "counter": "55% faster = greater savings",
     "priority": "HIGH"
   }
   ```
3. **Communication** receives and immediately:
   - Updates SMB templates
   - Adjusts differentiation messaging
   - Triggers A/B test
4. **Results** fed back to lean-canvas for validation

## Key Insight

The communication domain should NOT process raw research data. Instead, deep-research and lean-canvas domains must have dedicated projects that:
1. Process their own complex data
2. Extract communication-relevant insights
3. Format as simple, actionable messages
4. Publish only polished, ready-to-use intelligence

This keeps the communication domain focused on message creation and optimization, not data analysis.