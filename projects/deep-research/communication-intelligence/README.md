# Communication Intelligence Project

## For Humans
This project delivers simple, polished intelligence messages to the communication domain. We process complex research data and output actionable insights under 200 characters.

## For Claude Code

### Environment Detection
```yaml
check:
  - path: /Users/stephan/GitHub/claude-projects/projects/deep-research
  - exists: communication-intelligence/
  - verify: message-bus integration
```

### Configuration Templates
```json
{
  "output_format": "simple_messages",
  "max_length": 200,
  "required_fields": ["type", "segment", "action", "priority"],
  "message_bus_topic": "deep-research/communication-intelligence"
}
```

### Validation Steps
```bash
# Test message formatting
test -d 03-outputs/communication-feed && echo "✓ Output feed ready"

# Verify message bus
test -d /tmp/claude-projects-message-bus && echo "✓ Message bus active"
```

## Message Types We Produce

### Competitor Messaging Alert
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

### Market Trend Signal
```json
{
  "type": "market.trend.detected",
  "trend": "AI implementation speed",
  "impact": "HIGH",
  "segments_affected": ["smb", "consultant"],
  "messaging_implication": "Emphasize speed metrics more"
}
```

### Pain Point Evolution
```json
{
  "type": "pain.point.emerged",
  "pain_point": "AI governance concerns",
  "severity": 7.5,
  "segments": ["enterprise"],
  "suggested_message": "GDPR-compliant by design"
}
```

## Processing Pipeline

### 01-monitors/
- Competitor messaging tracking
- Market trend identification
- Pain point evolution detection

### 02-processors/
- Insight to simple message conversion
- Priority scoring (HIGH/MEDIUM/LOW)
- Segment mapping

### 03-outputs/
- Communication-ready feed
- Message bus publishing
- Quality validation (<200 chars, actionable)

## Quality Requirements
- **Simplicity**: Messages under 200 characters
- **Actionability**: One clear action per message
- **Completeness**: All required fields present
- **Relevance**: Segment-specific insights only

## Success Metrics
- Message brevity: 100% under 200 chars
- Action clarity: >95% actionable
- Processing speed: <30 seconds
- False positive rate: <5%