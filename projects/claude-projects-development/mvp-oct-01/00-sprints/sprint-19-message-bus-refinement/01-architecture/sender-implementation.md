# Sender Implementation Pattern

## Overview

This document describes how domains (like lean-canvas) implement message sending with phase blocking.

## Integration Points

### 1. Hook Integration

Add to domain's phase transition hooks:

```bash
#!/bin/bash
# .claude/hooks/post-canvas-validate-market.sh

# Check if we need external research
if grep -q "NEEDS_RESEARCH" "02-validation/market-analysis.md"; then
  # Send message to deep-research
  /Users/stephan/GitHub/claude-projects/.message-bus/bin/send-message.sh \
    --domain "deep-research" \
    --output-style "deep-research" \
    --project "market-validation" \
    --action "market_analysis" \
    --payload "$(cat 02-validation/research-request.json)"

  # Create phase blocker
  echo "⏸️ Phase blocked: Waiting for deep-research response"
  exit 2  # Block phase progression
fi
```

### 2. Message Composition

```bash
#!/bin/bash
# send-research-request.sh

# Generate unique ID
REQUEST_ID=$(uuidgen)
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# Compose message
cat > /tmp/message.json <<EOF
{
  "version": "2.0",
  "id": "$REQUEST_ID",
  "type": "request",
  "from": {
    "domain": "lean-canvas",
    "project": "$PROJECT_NAME",
    "sprint": "$SPRINT_NAME",
    "output_style": "lean-canvas"
  },
  "to": {
    "domain": "deep-research",
    "output_style": "deep-research",
    "project": "$TARGET_PROJECT"
  },
  "message": {
    "type": "research_request",
    "action": "market_analysis",
    "payload": {
      "query": "$RESEARCH_QUERY",
      "depth": "comprehensive",
      "focus_areas": $(jq -c '.focus_areas' research-config.json)
    },
    "parameters": {
      "max_sources": 20,
      "confidence_threshold": 0.8
    }
  },
  "metadata": {
    "timestamp": "$TIMESTAMP",
    "timeout": 3600,
    "priority": "normal",
    "retry_count": 0,
    "max_retries": 3
  }
}
EOF

# Send to message bus
MESSAGE_FILE="$HOME/GitHub/claude-projects/.message-bus/queue/pending/${TIMESTAMP}-lean-canvas-${REQUEST_ID}.json"
cp /tmp/message.json "$MESSAGE_FILE"

# Create blocker
BLOCKER_FILE="$HOME/GitHub/claude-projects/.message-bus/locks/lean-canvas-${PROJECT_NAME}-waiting.lock"
cat > "$BLOCKER_FILE" <<EOF
{
  "request_id": "$REQUEST_ID",
  "domain": "lean-canvas",
  "project": "$PROJECT_NAME",
  "created": "$TIMESTAMP",
  "timeout": 3600,
  "status": "waiting"
}
EOF

echo "📤 Message sent: $REQUEST_ID"
echo "⏸️ Phase blocked: Waiting for response"
```

### 3. Phase Blocker Implementation

```bash
#!/bin/bash
# check-research-response.sh

BLOCKER_FILE="$HOME/GitHub/claude-projects/.message-bus/locks/lean-canvas-${PROJECT_NAME}-waiting.lock"

# Check if blocked
if [[ ! -f "$BLOCKER_FILE" ]]; then
  echo "✅ No active blockers"
  exit 0
fi

# Get request ID
REQUEST_ID=$(jq -r '.request_id' "$BLOCKER_FILE")
CREATED=$(jq -r '.created' "$BLOCKER_FILE")
TIMEOUT=$(jq -r '.timeout' "$BLOCKER_FILE")

# Check for response
RESPONSE_FILE="$HOME/GitHub/claude-projects/.message-bus/responses/${REQUEST_ID}-response.json"
if [[ -f "$RESPONSE_FILE" ]]; then
  echo "📥 Response received!"

  # Process response
  STATUS=$(jq -r '.status.code' "$RESPONSE_FILE")
  if [[ "$STATUS" == "completed" ]]; then
    # Extract results
    SPRINT_NAME=$(jq -r '.from.sprint' "$RESPONSE_FILE")
    PROJECT_NAME=$(jq -r '.from.project' "$RESPONSE_FILE")

    # Save artifacts
    jq -r '.result.data' "$RESPONSE_FILE" > "99-research/market-analysis.json"

    # Remove blocker
    rm -f "$BLOCKER_FILE"

    echo "✅ Research complete: $PROJECT_NAME/$SPRINT_NAME"
    echo "📁 Results saved to 99-research/"
    exit 0
  else
    echo "❌ Research failed: $STATUS"
    rm -f "$BLOCKER_FILE"
    exit 1
  fi
fi

# Check timeout
ELAPSED=$(($(date +%s) - $(date -d "$CREATED" +%s)))
if [[ $ELAPSED -gt $TIMEOUT ]]; then
  echo "⏱️ Request timeout after ${ELAPSED}s"
  rm -f "$BLOCKER_FILE"
  exit 1
fi

echo "⏳ Still waiting... (${ELAPSED}s elapsed)"
exit 2  # Still blocked
```

### 4. Integration with Output Style

Add to lean-canvas output style:

```markdown
## Phase Blocking for External Services

When I need research from another domain:

1. **Create research request**:
   - Prepare query and parameters
   - Specify target domain and output-style
   - Set timeout and retry parameters

2. **Send message**:
   - Use message bus to send request
   - Create phase blocker automatically
   - Log request ID for tracking

3. **Handle blocking**:
   - Phase progression stops
   - Hook returns exit code 2
   - User sees "waiting for response" message

4. **Process response**:
   - Check periodically for response
   - Extract project and sprint info
   - Save artifacts to local project
   - Remove blocker to continue
```

## Sender Workflow

```
┌──────────────────┐
│ Identify Need    │
│ for Research     │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Compose Message  │
│ with Parameters  │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Send to Message  │
│ Bus Queue        │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Create Phase     │
│ Blocker          │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Poll for         │◄──┐
│ Response         │   │
└────────┬─────────┘   │
         │             │
    Response?──No──────┘
         │
        Yes
         │
         ▼
┌──────────────────┐
│ Process Response │
│ Save Artifacts   │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Remove Blocker   │
│ Continue Phase   │
└──────────────────┘
```

## Error Handling

### Network Failures
- Automatic retry with exponential backoff
- Maximum 3 retries by default
- Configurable timeout per request

### Invalid Responses
- Validate response format
- Log errors to `.message-bus/logs/`
- Notify user of failure

### Timeout Handling
- Default 1 hour timeout
- Automatic blocker cleanup
- Option to extend timeout

## Testing

### Unit Test
```bash
# Test message composition
./test-compose-message.sh

# Test blocker creation
./test-create-blocker.sh

# Test response processing
./test-process-response.sh
```

### Integration Test
```bash
# Full round-trip test
./test-lean-canvas-to-deep-research.sh
```

## Configuration

Add to domain's settings.json:

```json
{
  "message_bus": {
    "enabled": true,
    "default_timeout": 3600,
    "max_retries": 3,
    "poll_interval": 10,
    "allowed_domains": ["deep-research", "app-prototyping"],
    "phase_blocking": true
  }
}