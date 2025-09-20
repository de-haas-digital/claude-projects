# Receiver Implementation Pattern

## Overview

This document describes how target domains (like deep-research) receive and process messages from the message bus.

## Message Processing Architecture

### 1. Message Monitor

Background process that watches for new messages:

```bash
#!/bin/bash
# .message-bus/bin/message-monitor.sh

MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"
DOMAIN="deep-research"

while true; do
  # Check for messages for this domain
  for MESSAGE_FILE in "$MESSAGE_BUS/queue/pending/"*-*.json; do
    [[ ! -f "$MESSAGE_FILE" ]] && continue

    # Check if message is for this domain
    TARGET_DOMAIN=$(jq -r '.to.domain' "$MESSAGE_FILE" 2>/dev/null)
    if [[ "$TARGET_DOMAIN" != "$DOMAIN" ]]; then
      continue
    fi

    echo "📥 Processing message: $(basename "$MESSAGE_FILE")"

    # Move to processing
    PROCESSING_FILE="${MESSAGE_FILE/pending/processing}"
    mv "$MESSAGE_FILE" "$PROCESSING_FILE"

    # Spawn Claude Code to handle
    ./spawn-claude-handler.sh "$PROCESSING_FILE" &

    # Move to completed after processing
    sleep 2
    COMPLETED_FILE="${PROCESSING_FILE/processing/completed}"
    mv "$PROCESSING_FILE" "$COMPLETED_FILE"
  done

  sleep 5  # Poll interval
done
```

### 2. Claude Code Handler Spawner

```bash
#!/bin/bash
# spawn-claude-handler.sh

MESSAGE_FILE="$1"
REQUEST_ID=$(jq -r '.id' "$MESSAGE_FILE")
OUTPUT_STYLE=$(jq -r '.to.output_style' "$MESSAGE_FILE")
PROJECT=$(jq -r '.to.project' "$MESSAGE_FILE")
ACTION=$(jq -r '.message.action' "$MESSAGE_FILE")
PAYLOAD=$(jq -c '.message.payload' "$MESSAGE_FILE")

# Ensure project exists or create it
PROJECT_DIR="$HOME/GitHub/claude-projects/projects/deep-research/$PROJECT"
if [[ ! -d "$PROJECT_DIR" ]]; then
  mkdir -p "$PROJECT_DIR/00-sprints"
fi

# Create sprint for this research request
SPRINT_NUM=$(ls -d "$PROJECT_DIR/00-sprints/sprint-"* 2>/dev/null | wc -l)
SPRINT_NUM=$((SPRINT_NUM + 1))
SPRINT_NAME="sprint-$(printf "%02d" $SPRINT_NUM)-${ACTION}"
SPRINT_DIR="$PROJECT_DIR/00-sprints/$SPRINT_NAME"
mkdir -p "$SPRINT_DIR"

# Create prompt for Claude Code
PROMPT="You are receiving a message bus request from another domain.

Request ID: $REQUEST_ID
Action: $ACTION
Payload: $PAYLOAD

Please process this request according to the deep-research methodology:
1. Create appropriate sprint structure
2. Execute the research
3. Generate response with project and sprint information
4. Save response to .message-bus/responses/${REQUEST_ID}-response.json

The response must include:
- Your project name: $PROJECT
- Your sprint name: $SPRINT_NAME
- Status: completed/failed
- Research results and artifacts"

# Log the execution
LOG_FILE="$HOME/GitHub/claude-projects/.message-bus/logs/$(date +%Y%m%d-%H%M%S)-deep-research.log"
mkdir -p "$(dirname "$LOG_FILE")"

# Spawn headless Claude Code
{
  echo "Starting Claude Code for request $REQUEST_ID"
  echo "Project: $PROJECT"
  echo "Sprint: $SPRINT_NAME"
  echo "---"

  cd "$PROJECT_DIR"

  # Use Obsidian terminal to run Claude Code
  osascript <<EOF
tell application "Obsidian"
  activate
  do shell script "cd '$PROJECT_DIR' && claude-terminal \\
    --headless \\
    --domain 'deep-research' \\
    --output-style '$OUTPUT_STYLE' \\
    --prompt '$PROMPT' \\
    --request-id '$REQUEST_ID' \\
    --sprint '$SPRINT_NAME' \\
    2>&1"
end tell
EOF

} >> "$LOG_FILE" 2>&1 &

echo "🚀 Claude Code spawned for $REQUEST_ID (PID: $!)"
```

### 3. Response Generator

Add to deep-research output-style:

```markdown
## Message Bus Response Generation

When processing a message bus request, I must:

1. **Extract request information**:
   ```bash
   REQUEST_ID="${MESSAGE_BUS_REQUEST_ID}"
   FROM_DOMAIN=$(jq -r '.from.domain' request.json)
   FROM_PROJECT=$(jq -r '.from.project' request.json)
   ```

2. **Create response after completing research**:
   ```bash
   RESPONSE_FILE="$HOME/GitHub/claude-projects/.message-bus/responses/${REQUEST_ID}-response.json"

   cat > "$RESPONSE_FILE" <<EOF
   {
     "version": "2.0",
     "id": "$(uuidgen)",
     "type": "response",
     "request_id": "$REQUEST_ID",
     "from": {
       "domain": "deep-research",
       "project": "$PROJECT_NAME",
       "sprint": "$SPRINT_NAME",
       "output_style": "deep-research"
     },
     "to": {
       "domain": "$FROM_DOMAIN",
       "project": "$FROM_PROJECT"
     },
     "status": {
       "code": "completed",
       "message": "Research completed successfully"
     },
     "result": {
       "summary": "Research complete",
       "data": $(jq -c . 99-research/results.json),
       "artifacts": [
         "99-research/analysis.md",
         "99-research/sources.json"
       ]
     },
     "metadata": {
       "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
       "processing_duration": $DURATION
     }
   }
   EOF
   ```

3. **Signal completion**:
   - Save response to designated location
   - Log completion status
   - Clean up temporary files
```

