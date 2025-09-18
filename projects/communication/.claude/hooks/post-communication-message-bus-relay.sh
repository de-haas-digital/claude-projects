#!/bin/bash
# post-communication-message-bus-relay.sh
# Classification: Domain (Private)
# Event: PostToolUse
# Purpose: Cross-domain event publishing via message bus
# Domain: communication
# Performance: <3 seconds
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Sprint 56 timeout enforcement (compatible with macOS)
# Try timeout command, fall back to direct execution
if command -v timeout >/dev/null 2>&1; then
  TIMEOUT_CMD="timeout 3"
elif command -v gtimeout >/dev/null 2>&1; then
  TIMEOUT_CMD="gtimeout 3"
else
  # Fallback for macOS - no timeout, just run directly
  TIMEOUT_CMD=""
fi

$TIMEOUT_CMD bash -c '
  # Main message bus relay logic with 3-second limit

  # Check if this is a Write tool operation
  if [[ "$1" != "Write" ]]; then
    exit 0  # Only process Write operations
  fi

  # Extract tool parameters and file information
  TOOL_NAME="$1"
  TOOL_PARAMS="$2"
  TOOL_OUTPUT="$3"

  # Message bus configuration
  MESSAGE_BUS_DIR="/tmp/claude-projects-message-bus"
  EVENT_LOG="$MESSAGE_BUS_DIR/events.log"

  # Ensure message bus directory exists
  mkdir -p "$MESSAGE_BUS_DIR"

  # Initialize event log if it doesn'\''t exist
  if [[ ! -f "$EVENT_LOG" ]]; then
    echo "# Claude Projects Message Bus Event Log" > "$EVENT_LOG"
    echo "# Format: timestamp|domain|event|data" >> "$EVENT_LOG"
  fi

  # Function to publish event to message bus
  publish_event() {
    local domain="$1"
    local event="$2"
    local data="$3"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")

    echo "$timestamp|$domain|$event|$data" >> "$EVENT_LOG"

    # Create domain-specific event file for subscribers
    local event_file="$MESSAGE_BUS_DIR/${domain}-${event//\//-}.event"
    echo "{\"timestamp\":\"$timestamp\",\"domain\":\"$domain\",\"event\":\"$event\",\"data\":\"$data\"}" > "$event_file"
  }

  # Function to check for subscribed events
  check_subscriptions() {
    local events=("deep-research/insight.discovered" "lean-canvas/segment.updated" "deep-research/competitor.analyzed")

    for event in "${events[@]}"; do
      local event_file="$MESSAGE_BUS_DIR/${event//\//-}.event"
      if [[ -f "$event_file" && -s "$event_file" ]]; then
        local event_data=$(cat "$event_file")
        echo "Processing subscribed event: $event_data" >&2
        # Process the event data as needed
        # For now, just log that we received it
        publish_event "communication" "subscription.processed" "$event"
      fi
    done
  }

  # Detect communication content creation
  if [[ -n "$TOOL_PARAMS" ]]; then
    # Extract file path and content information
    local file_path=""
    local content=""

    # Parse tool parameters to extract file information
    if [[ "$TOOL_PARAMS" =~ file_path.*\"([^\"]+)\" ]]; then
      file_path="${BASH_REMATCH[1]}"
    fi

    if [[ "$TOOL_PARAMS" =~ content.*\"([^\"]+)\" ]]; then
      content="${BASH_REMATCH[1]}"
    fi

    # Detect communication-related content
    if [[ "$file_path" =~ (message|communication|campaign|segment) ]] ||
       [[ "$content" =~ (message|communication|campaign|effectiveness|metrics) ]]; then

      # Extract message metadata
      local segment="unknown"
      local type="general"
      local effectiveness="pending"

      # Simple metadata extraction
      if [[ "$content" =~ segment[[:space:]]*[:\=][[:space:]]*([a-zA-Z0-9_-]+) ]]; then
        segment="${BASH_REMATCH[1]}"
      fi

      if [[ "$content" =~ type[[:space:]]*[:\=][[:space:]]*([a-zA-Z0-9_-]+) ]]; then
        type="${BASH_REMATCH[1]}"
      fi

      if [[ "$content" =~ effectiveness[[:space:]]*[:\=][[:space:]]*([0-9.]+) ]]; then
        effectiveness="${BASH_REMATCH[1]}"
      fi

      # Publish communication events
      publish_event "communication" "message.created" "{\"segment\":\"$segment\",\"type\":\"$type\",\"effectiveness\":\"$effectiveness\",\"file\":\"$file_path\"}"

      # If performance metrics are detected, publish performance event
      if [[ "$content" =~ (metrics|performance|conversion|engagement) ]]; then
        local campaign=$(basename "$file_path" .md)
        publish_event "communication" "performance.measured" "{\"campaign\":\"$campaign\",\"metrics\":\"detected\",\"file\":\"$file_path\"}"
      fi

      echo "Communication events published to message bus" >&2
    fi
  fi

  # Check for subscribed events
  check_subscriptions

' "$@"

# Always exit 0 (non-blocking async operation)
exit 0