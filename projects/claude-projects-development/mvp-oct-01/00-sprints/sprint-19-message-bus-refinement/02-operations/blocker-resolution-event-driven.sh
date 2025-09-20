#!/bin/bash
# blocker-resolution-event-driven.sh - Event-driven phase blocker resolution
# Uses filesystem events to wake up immediately when response arrives

set -euo pipefail

# Configuration
MESSAGE_BUS="${MESSAGE_BUS_DIR:-$HOME/GitHub/claude-projects/.message-bus}"
DOMAIN="${1:-}"
PROJECT="${2:-}"
ACTION="${3:-wait-event}"  # wait-event, wait-poll, create, check, remove

# Validate inputs
if [[ -z "$DOMAIN" || -z "$PROJECT" ]]; then
  echo "Usage: $0 <domain> <project> [action]"
  echo "Actions: wait-event, wait-poll, create, check, remove"
  exit 1
fi

# Blocker file location
BLOCKER_FILE="$MESSAGE_BUS/locks/${DOMAIN}-${PROJECT}-waiting.lock"
RESPONSE_DIR="$MESSAGE_BUS/responses"

# Event-driven wait using fswatch (macOS) or inotifywait (Linux)
wait_for_response_event() {
  local max_wait="${1:-3600}"

  if [[ ! -f "$BLOCKER_FILE" ]]; then
    echo "❌ No active blocker found"
    return 1
  fi

  local request_id=$(jq -r '.request_id' "$BLOCKER_FILE")
  local response_file="$RESPONSE_DIR/${request_id}-response.json"

  echo "⏳ Waiting for response (event-driven mode)..."
  echo "   Request ID: $request_id"
  echo "   Watching: $RESPONSE_DIR"
  echo "   Max wait: ${max_wait}s"

  # Check if response already exists
  if [[ -f "$response_file" ]]; then
    echo "📥 Response already available!"
    process_response "$response_file"
    return $?
  fi

  # Create a named pipe for signaling
  local signal_pipe="/tmp/message-bus-signal-$$"
  mkfifo "$signal_pipe"

  # Cleanup on exit
  trap "rm -f $signal_pipe" EXIT

  # Start filesystem watcher in background
  if command -v fswatch >/dev/null 2>&1; then
    # macOS with fswatch
    echo "📡 Using fswatch for filesystem events"
    fswatch -1 --event Created -i "${request_id}-response\\.json" "$RESPONSE_DIR" > "$signal_pipe" 2>/dev/null &
    local watcher_pid=$!
  elif command -v inotifywait >/dev/null 2>&1; then
    # Linux with inotify-tools
    echo "📡 Using inotifywait for filesystem events"
    inotifywait -q -e create --format '%f' "$RESPONSE_DIR" | grep -q "${request_id}-response.json" > "$signal_pipe" 2>/dev/null &
    local watcher_pid=$!
  else
    echo "⚠️  No filesystem watcher available, falling back to polling"
    wait_for_response_poll 10 "$max_wait"
    return $?
  fi

  # Wait for event with timeout
  local start_time=$(date +%s)

  # Use timeout with read from named pipe
  if timeout "$max_wait" cat "$signal_pipe" >/dev/null 2>&1; then
    echo "🔔 Response detected via filesystem event!"
    kill $watcher_pid 2>/dev/null || true

    # Process the response
    if [[ -f "$response_file" ]]; then
      process_response "$response_file"
      return $?
    else
      echo "⚠️  Event fired but response file not found"
      return 1
    fi
  else
    echo "⏱️  Timeout waiting for response (${max_wait}s)"
    kill $watcher_pid 2>/dev/null || true
    remove_blocker
    return 1
  fi
}

