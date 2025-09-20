# Message Bus Protocol Specification v2.0

## Overview

The Message Bus enables asynchronous communication between Claude Projects domains, allowing one domain to request services from another with automatic Claude Code spawning and phase blocking.

## Architecture

### Core Components

```
┌─────────────────┐     ┌──────────────┐     ┌─────────────────┐
│  Sender Domain  │────▶│  Message Bus │────▶│ Receiver Domain │
│  (lean-canvas)  │     │   (.message- │     │ (deep-research) │
└─────────────────┘     │     bus/)    │     └─────────────────┘
        │               └──────────────┘              │
        │                      │                      │
        ▼                      ▼                      ▼
   Phase Blocker         Queue System          Claude Code
   (waiting.lock)      (pending/proc)          (headless)
```

### Directory Structure

```
$HOME/GitHub/claude-projects/.message-bus/
├── queue/
│   ├── pending/          # New messages awaiting processing
│   │   └── {timestamp}-{domain}-{id}.json
│   ├── processing/       # Messages being processed
│   │   └── {timestamp}-{domain}-{id}.json
│   └── completed/        # Processed messages (archive)
│       └── {timestamp}-{domain}-{id}.json
├── responses/           # Response messages
│   └── {request-id}-response.json
├── locks/              # Process and phase locks
│   ├── {domain}-{project}-waiting.lock
│   └── processor-{pid}.lock
├── logs/              # Execution logs
│   └── {timestamp}-{domain}.log
└── config/           # Bus configuration
    └── routes.json   # Domain routing rules
```

## Message Format

### Request Message

```json
{
  "version": "2.0",
  "id": "{uuid-v4}",
  "type": "request",
  "from": {
    "domain": "lean-canvas",
    "project": "ai-startup-validator",
    "sprint": "sprint-02-market-research",
    "output_style": "lean-canvas"
  },
  "to": {
    "domain": "deep-research",
    "output_style": "deep-research",
    "project": "market-analysis"
  },
  "message": {
    "type": "research_request",
    "action": "market_analysis",
    "payload": {
      "query": "AI startup market validation for healthcare",
      "depth": "comprehensive",
      "focus_areas": ["competitors", "market_size", "regulations"]
    },
    "parameters": {
      "max_sources": 20,
      "time_range": "2020-2025",
      "confidence_threshold": 0.8
    }
  },
  "metadata": {
    "timestamp": "2025-09-17T10:30:00Z",
    "timeout": 3600,
    "priority": "normal",
    "retry_count": 0,
    "max_retries": 3
  }
}
```

### Response Message

```json
{
  "version": "2.0",
  "id": "{uuid-v4}",
  "type": "response",
  "request_id": "{original-request-id}",
  "from": {
    "domain": "deep-research",
    "project": "market-analysis",
    "sprint": "sprint-03-healthcare-ai-research",
    "output_style": "deep-research"
  },
  "to": {
    "domain": "lean-canvas",
    "project": "ai-startup-validator",
    "sprint": "sprint-02-market-research"
  },
  "status": {
    "code": "completed",
    "message": "Research completed successfully",
    "details": {
      "sources_analyzed": 18,
      "confidence_score": 0.87,
      "processing_time": 1250
    }
  },
  "result": {
    "summary": "Healthcare AI market analysis complete",
    "data": {
      "market_size": "$15.7B by 2025",
      "growth_rate": "37.5% CAGR",
      "key_competitors": ["...", "..."],
      "regulatory_landscape": "..."
    },
    "artifacts": [
      "99-research/market-analysis.md",
      "99-research/competitor-matrix.json",
      "99-research/regulatory-summary.md"
    ]
  },
  "metadata": {
    "timestamp": "2025-09-17T10:50:00Z",
    "processing_duration": 1200,
    "claude_session_id": "{session-id}"
  }
}
```

## Phase Blocking Mechanism

### Blocker Creation

When sending a message, the sender creates a phase blocker:

```bash
# Create blocker file
echo '{
  "request_id": "'{uuid}'",
  "domain": "lean-canvas",
  "project": "ai-startup-validator",
  "created": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'",
  "timeout": 3600,
  "status": "waiting"
}' > .message-bus/locks/lean-canvas-ai-startup-validator-waiting.lock
```

