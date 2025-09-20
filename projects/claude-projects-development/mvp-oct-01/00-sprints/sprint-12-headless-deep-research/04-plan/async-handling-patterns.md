# Async Handling Patterns: The Waiting Problem

## The Core Challenge

**User calls deep-research service and then... what?**

The research might take hours or days. How does the caller handle this?

## Pattern Analysis

### Pattern 1: Fire and Forget (Pure Async)

```bash
# User submits request and continues working
/request-service deep-research --query="sustainability research"
> Request submitted: req-001
> Check status with: /check-request req-001

# User continues with other work...
# Hours later...
/check-request req-001
> Status: COMPLETED
> Run: /retrieve-results req-001
```

**Pros:**
- User not blocked
- Can submit multiple requests
- Natural for long-running tasks

**Cons:**
- User must remember to check
- No immediate feedback
- Requires discipline

### Pattern 2: Blocking Wait (Sync-Like)

```bash
# User waits for completion
/request-service deep-research --query="..." --wait
> Request submitted: req-001
> Status: Processing...
> [Terminal blocked, showing progress]
> ... 2 hours later ...
> Research complete!
> Results at: ./research-results/
```

**Pros:**
- Simple mental model
- Results arrive automatically
- No need to check back

**Cons:**
- Terminal blocked for hours
- Can't do other work
- Might timeout

### Pattern 3: Background Monitor (Hybrid)

```bash
# Start monitor in background
/request-service deep-research --query="..." --monitor &
> Request submitted: req-001 (monitoring in background)
> [Terminal freed immediately]

# User works normally
# When complete, notification appears
> [NOTIFICATION] Research req-001 complete!
> Run: /retrieve-results req-001
```

**Pros:**
- Non-blocking
- Automatic notification
- Terminal stays free

**Cons:**
- Background process complexity
- Notification might be missed
- Process management

### Pattern 4: Polling with Timeout (Pragmatic)

```bash
# Wait up to N minutes, then go async
/request-service deep-research --query="..." --wait-max=5m
> Request submitted: req-001
> Waiting up to 5 minutes...
> [After 5 min]
> Still processing. Check later with: /check-request req-001

# OR if completes quickly
> Waiting up to 5 minutes...
> [After 2 min]
> Complete! Results at: ./research-results/
```

**Pros:**
- Handles both quick and slow cases
- User gets immediate results if fast
- Falls back to async if slow

**Cons:**
- Arbitrary timeout choice
- Still might block too long

### Pattern 5: Progressive Results (Stream)

```bash
# Stream results as they arrive
/request-service deep-research --query="..." --stream
> Request submitted: req-001
> Phase 1/4: Planning... ✓
> Phase 2/4: Searching...
>   - Dimension 1: ✓
>   - Dimension 2: ✓
>   - Dimension 3: [in progress]
> [User can Ctrl+C anytime and resume later]
```

**Pros:**
- See progress in real-time
- Can stop/resume
- Engaging feedback

**Cons:**
- Complex implementation
- Network/connection issues
- Still ties up terminal

## Recommended Approach: Multi-Mode

**Offer ALL patterns, let user choose:**

```bash
# Default: Fire and forget
/request-service deep-research "query"

# Blocking wait
/request-service deep-research "query" --wait

# Smart wait (timeout)
/request-service deep-research "query" --wait-max=10m

# Background monitor
/request-service deep-research "query" --monitor

# Stream progress
/request-service deep-research "query" --stream
```

## Implementation Strategy

### 1. Core Async (Default)
```bash
submit_request() {
  REQUEST_ID=$(uuidgen)
  echo "$REQUEST_JSON" > ".message-bus/requests/$REQUEST_ID.json"
  echo "Request submitted: $REQUEST_ID"
  echo "Check status: /check-request $REQUEST_ID"
}
```

### 2. Add Wait Mode
```bash
submit_and_wait() {
  REQUEST_ID=$(submit_request "$1")

  while true; do
    STATUS=$(check_status "$REQUEST_ID")
    if [[ "$STATUS" == "completed" ]]; then
      retrieve_results "$REQUEST_ID"
      break
    fi
    sleep 30
  done
}
```

### 3. Add Smart Timeout
```bash
submit_with_timeout() {
  REQUEST_ID=$(submit_request "$1")
  TIMEOUT="$2"
  START=$(date +%s)

  while true; do
    STATUS=$(check_status "$REQUEST_ID")
    if [[ "$STATUS" == "completed" ]]; then
      retrieve_results "$REQUEST_ID"
      break
    fi

    NOW=$(date +%s)
    if [[ $((NOW - START)) -gt $TIMEOUT ]]; then
      echo "Timeout reached. Going async."
      echo "Check later: /check-request $REQUEST_ID"
      break
    fi

    sleep 10
  done
}
```

### 4. Background Monitor
```bash
monitor_in_background() {
  REQUEST_ID="$1"

  (
    while true; do
      STATUS=$(check_status "$REQUEST_ID")
      if [[ "$STATUS" == "completed" ]]; then
        notify_user "Research $REQUEST_ID complete!"
        break
      fi
      sleep 60
    done
  ) &

  echo "Monitor PID: $!"
}
```

## Real-World Usage Scenarios

### Scenario 1: Quick Research (Minutes)
```bash
# User can afford to wait
/request-service deep-research "quick fact check" --wait-max=10m
```

### Scenario 2: Deep Research (Hours/Days)
```bash
# Fire and forget
/request-service deep-research "comprehensive market analysis"

# Set reminder to check tomorrow
/remind-me "Check research req-001" --in=24h
```

### Scenario 3: CI/CD Pipeline
```bash
# Blocking wait with long timeout
/request-service deep-research "$TOPIC" --wait --timeout=6h || exit 1
```

### Scenario 4: Interactive Development
```bash
# Stream progress for engagement
/request-service deep-research "explore quantum computing" --stream
```

## The Answer

**There's no single right way to handle waiting!**

The solution is to:
1. **Default to async** (fire and forget) for long tasks
2. **Provide wait options** for user preference
3. **Support multiple modes** for different use cases
4. **Make status checking easy** and obvious
5. **Consider notifications** for completion

## Minimal Viable Implementation

Start with just two modes:

```bash
# Async (default)
/request-service deep-research "topic"
> Submitted: req-001
> Check: /status

# Simple status command
/status
> req-001: PROCESSING (2h elapsed)
> req-002: COMPLETED (ready to retrieve)
>
> Retrieve with: /retrieve-results <id>
```

This solves 80% of use cases with 20% of complexity!