# Alternative: Signal file approach
wait_for_response_signal() {
  local max_wait="${1:-3600}"

  if [[ ! -f "$BLOCKER_FILE" ]]; then
    echo "❌ No active blocker found"
    return 1
  fi

  local request_id=$(jq -r '.request_id' "$BLOCKER_FILE")
  local signal_file="$MESSAGE_BUS/signals/${request_id}.signal"
  local response_file="$RESPONSE_DIR/${request_id}-response.json"

  echo "⏳ Waiting for signal file..."
  echo "   Signal: $signal_file"
  echo "   Max wait: ${max_wait}s"

  # Create signals directory
  mkdir -p "$MESSAGE_BUS/signals"

  local start_time=$(date +%s)
  while true; do
    # Check for signal file
    if [[ -f "$signal_file" ]]; then
      echo "🔔 Signal received!"
      rm -f "$signal_file"

      # Check for response
      if [[ -f "$response_file" ]]; then
        process_response "$response_file"
        return $?
      else
        echo "⚠️  Signal received but no response file"
        return 1
      fi
    fi

    # Check timeout
    local current_time=$(date +%s)
    local elapsed=$((current_time - start_time))
    if [[ $elapsed -gt $max_wait ]]; then
      echo "⏱️  Timeout after ${elapsed}s"
      remove_blocker
      return 1
    fi

    # Short sleep to reduce CPU usage
    sleep 0.5
  done
}

# Process response and remove blocker
process_response() {
  local response_file="$1"

  echo "📥 Processing response: $(basename "$response_file")"

  local status=$(jq -r '.status.code' "$response_file")
  local from_project=$(jq -r '.from.project' "$response_file")
  local from_sprint=$(jq -r '.from.sprint' "$response_file")

  echo "   Status: $status"
  echo "   From: $from_project/$from_sprint"

  if [[ "$status" == "completed" ]]; then
    # Save artifacts locally if present
    local artifacts=$(jq -r '.result.artifacts[]?' "$response_file" 2>/dev/null)
    if [[ -n "$artifacts" ]]; then
      echo "📁 Artifacts available:"
      echo "$artifacts" | while read -r artifact; do
        echo "   - $artifact"
      done
    fi

    rm -f "$BLOCKER_FILE"
    echo "✅ Blocker resolved - phase can continue"
    return 0
  else
    echo "❌ Request failed with status: $status"
    rm -f "$BLOCKER_FILE"
    return 1
  fi
}

# Polling fallback
wait_for_response_poll() {
  local poll_interval="${1:-10}"
  local max_wait="${2:-3600}"

  echo "⏳ Waiting for response (polling mode)..."
  echo "   Poll interval: ${poll_interval}s"

  local start_time=$(date +%s)
  while true; do
    # Check for response
    ./blocker-resolution.sh "$DOMAIN" "$PROJECT" check
    local status=$?

    if [[ $status -ne 2 ]]; then
      return $status
    fi

    # Check timeout
    local current_time=$(date +%s)
    local elapsed=$((current_time - start_time))
    if [[ $elapsed -gt $max_wait ]]; then
      echo "⏱️  Maximum wait exceeded"
      return 1
    fi

    sleep "$poll_interval"
  done
}

# Create blocker helper
create_blocker() {
  ./blocker-resolution.sh "$DOMAIN" "$PROJECT" create "$@"
}

# Remove blocker helper
remove_blocker() {
  ./blocker-resolution.sh "$DOMAIN" "$PROJECT" remove
}

# Main execution
case "$ACTION" in
  wait-event)
    MAX_WAIT="${4:-3600}"
    wait_for_response_event "$MAX_WAIT"
    ;;

  wait-signal)
    MAX_WAIT="${4:-3600}"
    wait_for_response_signal "$MAX_WAIT"
    ;;

  wait-poll)
    POLL_INTERVAL="${4:-10}"
    MAX_WAIT="${5:-3600}"
    wait_for_response_poll "$POLL_INTERVAL" "$MAX_WAIT"
    ;;

  create|check|remove)
    shift 3  # Remove domain, project, action
    ./blocker-resolution.sh "$DOMAIN" "$PROJECT" "$ACTION" "$@"
    ;;

  *)
    echo "❌ Unknown action: $ACTION"
    echo "Valid actions: wait-event, wait-signal, wait-poll, create, check, remove"
    exit 1
    ;;
esac