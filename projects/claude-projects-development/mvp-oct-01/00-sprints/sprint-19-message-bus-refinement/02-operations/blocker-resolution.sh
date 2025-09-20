#!/bin/bash
# blocker-resolution.sh - Phase blocker resolution mechanism
# This script manages the "waiting for message" phase blocker

set -euo pipefail

# Configuration
MESSAGE_BUS="${MESSAGE_BUS_DIR:-$HOME/GitHub/claude-projects/.message-bus}"
DOMAIN="${1:-}"
PROJECT="${2:-}"
ACTION="${3:-check}"  # check, create, remove, wait

# Validate inputs
if [[ -z "$DOMAIN" || -z "$PROJECT" ]]; then
  echo "Usage: $0 <domain> <project> [action]"
  echo "Actions: check, create, remove, wait"
  exit 1
fi

# Blocker file location
BLOCKER_FILE="$MESSAGE_BUS/locks/${DOMAIN}-${PROJECT}-waiting.lock"

# Functions
create_blocker() {
  local request_id="${1:-$(uuidgen)}"
  local timeout="${2:-3600}"

  if [[ -f "$BLOCKER_FILE" ]]; then
    echo "⚠️  Blocker already exists for $DOMAIN/$PROJECT"
    exit 1
  fi

  cat > "$BLOCKER_FILE" <<EOF
{
  "request_id": "$request_id",
  "domain": "$DOMAIN",
  "project": "$PROJECT",
  "created": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "timeout": $timeout,
  "status": "waiting"
}
EOF

  echo "🔒 Phase blocker created for $DOMAIN/$PROJECT"
  echo "   Request ID: $request_id"
  echo "   Timeout: ${timeout}s"
  return 0
}

check_blocker() {
  if [[ ! -f "$BLOCKER_FILE" ]]; then
    echo "✅ No active blocker for $DOMAIN/$PROJECT"
    return 0
  fi

  local request_id=$(jq -r '.request_id' "$BLOCKER_FILE")
  local created=$(jq -r '.created' "$BLOCKER_FILE")
  local timeout=$(jq -r '.timeout' "$BLOCKER_FILE")

  # Check for response
  local response_file="$MESSAGE_BUS/responses/${request_id}-response.json"
  if [[ -f "$response_file" ]]; then
    echo "📥 Response received for request $request_id"

    # Extract response details
    local status=$(jq -r '.status.code' "$response_file")
    local from_project=$(jq -r '.from.project' "$response_file")
    local from_sprint=$(jq -r '.from.sprint' "$response_file")

    echo "   Status: $status"
    echo "   From: $from_project/$from_sprint"

    if [[ "$status" == "completed" ]]; then
      # Remove blocker
      rm -f "$BLOCKER_FILE"
      echo "✅ Blocker resolved - phase can continue"
      return 0
    else
      echo "❌ Request failed with status: $status"
      rm -f "$BLOCKER_FILE"
      return 1
    fi
  fi

  # Check timeout
  local current_time=$(date +%s)
  local created_time=$(date -d "$created" +%s 2>/dev/null || date -j -f "%Y-%m-%dT%H:%M:%SZ" "$created" +%s)
  local elapsed=$((current_time - created_time))

  if [[ $elapsed -gt $timeout ]]; then
    echo "⏱️  Blocker timeout after ${elapsed}s (timeout: ${timeout}s)"
    rm -f "$BLOCKER_FILE"
    return 1
  fi

  echo "⏳ Still waiting for response (${elapsed}s elapsed of ${timeout}s timeout)"
  echo "   Request ID: $request_id"
  return 2  # Still blocked
}

remove_blocker() {
  if [[ ! -f "$BLOCKER_FILE" ]]; then
    echo "ℹ️  No blocker to remove for $DOMAIN/$PROJECT"
    return 0
  fi

  local request_id=$(jq -r '.request_id' "$BLOCKER_FILE")
  rm -f "$BLOCKER_FILE"
  echo "🔓 Blocker removed for $DOMAIN/$PROJECT (request: $request_id)"
  return 0
}

wait_for_response() {
  local poll_interval="${1:-10}"
  local max_wait="${2:-3600}"

  echo "⏳ Waiting for response..."
  echo "   Domain: $DOMAIN"
  echo "   Project: $PROJECT"
  echo "   Poll interval: ${poll_interval}s"
  echo "   Max wait: ${max_wait}s"

  local start_time=$(date +%s)
  while true; do
    # Check blocker status
    check_blocker
    local status=$?

    if [[ $status -eq 0 ]]; then
      echo "✅ Response received and processed"
      return 0
    elif [[ $status -eq 1 ]]; then
      echo "❌ Blocker failed or timed out"
      return 1
    fi

    # Check max wait
    local current_time=$(date +%s)
    local elapsed=$((current_time - start_time))
    if [[ $elapsed -gt $max_wait ]]; then
      echo "⏱️  Maximum wait time exceeded (${max_wait}s)"
      remove_blocker
      return 1
    fi

    # Wait before next check
    echo -n "."
    sleep "$poll_interval"
  done
}

# Main execution
case "$ACTION" in
  create)
    REQUEST_ID="${4:-$(uuidgen)}"
    TIMEOUT="${5:-3600}"
    create_blocker "$REQUEST_ID" "$TIMEOUT"
    ;;

  check)
    check_blocker
    exit $?
    ;;

  remove)
    remove_blocker
    ;;

  wait)
    POLL_INTERVAL="${4:-10}"
    MAX_WAIT="${5:-3600}"
    wait_for_response "$POLL_INTERVAL" "$MAX_WAIT"
    ;;

  *)
    echo "❌ Unknown action: $ACTION"
    echo "Valid actions: check, create, remove, wait"
    exit 1
    ;;
esac