# Communication Segments Project

## For Humans
This project delivers segment updates and validation results to the communication domain in simple, messaging-ready format. We track canvas evolution and provide actionable updates.

## For Claude Code

### Environment Detection
```yaml
check:
  - path: /Users/stephan/GitHub/claude-projects/projects/lean-canvas
  - exists: communication-segments/
  - canvas: current-canvas.md
```

### Configuration Templates
```json
{
  "output_format": "template_ready",
  "segments": ["smb", "consultant", "partner", "developer"],
  "update_frequency": "daily",
  "message_bus_topic": "lean-canvas/communication-segments"
}
```

### Validation Steps
```bash
# Check segment tracking
test -d 01-segment-tracking && echo "✓ Tracking active"

# Verify outputs
test -d 03-outputs/messaging-updates && echo "✓ Updates ready"
```

## Message Types We Produce

### Segment Definition Update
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

### Value Proposition Validation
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

### Customer Journey Insight
```json
{
  "type": "journey.stage.insight",
  "segment": "smb",
  "stage": "evaluation",
  "insight": "Live demos drive 3x conversion",
  "action": "Emphasize 'see it working today' in CTAs"
}
```

## Processing Pipeline

### 01-segment-tracking/
- Definition updates monitoring
- Pain point mapping to messages
- Journey stage analysis

### 02-validation/
- Value prop testing results
- Message resonance measurement
- CTA performance tracking

### 03-outputs/
- Messaging-ready updates
- Template change recommendations
- Performance feedback

## Integration Points

### From Lean Canvas
- Segment definition changes
- Pain point evolution
- Value prop test results
- Journey insights

### To Communication
- Simple, actionable updates
- Template modification needs
- Messaging effectiveness data
- Segment performance metrics

## Quality Requirements
- **Simplicity**: Direct, actionable insights
- **Relevance**: Only changes requiring action
- **Completeness**: Include suggested messages
- **Priority**: Clear HIGH/MEDIUM/LOW

## Success Metrics
- Update latency: <1 hour from canvas change
- Message actionability: >95%
- Template relevance: >90%
- Segment accuracy: 100%