### 4. Integration Hooks

```bash
#!/bin/bash
# .claude/hooks/post-research-message-bus-response.sh

# Check if this is a message bus request
if [[ -n "$MESSAGE_BUS_REQUEST_ID" ]]; then
  echo "📤 Generating message bus response"

  # Gather sprint information
  SPRINT_DIR=$(pwd)
  SPRINT_NAME=$(basename "$SPRINT_DIR")
  PROJECT_NAME=$(basename "$(dirname "$(dirname "$SPRINT_DIR")")")

  # Create response
  RESPONSE_FILE="$HOME/GitHub/claude-projects/.message-bus/responses/${MESSAGE_BUS_REQUEST_ID}-response.json"

  # Generate response JSON
  jq -n \
    --arg request_id "$MESSAGE_BUS_REQUEST_ID" \
    --arg project "$PROJECT_NAME" \
    --arg sprint "$SPRINT_NAME" \
    --arg timestamp "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
    --argjson results "$(cat 99-research/results.json 2>/dev/null || echo '{}')" \
    '{
      version: "2.0",
      id: (now | tostring),
      type: "response",
      request_id: $request_id,
      from: {
        domain: "deep-research",
        project: $project,
        sprint: $sprint,
        output_style: "deep-research"
      },
      status: {
        code: "completed",
        message: "Research completed successfully"
      },
      result: {
        data: $results,
        artifacts: (try (ls "99-research/" | split("\n")) catch [])
      },
      metadata: {
        timestamp: $timestamp
      }
    }' > "$RESPONSE_FILE"

  echo "✅ Response saved: $RESPONSE_FILE"
fi
```

## Receiver Workflow

```
┌──────────────────┐
│ Monitor Queue    │◄──┐
│ for Messages     │   │
└────────┬─────────┘   │
         │             │
    New Message?───No──┘
         │
        Yes
         │
         ▼
┌──────────────────┐
│ Validate Target  │
│ Domain & Style   │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Move to          │
│ Processing       │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Create Project/  │
│ Sprint Structure │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Spawn Headless   │
│ Claude Code      │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Execute Request  │
│ (Research/Task)  │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Generate         │
│ Response         │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Save to Response │
│ Directory        │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ Archive Message  │
│ Mark Completed   │
└──────────────────┘
```

## Environment Variables

Pass these to Claude Code:

```bash
export MESSAGE_BUS_REQUEST_ID="$REQUEST_ID"
export MESSAGE_BUS_FROM_DOMAIN="$FROM_DOMAIN"
export MESSAGE_BUS_FROM_PROJECT="$FROM_PROJECT"
export MESSAGE_BUS_ACTION="$ACTION"
export MESSAGE_BUS_SPRINT="$SPRINT_NAME"
```

## Error Handling

### Processing Failures

```bash
# Generate error response
if [[ $EXIT_CODE -ne 0 ]]; then
  cat > "$RESPONSE_FILE" <<EOF
  {
    "version": "2.0",
    "id": "$(uuidgen)",
    "type": "response",
    "request_id": "$REQUEST_ID",
    "status": {
      "code": "failed",
      "message": "Processing failed: $ERROR_MESSAGE",
      "details": {
        "exit_code": $EXIT_CODE,
        "log_file": "$LOG_FILE"
      }
    },
    "metadata": {
      "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    }
  }
EOF
fi
```

### Timeout Protection

```bash
# Set maximum processing time
timeout 3600 ./spawn-claude-handler.sh "$MESSAGE_FILE"
if [[ $? -eq 124 ]]; then
  echo "⏱️ Processing timeout for $REQUEST_ID"
  # Generate timeout response
fi
```

## Testing

### Unit Tests

```bash
# Test message validation
./test-validate-message.sh

# Test project creation
./test-create-project.sh

# Test response generation
./test-generate-response.sh
```

### Integration Test

```bash
# Test full receive and process flow
./test-receive-and-process.sh
```

## Configuration

Add to deep-research domain settings:

```json
{
  "message_bus": {
    "receiver": {
      "enabled": true,
      "poll_interval": 5,
      "max_processing_time": 3600,
      "auto_create_projects": true,
      "allowed_senders": ["lean-canvas", "app-prototyping"],
      "headless_mode": true
    }
  }
}
```

## Security

1. **Domain Validation**: Only process messages for this domain
2. **Sender Verification**: Check allowed_senders list
3. **Payload Sanitization**: Validate and escape inputs
4. **Resource Limits**: Timeout and memory constraints
5. **Audit Logging**: All actions logged with timestamps