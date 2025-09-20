#!/bin/bash
# spawn-claude-code.sh - Spawn headless Claude Code to process message bus requests

set -euo pipefail

# Configuration
MESSAGE_BUS="${MESSAGE_BUS_DIR:-$HOME/GitHub/claude-projects/.message-bus}"
CLAUDE_PROJECTS="$HOME/GitHub/claude-projects"

# Check arguments
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <message-file>"
  echo "Spawns a headless Claude Code instance to process a message bus request"
  exit 1
fi

MESSAGE_FILE="$1"

# Validate message file
if [[ ! -f "$MESSAGE_FILE" ]]; then
  echo "❌ Message file not found: $MESSAGE_FILE"
  exit 1
fi

# Extract message details
REQUEST_ID=$(jq -r '.id' "$MESSAGE_FILE")
TARGET_DOMAIN=$(jq -r '.to.domain' "$MESSAGE_FILE")
OUTPUT_STYLE=$(jq -r '.to.output_style' "$MESSAGE_FILE")
PROJECT_NAME=$(jq -r '.to.project' "$MESSAGE_FILE")
ACTION=$(jq -r '.message.action' "$MESSAGE_FILE")
PAYLOAD=$(jq -c '.message.payload' "$MESSAGE_FILE")
PARAMETERS=$(jq -c '.message.parameters' "$MESSAGE_FILE")
FROM_DOMAIN=$(jq -r '.from.domain' "$MESSAGE_FILE")
FROM_PROJECT=$(jq -r '.from.project' "$MESSAGE_FILE")

echo "📋 Processing message bus request"
echo "   Request ID: $REQUEST_ID"
echo "   From: $FROM_DOMAIN/$FROM_PROJECT"
echo "   To: $TARGET_DOMAIN/$PROJECT_NAME"
echo "   Action: $ACTION"

# Ensure target domain exists
DOMAIN_DIR="$CLAUDE_PROJECTS/projects/$TARGET_DOMAIN"
if [[ ! -d "$DOMAIN_DIR" ]]; then
  echo "❌ Target domain not found: $TARGET_DOMAIN"
  exit 1
fi

# Create or locate project
PROJECT_DIR="$DOMAIN_DIR/$PROJECT_NAME"
if [[ ! -d "$PROJECT_DIR" ]]; then
  echo "📁 Creating new project: $PROJECT_NAME"
  mkdir -p "$PROJECT_DIR/00-sprints"
  mkdir -p "$PROJECT_DIR/00-pm"
  mkdir -p "$PROJECT_DIR/99-research"
fi

# Determine sprint name
cd "$PROJECT_DIR"
if [[ -d "00-sprints" ]]; then
  SPRINT_NUM=$(ls -d 00-sprints/sprint-* 2>/dev/null | wc -l | xargs)
  SPRINT_NUM=$((SPRINT_NUM + 1))
else
  SPRINT_NUM=1
fi
SPRINT_NAME="sprint-$(printf "%02d" $SPRINT_NUM)-${ACTION//_/-}"
SPRINT_DIR="00-sprints/$SPRINT_NAME"

echo "📂 Sprint: $SPRINT_NAME"

# Create sprint structure
mkdir -p "$SPRINT_DIR"
cat > "$SPRINT_DIR/.ceremony-state.json" <<EOF
{
  "sprint": "$SPRINT_NAME",
  "phase": "01-execution",
  "status": "active",
  "created": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "message_bus": {
    "request_id": "$REQUEST_ID",
    "from_domain": "$FROM_DOMAIN",
    "from_project": "$FROM_PROJECT",
    "action": "$ACTION"
  }
}
EOF

# Prepare the prompt for Claude Code
PROMPT="You are processing a message bus request from the $FROM_DOMAIN domain.

## Request Details
- Request ID: $REQUEST_ID
- From: $FROM_DOMAIN/$FROM_PROJECT
- Action: $ACTION
- Current Sprint: $SPRINT_NAME

