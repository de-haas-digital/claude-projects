# Cross-Domain Message Bus

This directory facilitates asynchronous communication between domain output styles via headless Claude Code execution.

## Architecture

```
Domain A Output Style → Request → Monitor Hook → Claude -p → Domain B Output Style
```

## Structure

```
.message-bus/
├── requests/       # Pending service requests (*.json)
├── processing/     # Currently being processed
├── responses/      # Completed service responses (*.json)
├── signals/        # Event notifications (*.signal)
├── logs/          # Execution logs
├── status/        # Processing status markers
├── pids/          # Process tracking
├── registry.json   # Service catalog
└── README.md       # This file
```

## How It Works

### 1. Request Creation (Any Domain)
Output styles or agents create requests in `requests/{request-id}.json`

### 2. Automatic Processing
The `post-service-request-monitor.sh` hook:
- Monitors `requests/` directory every 10 seconds
- Claims requests with lock files
- Spawns headless Claude Code for the target domain

### 3. Headless Execution
```bash
claude -p --output-format text \
  --allowed-tools "Read Write Bash Task WebSearch TodoWrite Glob Grep"
```
This loads the target domain's output style and processes the request

### 4. Domain Processing
The target domain's output style:
- Receives the request via stdin
- Processes using its specialized agents
- Creates deliverables in target domain's project structure
- Writes response metadata to `responses/{request-id}.json`

### 5. Deliverables Location
**Important**: Actual work products are created in the target domain:
```
/projects/{target-domain}/{project-name}/
├── 00-sprints/           # Sprint work if applicable
├── 99-research/          # Research outputs
└── {custom-structure}/   # Domain-specific deliverables
```
The response JSON only contains metadata and pointers to these deliverables.

## File Formats

### Request Format
```json
{
  "id": "req-20250916-001",
  "requester": {"domain": "lean-canvas"},
  "service": {"provider": "deep-research", "name": "market-research"},
  "payload": {...},
  "status": "pending"
}
```

### Response Format
```json
{
  "id": "req-20250916-001",
  "status": "completed",
  "results": {"location": "projects/deep-research/services/req-001/"},
  "metadata": {...}
}
```

## Lock Mechanism

Prevents double-processing:
- Provider creates `{request-id}.lock` with PID
- Lock released on completion
- Stale locks cleaned after 24 hours

## Cleanup Policy

- Requests: 7 days after completion
- Responses: 30 days after creation
- Signals: 24 hours after creation
- Locks: 24 hours if stale