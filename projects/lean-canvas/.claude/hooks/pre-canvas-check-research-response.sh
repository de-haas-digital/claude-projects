#!/bin/bash
# pre-canvas-check-research-response.sh - Check for research responses
# Runs before phase transitions to see if research has completed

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
else
  # We're in project root
  PROJECT="${PWD##*/}"
fi

# Check if we're waiting for research
BLOCKER_FILE="$MESSAGE_BUS/locks/${DOMAIN}-${PROJECT}-waiting.lock"
if [[ ! -f "$BLOCKER_FILE" ]]; then
  # No active research request
  exit 0
fi

echo "🔍 Checking for research response..."

# Get request ID
REQUEST_ID=$(jq -r '.request_id' "$BLOCKER_FILE")
CREATED=$(jq -r '.created' "$BLOCKER_FILE")
TIMEOUT=$(jq -r '.timeout' "$BLOCKER_FILE")

# Check for response
RESPONSE_FILE="$MESSAGE_BUS/responses/${REQUEST_ID}-response.json"
if [[ -f "$RESPONSE_FILE" ]]; then
  echo "📥 Research response received!"

  # Process response
  STATUS=$(jq -r '.status.code' "$RESPONSE_FILE")
  FROM_PROJECT=$(jq -r '.from.project' "$RESPONSE_FILE")
  FROM_SPRINT=$(jq -r '.from.sprint' "$RESPONSE_FILE")

  echo "   Status: $STATUS"
  echo "   From: deep-research/$FROM_PROJECT/$FROM_SPRINT"

  if [[ "$STATUS" == "completed" ]]; then
    # Extract and save research results
    mkdir -p "99-research"

    # Save the full response
    cp "$RESPONSE_FILE" "99-research/research-response.json"

    # Extract key data
    jq -r '.result.data' "$RESPONSE_FILE" > "99-research/market-analysis.json" 2>/dev/null || true

    # Extract summary
    jq -r '.result.summary' "$RESPONSE_FILE" > "99-research/research-summary.md" 2>/dev/null || true

    # List artifacts
    echo "📁 Research artifacts received:"
    jq -r '.result.artifacts[]?' "$RESPONSE_FILE" 2>/dev/null | while read -r artifact; do
      echo "   - $artifact"
    done

    # Remove blocker
    rm -f "$BLOCKER_FILE"

    # Clean up request ID file
    rm -f ".research-request-id"

    # Archive response
    ARCHIVE_FILE="$MESSAGE_BUS/queue/completed/$(date +%Y%m%d-%H%M%S)-${REQUEST_ID}-completed.json"
    mv "$RESPONSE_FILE" "$ARCHIVE_FILE"

    echo "✅ Research integrated successfully!"
    echo "📂 Results saved to 99-research/"

    # Allow phase to continue
    exit 0
  else
    echo "❌ Research failed with status: $STATUS"

    # Save error details
    jq -r '.status.message' "$RESPONSE_FILE" > "99-research/research-error.txt" 2>/dev/null || true

    # Remove blocker to unblock but log failure
    rm -f "$BLOCKER_FILE"
    rm -f ".research-request-id"

    echo "⚠️  Continuing without research results"
    exit 0
  fi
fi

# Check timeout
CURRENT_TIME=$(date +%s)
# Handle both GNU date (Linux) and BSD date (macOS)
if date --version >/dev/null 2>&1; then
  # GNU date
  CREATED_TIME=$(date -d "$CREATED" +%s)
else
  # BSD date (macOS)
  CREATED_TIME=$(date -j -f "%Y-%m-%dT%H:%M:%SZ" "$CREATED" +%s 2>/dev/null || echo "$CURRENT_TIME")
fi
ELAPSED=$((CURRENT_TIME - CREATED_TIME))

if [[ $ELAPSED -gt $TIMEOUT ]]; then
  echo "⏱️  Research request timed out after ${ELAPSED}s"

  # Remove blocker
  rm -f "$BLOCKER_FILE"
  rm -f ".research-request-id"

  echo "⚠️  Continuing without research results"
  exit 0
fi

# Still waiting
REMAINING=$((TIMEOUT - ELAPSED))
echo "⏳ Still waiting for research response"
echo "   Request ID: $REQUEST_ID"
echo "   Elapsed: ${ELAPSED}s / ${TIMEOUT}s"
echo "   Remaining: ${REMAINING}s"

# Block phase progression
exit 2