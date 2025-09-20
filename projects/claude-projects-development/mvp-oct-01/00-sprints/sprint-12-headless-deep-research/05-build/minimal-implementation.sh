#!/bin/bash
# minimal-deep-research-service.sh - Minimal viable implementation

# The simplest thing that could possibly work:
# 1. Submit request (async)
# 2. Check status
# 3. Retrieve results

set -e

# Configuration
MESSAGE_BUS="${MESSAGE_BUS:-$HOME/GitHub/claude-projects/.message-bus}"
DEEP_RESEARCH_HOME="${DEEP_RESEARCH_HOME:-$HOME/GitHub/claude-projects/projects/deep-research}"

# Ensure message bus exists
mkdir -p "$MESSAGE_BUS"/{requests,responses,processing}

# Function: Submit research request
submit_research() {
    local query="$1"
    local request_id="req-$(date +%s)-$$"

    # Create request
    cat > "$MESSAGE_BUS/requests/$request_id.json" <<EOF
{
    "id": "$request_id",
    "timestamp": "$(date -Iseconds)",
    "service": "deep-research",
    "query": "$query",
    "status": "pending"
}
EOF

    echo "$request_id"
}

# Function: Process requests (runs in background)
process_requests() {
    while true; do
        for request_file in "$MESSAGE_BUS"/requests/*.json; do
            [[ -f "$request_file" ]] || continue

            local request_id=$(basename "$request_file" .json)

            # Check if already processing
            if [[ -f "$MESSAGE_BUS/processing/$request_id.lock" ]]; then
                continue
            fi

            # Check if already completed
            if [[ -f "$MESSAGE_BUS/responses/$request_id.json" ]]; then
                continue
            fi

            # Claim this request
            touch "$MESSAGE_BUS/processing/$request_id.lock"

            # Extract query
            local query=$(jq -r '.query' "$request_file")

            echo "[$(date)] Processing request $request_id: $query"

            # Spawn headless Claude in deep-research domain
            (
                cd "$DEEP_RESEARCH_HOME"

                # Build prompt for deep-research
                local prompt="Execute deep research on: $query

Create a new project and sprint following the deep-research methodology.
Use parallel execution for searches.
Generate comprehensive reports.
Work in: $DEEP_RESEARCH_HOME"

                # Execute headless
                claude -p "$prompt" \
                    --output-format stream-json \
                    > "$MESSAGE_BUS/responses/$request_id.output" 2>&1

                # Create response
                cat > "$MESSAGE_BUS/responses/$request_id.json" <<EOF
{
    "id": "$request_id",
    "status": "completed",
    "completed": "$(date -Iseconds)",
    "location": "$DEEP_RESEARCH_HOME",
    "output": "$MESSAGE_BUS/responses/$request_id.output"
}
EOF

                # Cleanup lock
                rm -f "$MESSAGE_BUS/processing/$request_id.lock"

                echo "[$(date)] Completed request $request_id"
            ) &
        done

        sleep 30
    done
}

# Function: Check status
check_status() {
    local request_id="$1"

    if [[ -f "$MESSAGE_BUS/responses/$request_id.json" ]]; then
        echo "COMPLETED"
    elif [[ -f "$MESSAGE_BUS/processing/$request_id.lock" ]]; then
        echo "PROCESSING"
    elif [[ -f "$MESSAGE_BUS/requests/$request_id.json" ]]; then
        echo "PENDING"
    else
        echo "NOT_FOUND"
    fi
}

# Function: Get results
get_results() {
    local request_id="$1"

    if [[ -f "$MESSAGE_BUS/responses/$request_id.json" ]]; then
        jq . "$MESSAGE_BUS/responses/$request_id.json"
    else
        echo "Results not available for $request_id"
        return 1
    fi
}

# Main CLI interface
case "${1:-}" in
    submit)
        shift
        REQUEST_ID=$(submit_research "$*")
        echo "Request submitted: $REQUEST_ID"
        echo "Check status: $0 status $REQUEST_ID"
        ;;

    status)
        REQUEST_ID="$2"
        STATUS=$(check_status "$REQUEST_ID")
        echo "Request $REQUEST_ID: $STATUS"

        if [[ "$STATUS" == "COMPLETED" ]]; then
            echo "Get results: $0 results $REQUEST_ID"
        fi
        ;;

    results)
        REQUEST_ID="$2"
        get_results "$REQUEST_ID"
        ;;

    process)
        echo "Starting request processor..."
        echo "Watching: $MESSAGE_BUS/requests/"
        process_requests
        ;;

    demo)
        # Complete demo flow
        echo "=== Deep Research Service Demo ==="

        # Submit request
        QUERY="sustainable packaging innovations in Europe"
        echo "Submitting research query: $QUERY"
        REQUEST_ID=$(submit_research "$QUERY")
        echo "Request ID: $REQUEST_ID"

        # Check status
        echo ""
        echo "Checking status..."
        STATUS=$(check_status "$REQUEST_ID")
        echo "Current status: $STATUS"

        # Wait a bit and check again
        echo ""
        echo "Waiting 5 seconds..."
        sleep 5
        STATUS=$(check_status "$REQUEST_ID")
        echo "Updated status: $STATUS"

        echo ""
        echo "To process requests, run in another terminal:"
        echo "  $0 process"
        echo ""
        echo "To check this request later:"
        echo "  $0 status $REQUEST_ID"
        echo "  $0 results $REQUEST_ID"
        ;;

    *)
        echo "Usage: $0 {submit|status|results|process|demo}"
        echo ""
        echo "Commands:"
        echo "  submit <query>    Submit a research request"
        echo "  status <id>       Check request status"
        echo "  results <id>      Get request results"
        echo "  process           Start processing requests (run in background)"
        echo "  demo              Run a demo flow"
        echo ""
        echo "Example:"
        echo "  # Terminal 1 - Start processor"
        echo "  $0 process &"
        echo ""
        echo "  # Terminal 2 - Submit request"
        echo "  $0 submit 'AI safety research'"
        echo "  $0 status req-123456-789"
        echo "  $0 results req-123456-789"
        ;;
esac