## Payload
\`\`\`json
$PAYLOAD
\`\`\`

## Parameters
\`\`\`json
$PARAMETERS
\`\`\`

## Your Tasks

1. Process this request according to the $TARGET_DOMAIN methodology
2. Execute the requested action: $ACTION
3. Save results to 99-research/ directory
4. Generate a message bus response

## Response Generation

After completing the work, create the response file at:
\`$HOME/GitHub/claude-projects/.message-bus/responses/${REQUEST_ID}-response.json\`

The response must include:
- Your domain: $TARGET_DOMAIN
- Your project: $PROJECT_NAME
- Your sprint: $SPRINT_NAME
- Status: completed or failed
- Result data with any artifacts created

Use this template:
\`\`\`json
{
  \"version\": \"2.0\",
  \"id\": \"<generate-uuid>\",
  \"type\": \"response\",
  \"request_id\": \"$REQUEST_ID\",
  \"from\": {
    \"domain\": \"$TARGET_DOMAIN\",
    \"project\": \"$PROJECT_NAME\",
    \"sprint\": \"$SPRINT_NAME\",
    \"output_style\": \"$OUTPUT_STYLE\"
  },
  \"to\": {
    \"domain\": \"$FROM_DOMAIN\",
    \"project\": \"$FROM_PROJECT\"
  },
  \"status\": {
    \"code\": \"completed\",
    \"message\": \"Request processed successfully\"
  },
  \"result\": {
    \"summary\": \"<brief-summary>\",
    \"data\": <result-data>,
    \"artifacts\": [<list-of-created-files>]
  },
  \"metadata\": {
    \"timestamp\": \"<current-timestamp>\",
    \"processing_duration\": <seconds>
  }
}
\`\`\`

Remember to create the signal file to wake up the sender:
\`touch $HOME/GitHub/claude-projects/.message-bus/signals/${REQUEST_ID}.signal\`
"

# Log file for this execution
LOG_DIR="$MESSAGE_BUS/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/$(date +%Y%m%d-%H%M%S)-${TARGET_DOMAIN}-${REQUEST_ID}.log"

# Create execution script for Obsidian terminal
EXEC_SCRIPT="/tmp/claude-exec-${REQUEST_ID}.sh"
cat > "$EXEC_SCRIPT" <<'SCRIPT'
#!/bin/bash
set -euo pipefail

# Environment for Claude Code
export MESSAGE_BUS_REQUEST_ID="REQUEST_ID_PLACEHOLDER"
export MESSAGE_BUS_FROM_DOMAIN="FROM_DOMAIN_PLACEHOLDER"
export MESSAGE_BUS_FROM_PROJECT="FROM_PROJECT_PLACEHOLDER"
export MESSAGE_BUS_ACTION="ACTION_PLACEHOLDER"
export MESSAGE_BUS_SPRINT="SPRINT_NAME_PLACEHOLDER"

# Change to project directory
cd "PROJECT_DIR_PLACEHOLDER"

# Execute Claude Code
claude-code --output-style "OUTPUT_STYLE_PLACEHOLDER" <<'PROMPT_EOF'
PROMPT_PLACEHOLDER
PROMPT_EOF

# Check if response was created
RESPONSE_FILE="$HOME/GitHub/claude-projects/.message-bus/responses/${MESSAGE_BUS_REQUEST_ID}-response.json"
if [[ -f "$RESPONSE_FILE" ]]; then
  echo "✅ Response generated successfully"
  # Create signal file
  touch "$HOME/GitHub/claude-projects/.message-bus/signals/${MESSAGE_BUS_REQUEST_ID}.signal"
else
  echo "❌ No response generated"
  exit 1
fi
SCRIPT

# Replace placeholders
sed -i.bak \
  -e "s|REQUEST_ID_PLACEHOLDER|$REQUEST_ID|g" \
  -e "s|FROM_DOMAIN_PLACEHOLDER|$FROM_DOMAIN|g" \
  -e "s|FROM_PROJECT_PLACEHOLDER|$FROM_PROJECT|g" \
  -e "s|ACTION_PLACEHOLDER|$ACTION|g" \
  -e "s|SPRINT_NAME_PLACEHOLDER|$SPRINT_NAME|g" \
  -e "s|PROJECT_DIR_PLACEHOLDER|$PROJECT_DIR|g" \
  -e "s|OUTPUT_STYLE_PLACEHOLDER|$OUTPUT_STYLE|g" \
  -e "s|PROMPT_PLACEHOLDER|$PROMPT|g" \
  "$EXEC_SCRIPT"

chmod +x "$EXEC_SCRIPT"

# Execute via Obsidian terminal (headless)
echo "🚀 Spawning headless Claude Code..."
echo "   Script: $EXEC_SCRIPT"
echo "   Log: $LOG_FILE"

# Use AppleScript to trigger Obsidian terminal
osascript <<APPLESCRIPT
tell application "Obsidian"
  activate
  do shell script "cd '$PROJECT_DIR' && '$EXEC_SCRIPT' > '$LOG_FILE' 2>&1 &"
end tell
APPLESCRIPT

# Get the process ID
CLAUDE_PID=$(pgrep -n -f "claude-exec-${REQUEST_ID}")

if [[ -n "$CLAUDE_PID" ]]; then
  echo "✅ Claude Code spawned (PID: $CLAUDE_PID)"
  echo "   Monitoring log: tail -f $LOG_FILE"
else
  echo "⚠️  Could not determine Claude Code PID"
fi

# Move message to processing
PROCESSING_FILE="${MESSAGE_FILE/pending/processing}"
if [[ "$MESSAGE_FILE" != "$PROCESSING_FILE" ]]; then
  mv "$MESSAGE_FILE" "$PROCESSING_FILE"
fi

echo "📝 Request is being processed..."
echo "   Check response at: $MESSAGE_BUS/responses/${REQUEST_ID}-response.json"