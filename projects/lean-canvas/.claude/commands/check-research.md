---
name: check-research
description: Check status of pending research request from deep-research domain
domain: lean-canvas
---

# Check Research Status Command

Checks the status of a pending research request sent via the message bus.

## Usage

```bash
/check-research
```

## Implementation

```bash
#!/bin/bash

MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"
DOMAIN="lean-canvas"
PROJECT="${PWD##*/}"

# Check for active blocker
BLOCKER_FILE="$MESSAGE_BUS/locks/${DOMAIN}-${PROJECT}-waiting.lock"

if [[ ! -f "$BLOCKER_FILE" ]]; then
  echo "ℹ️  No active research request"
  exit 0
fi

# Get request details
REQUEST_ID=$(jq -r '.request_id' "$BLOCKER_FILE")
CREATED=$(jq -r '.created' "$BLOCKER_FILE")
TIMEOUT=$(jq -r '.timeout' "$BLOCKER_FILE")

echo "📊 Research Request Status"
echo "=========================="
echo "Request ID: $REQUEST_ID"
echo "Created: $CREATED"

# Check for response
RESPONSE_FILE="$MESSAGE_BUS/responses/${REQUEST_ID}-response.json"
if [[ -f "$RESPONSE_FILE" ]]; then
  echo "✅ Status: RESPONSE RECEIVED"

  STATUS=$(jq -r '.status.code' "$RESPONSE_FILE")
  FROM=$(jq -r '.from | "\(.domain)/\(.project)/\(.sprint)"' "$RESPONSE_FILE")

  echo "Response Status: $STATUS"
  echo "From: $FROM"

  echo ""
  echo "💡 Run hook to process response:"
  echo "   $HOME/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/pre-canvas-check-research-response.sh"
else
  # Calculate elapsed time
  CURRENT_TIME=$(date +%s)
  CREATED_TIME=$(date -d "$CREATED" +%s 2>/dev/null || date -j -f "%Y-%m-%dT%H:%M:%SZ" "$CREATED" +%s)
  ELAPSED=$((CURRENT_TIME - CREATED_TIME))
  REMAINING=$((TIMEOUT - ELAPSED))

  echo "⏳ Status: WAITING"
  echo "Elapsed: ${ELAPSED}s / ${TIMEOUT}s"
  echo "Remaining: ${REMAINING}s"

  # Check if message is being processed
  PROCESSING_FILE="$MESSAGE_BUS/queue/processing/*${REQUEST_ID}*.json"
  if ls $PROCESSING_FILE 2>/dev/null | head -1 > /dev/null; then
    echo "🔄 Message is currently being processed"
  elif ls "$MESSAGE_BUS/queue/pending/*${REQUEST_ID}*.json" 2>/dev/null | head -1 > /dev/null; then
    echo "📮 Message is queued for processing"
  fi
fi

echo ""
echo "📁 Message Bus Locations:"
echo "   Queue: $MESSAGE_BUS/queue/"
echo "   Responses: $MESSAGE_BUS/responses/"
echo "   Logs: $MESSAGE_BUS/logs/"
```

## Output Example

```
📊 Research Request Status
==========================
Request ID: lean-canvas-1234567-abc123
Created: 2025-09-17T10:30:00Z
⏳ Status: WAITING
Elapsed: 300s / 3600s
Remaining: 3300s
📮 Message is queued for processing

📁 Message Bus Locations:
   Queue: /Users/.../message-bus/queue/
   Responses: /Users/.../message-bus/responses/
   Logs: /Users/.../message-bus/logs/
```