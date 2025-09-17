#!/bin/bash
# post-canvas-request-research.sh - Send research request via message bus
# Triggers when lean-canvas needs deep-research assistance

set -euo pipefail

# Configuration
MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"
DOMAIN="lean-canvas"

# Extract project name (parent of 00-sprints)
CURRENT_DIR="$(pwd)"
if [[ "$CURRENT_DIR" =~ /00-sprints/ ]]; then
  # We're in a sprint directory
  PROJECT_DIR="${CURRENT_DIR%%/00-sprints/*}"
  PROJECT="${PROJECT_DIR##*/}"
  SPRINT_DIR="$CURRENT_DIR"
else
  # We're in project root
  PROJECT="${PWD##*/}"
  SPRINT_DIR="$(pwd)"
fi

# Check if research is needed (look for markers in files)
if ! grep -q "NEEDS_RESEARCH\|RESEARCH_REQUIRED\|MARKET_VALIDATION_NEEDED" *.md 2>/dev/null; then
  echo "ℹ️  No research request needed"
  exit 0
fi

echo "📤 Preparing research request for deep-research domain"

# Generate unique request ID
REQUEST_ID="lean-canvas-$(date +%s)-$(uuidgen | cut -c1-8)"
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# Extract research query from project files
if [[ -f "research-request.json" ]]; then
  RESEARCH_CONFIG=$(cat research-request.json)
else
  # Default research configuration
  RESEARCH_CONFIG='{
    "query": "Market validation and competitive analysis",
    "depth": "comprehensive",
    "focus_areas": ["market_size", "competitors", "customer_segments", "value_propositions"]
  }'
fi

# Extract sprint name
SPRINT_NAME=$(basename "$SPRINT_DIR")

# Create message
MESSAGE_FILE="$MESSAGE_BUS/queue/pending/${TIMESTAMP//:/-}-lean-canvas-${REQUEST_ID}.json"
mkdir -p "$(dirname "$MESSAGE_FILE")"

cat > "$MESSAGE_FILE" <<EOF
{
  "version": "2.0",
  "id": "$REQUEST_ID",
  "type": "request",
  "from": {
    "domain": "lean-canvas",
    "project": "$PROJECT",
    "sprint": "$SPRINT_NAME",
    "output_style": "lean-canvas"
  },
  "to": {
    "domain": "deep-research",
    "output_style": "deep-research",
    "project": "${PROJECT}-research"
  },
  "message": {
    "type": "research_request",
    "action": "market_analysis",
    "payload": $RESEARCH_CONFIG,
    "parameters": {
      "max_sources": 20,
      "confidence_threshold": 0.8,
      "time_range": "2020-2025"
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

echo "✅ Message queued: $REQUEST_ID"

# Create phase blocker
BLOCKER_FILE="$MESSAGE_BUS/locks/${DOMAIN}-${PROJECT}-waiting.lock"
cat > "$BLOCKER_FILE" <<EOF
{
  "request_id": "$REQUEST_ID",
  "domain": "$DOMAIN",
  "project": "$PROJECT",
  "created": "$TIMESTAMP",
  "timeout": 3600,
  "status": "waiting"
}
EOF

echo "🔒 Phase blocked: Waiting for research response"
echo "   Request ID: $REQUEST_ID"
echo "   Target: deep-research/${PROJECT}-research"

# Save request ID for tracking
echo "$REQUEST_ID" > ".research-request-id"

# Block phase progression
exit 2