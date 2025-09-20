#!/bin/bash
# post-service-request-monitor.sh - FIXED VERSION V3
# Now spawns Claude Code with proper tool permissions using --allowed-tools
# Classification: Framework (Public)
# Event: Post
# Purpose: Monitor message bus and spawn Claude Code for requests

set -e

# Configuration
MESSAGE_BUS="${HOME}/GitHub/claude-projects/.message-bus"
CURRENT_PATH=$(pwd)
if [[ "$CURRENT_PATH" == */projects/* ]]; then
    DOMAIN=$(echo "$CURRENT_PATH" | sed 's|.*/projects/\([^/]*\).*|\1|')
else
    DOMAIN=$(basename $(pwd))
fi
CHECK_INTERVAL=30
LOCKFILE_TTL=86400

# Ensure message bus exists
if [[ ! -d "$MESSAGE_BUS" ]]; then
    echo "⚠️ Message bus not found at $MESSAGE_BUS"
    exit 0
fi

echo "📡 Starting service request monitor for domain: $DOMAIN"

# Function to check if a lock is stale
is_lock_stale() {
    local lockfile="$1"
    if [[ ! -f "$lockfile" ]]; then
        return 1
    fi

    local lock_age=$(($(date +%s) - $(stat -f %m "$lockfile" 2>/dev/null || stat -c %Y "$lockfile" 2>/dev/null)))
    if [[ $lock_age -gt $LOCKFILE_TTL ]]; then
        return 0
    fi
    return 1
}

# Function to spawn Claude Code for a request
spawn_claude() {
    local request_file="$1"
    local request_id="$2"
    local service="$3"

    echo "🚀 Spawning headless Claude Code for request $request_id"

    # Create the prompt
    local prompt="Process message bus request $request_id:
Service: $service
Payload: $(jq -c '.payload // {}' "$request_file")

Please execute the appropriate workflow for this service.
Write response to: $MESSAGE_BUS/responses/${request_id}-response.json

Include in response:
- status: completed or failed
- results: data and artifacts created
- metadata: processing information"

    # Create directories
    mkdir -p "$MESSAGE_BUS/logs" "$MESSAGE_BUS/status" "$MESSAGE_BUS/pids"

    # Log file
    local log_file="$MESSAGE_BUS/logs/$(date +%Y%m%d-%H%M%S)-${request_id}.log"

    # Navigate to domain directory
    local domain_dir="${HOME}/GitHub/claude-projects/projects/${DOMAIN}"
    if [[ ! -d "$domain_dir" ]]; then
        mkdir -p "$domain_dir"
    fi

    # Spawn Claude Code in background
    (
        cd "$domain_dir"
        {
            echo "=== Claude Code Headless Execution ==="
            echo "Request ID: $request_id"
            echo "Service: $service"
            echo "Started: $(date)"
            echo "Working Directory: $(pwd)"
            echo "----------------------------------------"

            # Execute Claude Code with -p for headless mode
            # Use --allowed-tools to enable all tools needed
            echo "$prompt" | claude -p \
                --output-format text \
                --allowed-tools "Read Write Bash Task WebSearch TodoWrite Glob Grep" \
                2>&1

            EXIT_CODE=$?
            echo "----------------------------------------"
            echo "Exit Code: $EXIT_CODE"
            echo "Completed: $(date)"

            if [[ $EXIT_CODE -eq 0 ]]; then
                echo "completed" > "$MESSAGE_BUS/status/${request_id}.status"
            else
                echo "failed" > "$MESSAGE_BUS/status/${request_id}.status"
            fi
        } >> "$log_file" 2>&1
    ) &

    local bg_pid=$!
    echo "$bg_pid" > "$MESSAGE_BUS/pids/${request_id}.pid"
    echo "✅ Spawned with PID: $bg_pid"
    echo "📝 Log: $log_file"
}

# Function to process a request
process_request() {
    local request_file="$1"
    local request_id=$(basename "$request_file" .json)
    local lockfile="${request_file%.json}.lock"

    # Check if already locked
    if [[ -f "$lockfile" ]]; then
        if is_lock_stale "$lockfile"; then
            echo "🔓 Removing stale lock for $request_id"
            rm -f "$lockfile"
        else
            return
        fi
    fi

    # Read request fields (support multiple formats)
    local provider=$(jq -r '.service.provider // .routing.provider // .provider' "$request_file" 2>/dev/null)
    local service=$(jq -r '.service.name // .routing.service // .service' "$request_file" 2>/dev/null)

    # Check if this request is for our domain
    if [[ "$provider" != "$DOMAIN" && "$provider" != "null" && -n "$provider" ]]; then
        return
    fi

    echo "📥 Processing request: $request_id"
    echo "   Service: $service"
    echo "   From: $(jq -r '.requester.domain // .routing.requester // "unknown"' "$request_file")"

    # Claim the request
    echo $$ > "$lockfile"
    echo "🔒 Request claimed"

    # Signal claiming
    local signal_file="$MESSAGE_BUS/signals/$(date +%s)-$request_id-claimed.signal"
    mkdir -p "$MESSAGE_BUS/signals"
    echo "{\"event\": \"claimed\", \"request_id\": \"$request_id\", \"provider\": \"$DOMAIN\"}" > "$signal_file"

    # SPAWN CLAUDE CODE IN HEADLESS MODE WITH TOOLS
    spawn_claude "$request_file" "$request_id" "$service"

    # Move to processing
    mkdir -p "$MESSAGE_BUS/processing"
    mv "$request_file" "$MESSAGE_BUS/processing/"
}

# Main monitoring loop
monitor_requests() {
    mkdir -p "$MESSAGE_BUS/status" "$MESSAGE_BUS/pids" "$MESSAGE_BUS/logs"

    while true; do
        # Check for new requests
        for request in "$MESSAGE_BUS"/requests/*.json; do
            if [[ -f "$request" ]]; then
                process_request "$request"
            fi
        done

        # Sleep before next check
        sleep $CHECK_INTERVAL
    done
}

# Check if we should run in background
if [[ "$1" == "--background" ]]; then
    echo "🔄 Starting background monitor (PID: $$)"
    monitor_requests &
    MONITOR_PID=$!
    echo $MONITOR_PID > "/tmp/service-monitor-$DOMAIN.pid"
    echo "📝 Monitor PID saved to /tmp/service-monitor-$DOMAIN.pid"
    echo ""
    echo "✅ Message bus monitor running"
    echo "   Checking every ${CHECK_INTERVAL}s for requests"
    echo "   Claude Code will be spawned in headless mode with tools enabled"
else
    echo "ℹ️  Run with --background to start continuous monitoring"
    echo "   Checking once for demonstration..."

    # Single check for demonstration
    for request in "$MESSAGE_BUS"/requests/*.json; do
        if [[ -f "$request" ]]; then
            provider=$(jq -r '.service.provider // .routing.provider // .provider' "$request" 2>/dev/null)
            if [[ "$provider" == "$DOMAIN" || "$provider" == "null" || -z "$provider" ]]; then
                echo "📌 Found request for our domain: $(basename "$request" .json)"
                echo "   Would spawn Claude Code in headless mode with:"
                echo "   claude -p --allowed-tools 'Read Write Bash Task' < prompt.txt"
            fi
        fi
    done

    if ! ls "$MESSAGE_BUS"/requests/*.json >/dev/null 2>&1; then
        echo "📭 No pending requests"
    fi
fi

exit 0