### Blocker Resolution

The blocker is resolved when a response is received:

```bash
# Check for response
RESPONSE_FILE=".message-bus/responses/${REQUEST_ID}-response.json"
if [[ -f "$RESPONSE_FILE" ]]; then
  # Process response
  STATUS=$(jq -r '.status.code' "$RESPONSE_FILE")
  if [[ "$STATUS" == "completed" ]]; then
    # Remove blocker
    rm -f ".message-bus/locks/${DOMAIN}-${PROJECT}-waiting.lock"
    echo "✅ Phase unblocked: Response received"
  fi
fi
```

### Timeout Handling

```bash
# Check timeout
CREATED=$(jq -r '.created' "$BLOCKER_FILE")
TIMEOUT=$(jq -r '.timeout' "$BLOCKER_FILE")
ELAPSED=$(($(date +%s) - $(date -d "$CREATED" +%s)))

if [[ $ELAPSED -gt $TIMEOUT ]]; then
  echo "⏱️ Timeout reached, removing blocker"
  rm -f "$BLOCKER_FILE"
  exit 1
fi
```

## Claude Code Spawning

### Headless Execution Script

```bash
#!/bin/bash
# spawn-claude-code.sh

MESSAGE_FILE="$1"
DOMAIN=$(jq -r '.to.domain' "$MESSAGE_FILE")
OUTPUT_STYLE=$(jq -r '.to.output_style' "$MESSAGE_FILE")
PROJECT=$(jq -r '.to.project' "$MESSAGE_FILE")

# Change to target domain directory
cd "$HOME/GitHub/claude-projects/projects/$DOMAIN"

# Prepare Claude Code command
PROMPT=$(jq -r '.message | @json' "$MESSAGE_FILE")

# Spawn headless Claude Code via Obsidian terminal
osascript <<EOF
tell application "Obsidian"
  activate
  do shell script "claude-terminal --headless \\
    --domain '$DOMAIN' \\
    --output-style '$OUTPUT_STYLE' \\
    --project '$PROJECT' \\
    --prompt '$PROMPT' \\
    --response-dir '.message-bus/responses'"
end tell
EOF
```

## Error Handling

### Status Codes

| Code | Description | Recovery |
|------|-------------|----------|
| `completed` | Successfully processed | None needed |
| `processing` | Currently being processed | Wait |
| `failed` | Processing failed | Retry if < max_retries |
| `timeout` | Processing timeout | Retry with extended timeout |
| `invalid` | Invalid message format | Fix and resend |
| `rejected` | Domain rejected request | Check permissions |

### Retry Logic

```bash
# Retry with exponential backoff
RETRY_COUNT=$(jq -r '.metadata.retry_count' "$MESSAGE_FILE")
MAX_RETRIES=$(jq -r '.metadata.max_retries' "$MESSAGE_FILE")

if [[ $RETRY_COUNT -lt $MAX_RETRIES ]]; then
  BACKOFF=$((2 ** RETRY_COUNT * 5))
  sleep $BACKOFF

  # Increment retry count
  jq '.metadata.retry_count += 1' "$MESSAGE_FILE" > "$MESSAGE_FILE.tmp"
  mv "$MESSAGE_FILE.tmp" "$MESSAGE_FILE"

  # Move back to pending
  mv "$MESSAGE_FILE" "queue/pending/"
fi
```

## Security Considerations

1. **Domain Isolation**: Each domain can only read its own messages
2. **Output Style Validation**: Verify output-style exists before spawning
3. **Timeout Enforcement**: Automatic cleanup of stale locks
4. **Rate Limiting**: Prevent message flooding
5. **Audit Trail**: All messages logged with timestamps

## Implementation Checklist

- [ ] Create `.message-bus/` directory structure
- [ ] Implement message validation
- [ ] Create spawning script
- [ ] Add phase blocker mechanism
- [ ] Implement response handler
- [ ] Add timeout management
- [ ] Create retry logic
- [ ] Add error handling
- [ ] Implement security checks
- [ ] Create monitoring tools