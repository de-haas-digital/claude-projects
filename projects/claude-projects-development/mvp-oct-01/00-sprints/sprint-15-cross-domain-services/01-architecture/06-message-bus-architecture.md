# Message Bus Architecture for Cross-Domain Services

## Key Insight

Each domain runs in its own terminal (spawned by claude-terminal) but can:
- Read files from any domain location
- Write to its own domain
- Use a message bus for coordination

## Simplified Architecture

### Message Bus Design

```
projects/.message-bus/
├── requests/                    # Active service requests
│   ├── {request-id}.json       # Request details
│   └── {request-id}.lock       # Claim lock (provider)
├── responses/                   # Completed responses
│   └── {request-id}.json       # Response with result location
├── signals/                     # Event notifications
│   └── {timestamp}-{event}.signal
└── registry.json               # Service registry
```

### Service Flow (Simplified)

```mermaid
graph LR
    A[Terminal 1: Lean-Canvas] -->|Write Request| B[Message Bus]
    B -->|Poll/Hook| C[Terminal 2: Deep-Research]
    C -->|Execute in Domain| D[Deep-Research Project]
    D -->|Write Results| E[Domain Results]
    C -->|Write Response| B
    B -->|Poll/Signal| A
    A -->|Direct Read| E
```

## Key Components

### 1. Service Request (Message Bus)

```json
// .message-bus/requests/req-001.json
{
  "id": "req-001",
  "timestamp": "2025-09-16T10:00:00Z",
  "requester": {
    "domain": "lean-canvas",
    "terminal_pid": 12345,
    "working_dir": "/projects/lean-canvas/sustainable"
  },
  "service": {
    "provider": "deep-research",
    "name": "market-research"
  },
  "payload": {
    "scope": "EU sustainable packaging",
    "depth": "comprehensive"
  },
  "status": "pending"
}
```

### 2. Provider Claims Request

```bash
# Deep-research terminal polls for requests
while true; do
  for req in .message-bus/requests/*.json; do
    if [[ ! -f "${req%.json}.lock" ]]; then
      # Claim with lock
      echo $$ > "${req%.json}.lock"
      process_request "$req"
    fi
  done
  sleep 30
done
```

### 3. Results Stay in Provider Domain

```bash
# Deep-research executes and writes results locally
projects/deep-research/services/req-001/
├── 00-sprints/
│   └── sprint-01/
│       └── 99-artifacts/
│           ├── market-analysis.md
│           └── recommendations.md
└── RESULTS.md   # Summary for consumer
```

### 4. Response Points to Results

```json
// .message-bus/responses/req-001.json
{
  "id": "req-001",
  "status": "completed",
  "completed": "2025-09-17T14:00:00Z",
  "results": {
    "location": "projects/deep-research/services/req-001/",
    "files": [
      "RESULTS.md",
      "99-artifacts/market-analysis.md"
    ]
  },
  "metadata": {
    "execution_time": "28h",
    "confidence": 0.95
  }
}
```

### 5. Consumer Reads Directly

```bash
# Lean-canvas terminal reads from deep-research location
RESULTS_DIR=$(jq -r .results.location .message-bus/responses/req-001.json)
cp -r "$RESULTS_DIR"/* ./99-research/deep-research-req-001/
```

## Async Handling Patterns

### Pattern 1: Polling Command

```yaml
name: check-requests
description: Check for completed service requests
schedule: "*/5 * * * *"  # Every 5 minutes
implementation: |
  for response in .message-bus/responses/*.json; do
    req_id=$(basename $response .json)
    if [[ ! -f ".processed/$req_id" ]]; then
      process_response "$response"
      touch ".processed/$req_id"
    fi
  done
```

### Pattern 2: Signal-Based Hooks

```bash
# .claude/hooks/post-signal-request-complete.sh
#!/bin/bash
SIGNAL_FILE="$1"
REQUEST_ID=$(jq -r .request_id "$SIGNAL_FILE")

# Auto-retrieve results
/retrieve-results "$REQUEST_ID"
```

### Pattern 3: Background Monitor

```bash
# Start monitor in consumer terminal
/monitor-requests --background &

# Monitor continuously checks message bus
while true; do
  check_new_responses
  process_completed_requests
  cleanup_old_requests
  sleep 60
done
```

## Commands (Revised)

### Consumer Side

```bash
# Submit request (writes to message bus)
/request-service market-research --scope="EU packaging"
→ Creates: .message-bus/requests/req-001.json

# Check status (reads message bus)
/check-request req-001
→ Reads: .message-bus/requests/req-001.json
→ Shows: "Claimed by deep-research terminal"

# Retrieve results (copies from provider domain)
/retrieve-results req-001
→ Reads: .message-bus/responses/req-001.json
→ Copies: projects/deep-research/services/req-001/* → local
```

### Provider Side

```bash
# List pending requests (scans message bus)
/list-requests
→ Shows unclaimed requests for this domain

# Claim and process (atomic lock)
/process-request req-001
→ Creates: .message-bus/requests/req-001.lock
→ Executes: Service in provider domain
→ Writes: .message-bus/responses/req-001.json
```

## Advantages of This Design

1. **Simple**: Just a shared message directory
2. **Async-Native**: Built for terminal isolation
3. **Direct Access**: Results read directly from provider
4. **No Duplication**: Results stay in provider domain
5. **Lock-Based**: Prevents double-processing
6. **Traceable**: Complete audit trail

## Handling Async Completion

### Strategy 1: Active Polling
```bash
# Consumer polls every N minutes
*/5 * * * * /check-completed-requests
```

### Strategy 2: Push Notification
```bash
# Provider writes signal when complete
echo "completed" > .message-bus/signals/$(date +%s)-req-001-complete.signal

# Consumer hook detects signal
.claude/hooks/post-signal-*.sh
```

### Strategy 3: Status Command
```bash
# User manually checks
/status

You have 2 completed service requests:
- req-001: market-research (completed 2h ago)
- req-002: fact-checking (completed 30m ago)

Run /retrieve-results to get them.
```

## Implementation Simplicity

### Phase 1: Core Message Bus (Day 1)
- Create .message-bus structure
- Basic request/response files
- Lock mechanism

### Phase 2: Commands (Day 2)
- /request-service
- /check-request
- /retrieve-results

### Phase 3: Automation (Day 3)
- Polling hooks
- Signal detection
- Background monitors

### Phase 4: Polish (Day 4)
- Error handling
- Cleanup routines
- Status reporting

## Example: Complete Flow

```bash
# Terminal 1 (lean-canvas)
/request-service market-research --scope="EU sustainable packaging"
> Request submitted: req-001
> Provider: deep-research
> Check status: /check-request req-001

# Terminal 2 (deep-research) - running background monitor
[Monitor] New request detected: req-001
[Monitor] Claiming request...
[Monitor] Executing market-research...
[Monitor] Research project created: projects/deep-research/services/req-001
[Monitor] Running research agents...
# ... 28 hours later ...
[Monitor] Research complete
[Monitor] Writing response to message bus

# Terminal 1 (lean-canvas) - later
/check-request req-001
> Status: COMPLETED
> Results at: projects/deep-research/services/req-001
> Run: /retrieve-results req-001

/retrieve-results req-001
> Copying results from deep-research...
> ✓ Retrieved 5 files (245KB)
> Results in: 99-research/deep-research-req-001/
```

This is MUCH simpler and works with the terminal isolation model!