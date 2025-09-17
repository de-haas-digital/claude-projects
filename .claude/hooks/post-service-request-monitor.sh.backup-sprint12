#!/bin/bash
# post-service-request-monitor.sh
# Classification: Framework (Public)
# Event: Post
# Purpose: Monitor message bus for incoming service requests
# Performance: Continuous background process

set -e

# Configuration
MESSAGE_BUS="${HOME}/GitHub/claude-projects/.message-bus"
# Extract domain from current directory path
# Handle both domain root and subdirectories
CURRENT_PATH=$(pwd)
if [[ "$CURRENT_PATH" == */projects/* ]]; then
    # Extract domain from projects/{domain}/...
    DOMAIN=$(echo "$CURRENT_PATH" | sed 's|.*/projects/\([^/]*\).*|\1|')
else
    DOMAIN=$(basename $(pwd))
fi
CHECK_INTERVAL=30  # seconds
LOCKFILE_TTL=86400  # 24 hours in seconds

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
        return 1  # No lock
    fi

    local lock_age=$(($(date +%s) - $(stat -f %m "$lockfile" 2>/dev/null || stat -c %Y "$lockfile" 2>/dev/null)))
    if [[ $lock_age -gt $LOCKFILE_TTL ]]; then
        return 0  # Stale
    fi
    return 1  # Fresh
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
            return  # Already claimed
        fi
    fi

    # Read request
    local provider=$(jq -r '.service.provider' "$request_file" 2>/dev/null)
    local service=$(jq -r '.service.name' "$request_file" 2>/dev/null)

    # Check if this request is for our domain
    if [[ "$provider" != "$DOMAIN" ]]; then
        return  # Not for us
    fi

    echo "📥 New request detected: $request_id"
    echo "   Service: $service"
    echo "   From: $(jq -r '.requester.domain' "$request_file")"

    # Claim the request with a lock
    echo $$ > "$lockfile"
    echo "🔒 Request claimed with PID $$"

    # Signal that we've claimed it (optional)
    local signal_file="$MESSAGE_BUS/signals/$(date +%s)-$request_id-claimed.signal"
    echo "{\"event\": \"claimed\", \"request_id\": \"$request_id\", \"provider\": \"$DOMAIN\"}" > "$signal_file"

    # Here you would normally trigger the actual service execution
    # For now, we'll just log it
    echo "🚀 TODO: Execute service '$service' for request $request_id"
    echo "   Hint: Use Task tool to invoke appropriate domain agent"

    # Example completion (would be done by the actual service)
    # write_response "$request_id" "completed" "projects/$DOMAIN/services/$request_id"
}

# Function to write a response (called after service completion)
write_response() {
    local request_id="$1"
    local status="$2"
    local results_location="$3"

    local response_file="$MESSAGE_BUS/responses/$request_id.json"

    cat > "$response_file" <<EOF
{
  "id": "$request_id",
  "status": "$status",
  "completed": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "results": {
    "location": "$results_location",
    "files": []
  },
  "metadata": {
    "provider": "$DOMAIN",
    "execution_time": "unknown"
  }
}
EOF

    echo "✅ Response written for $request_id"

    # Clean up lock
    rm -f "$MESSAGE_BUS/requests/${request_id}.lock"
}

# Main monitoring loop
monitor_requests() {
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
    echo $! > "/tmp/service-monitor-$DOMAIN.pid"
    echo "📝 Monitor PID saved to /tmp/service-monitor-$DOMAIN.pid"
else
    echo "ℹ️  Run with --background to start continuous monitoring"
    echo "   Checking once for demonstration..."

    # Single check for demonstration
    for request in "$MESSAGE_BUS"/requests/*.json; do
        if [[ -f "$request" ]]; then
            provider=$(jq -r '.service.provider' "$request" 2>/dev/null)
            if [[ "$provider" == "$DOMAIN" ]]; then
                echo "📌 Found request for our domain: $(basename "$request" .json)"
            fi
        fi
    done

    if ! ls "$MESSAGE_BUS"/requests/*.json >/dev/null 2>&1; then
        echo "📭 No pending requests"
    fi
fi

exit 0