#!/bin/bash
# spawn-claude-handler.sh
# Spawns headless Claude Code to process message bus requests

set -e

# Configuration
MESSAGE_BUS="${HOME}/GitHub/claude-projects/.message-bus"
REQUEST_FILE="$1"

if [[ ! -f "$REQUEST_FILE" ]]; then
    echo "❌ Request file not found: $REQUEST_FILE"
    exit 1
fi

# Extract request details
REQUEST_ID=$(basename "$REQUEST_FILE" .json)
SERVICE=$(jq -r '.service.name // .service' "$REQUEST_FILE" 2>/dev/null)
PROVIDER=$(jq -r '.service.provider // .routing.provider' "$REQUEST_FILE" 2>/dev/null)
REQUESTER=$(jq -r '.requester.domain // .routing.requester' "$REQUEST_FILE" 2>/dev/null)
PAYLOAD=$(jq -c '.payload // {}' "$REQUEST_FILE")

echo "🚀 Spawning Claude Code for request: $REQUEST_ID"
echo "   Service: $SERVICE"
echo "   Provider: $PROVIDER"
echo "   Requester: $REQUESTER"

# Create the prompt for Claude Code
PROMPT=$(cat <<EOF
You are processing a message bus request.

Request ID: $REQUEST_ID
Service: $SERVICE
Provider Domain: $PROVIDER
Requester Domain: $REQUESTER
Payload: $PAYLOAD

Please process this request according to the $PROVIDER domain's capabilities.

After processing, write a response to:
$MESSAGE_BUS/responses/${REQUEST_ID}-response.json

The response should include:
- status: "completed" or "failed"
- results: Any data or artifacts created
- metadata: Processing information

Use the appropriate agent or workflow for service "$SERVICE".
EOF
)

# Create log file
LOG_DIR="$MESSAGE_BUS/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/$(date +%Y%m%d-%H%M%S)-${REQUEST_ID}.log"

# Navigate to the provider domain's directory
DOMAIN_DIR="${HOME}/GitHub/claude-projects/projects/${PROVIDER}"
if [[ ! -d "$DOMAIN_DIR" ]]; then
    echo "⚠️  Creating domain directory: $DOMAIN_DIR"
    mkdir -p "$DOMAIN_DIR"
fi

cd "$DOMAIN_DIR"

# Spawn Claude Code in headless mode
echo "📝 Logging to: $LOG_FILE"
echo "🔄 Executing Claude Code in headless mode..."

{
    echo "=== Claude Code Headless Execution ==="
    echo "Request ID: $REQUEST_ID"
    echo "Started: $(date)"
    echo "Working Directory: $(pwd)"
    echo "----------------------------------------"

    # Execute Claude Code with the prompt
    # Using -p for print mode (headless/non-interactive)
    echo "$PROMPT" | claude -p --output-format text 2>&1

    EXIT_CODE=$?
    echo "----------------------------------------"
    echo "Completed: $(date)"
    echo "Exit Code: $EXIT_CODE"

    if [[ $EXIT_CODE -eq 0 ]]; then
        echo "✅ Request processed successfully"

        # Update request status
        echo "completed" > "$MESSAGE_BUS/status/${REQUEST_ID}.status"
    else
        echo "❌ Request processing failed"

        # Update request status
        echo "failed" > "$MESSAGE_BUS/status/${REQUEST_ID}.status"

        # Create error response
        cat > "$MESSAGE_BUS/responses/${REQUEST_ID}-response.json" <<ERROR_RESPONSE
{
  "request_id": "$REQUEST_ID",
  "status": "failed",
  "error": "Claude Code execution failed with exit code $EXIT_CODE",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "log_file": "$LOG_FILE"
}
ERROR_RESPONSE
    fi
} >> "$LOG_FILE" 2>&1 &

# Get the background process PID
BG_PID=$!
echo "🔧 Background process PID: $BG_PID"

# Save PID for monitoring
echo "$BG_PID" > "$MESSAGE_BUS/pids/${REQUEST_ID}.pid"

# Move request to processing
PROCESSING_DIR="$MESSAGE_BUS/processing"
mkdir -p "$PROCESSING_DIR"
mv "$REQUEST_FILE" "$PROCESSING_DIR/"

echo "✅ Claude Code spawned successfully"
echo "   Monitor progress in: $LOG_FILE"
echo "   Check status: cat $MESSAGE_BUS/status/${REQUEST_ID}.status"