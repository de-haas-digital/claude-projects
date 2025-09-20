# Request/Response Protocol Design

## Overview

Asynchronous, file-based protocol for cross-domain service requests that works within Claude Code's constraints.

## Request Flow

```
Consumer Domain → Service Request → Provider Domain
     ↓                                      ↓
Signal Creation                    Request Processing
     ↓                                      ↓
Status Check ← ← ← Result Delivery ← ← Execution
     ↓
Result Retrieval
```

## Request Structure

### Request Format (projects/{provider-domain}/.requests/{request-id}.json)

```json
{
  "request_id": "req-20250916-001-canvas-research",
  "timestamp": "2025-09-16T10:00:00Z",
  "requester": {
    "domain": "lean-canvas",
    "project": "sustainable-innovation",
    "user": "current",
    "return_path": "projects/lean-canvas/sustainable-innovation/99-research/"
  },
  "service": {
    "name": "deep-market-research",
    "version": "1.0"
  },
  "payload": {
    "research_type": "market",
    "scope": "European sustainable packaging industry",
    "depth": "comprehensive",
    "context": {
      "canvas_stage": "problem-validation",
      "key_hypotheses": [
        "Market growing 15% annually",
        "Regulations driving adoption"
      ]
    }
  },
  "delivery": {
    "format": "markdown",
    "location": "shared",
    "notification": "signal"
  },
  "sla": {
    "requested": "standard",
    "deadline": "2025-09-18T10:00:00Z"
  }
}
```

## Response Handling

### Status Updates (projects/{provider-domain}/.requests/{request-id}.status)

```json
{
  "request_id": "req-20250916-001-canvas-research",
  "status": "in_progress",
  "updates": [
    {
      "timestamp": "2025-09-16T10:15:00Z",
      "status": "accepted",
      "message": "Request validated and queued"
    },
    {
      "timestamp": "2025-09-16T11:00:00Z",
      "status": "in_progress",
      "message": "Research execution started",
      "progress": 25
    }
  ],
  "estimated_completion": "2025-09-17T16:00:00Z"
}
```

### Completion Response

```json
{
  "request_id": "req-20250916-001-canvas-research",
  "status": "completed",
  "completion_time": "2025-09-17T14:30:00Z",
  "results": {
    "location": "projects/.shared/results/req-20250916-001/",
    "files": [
      "executive-summary.md",
      "market-analysis.md",
      "competitor-landscape.md",
      "recommendations.md"
    ],
    "size": "245KB",
    "format": "markdown"
  },
  "metadata": {
    "execution_time": "28h30m",
    "quality_score": 0.95,
    "sources_used": 47,
    "confidence_level": "high"
  },
  "billing": {
    "compute_units": 0,
    "status": "inter-domain-free"
  }
}
```

## Protocol States

### Request Lifecycle States

1. **pending** - Request created, awaiting pickup
2. **accepted** - Provider acknowledged request
3. **validating** - Checking prerequisites
4. **in_progress** - Active execution
5. **delivering** - Writing results
6. **completed** - Ready for retrieval
7. **failed** - Execution failed
8. **expired** - SLA deadline passed
9. **retrieved** - Consumer got results

### State Transition Rules

```
pending → accepted → validating → in_progress → delivering → completed → retrieved
          ↓           ↓            ↓              ↓
        rejected    failed       failed        failed
```

## Signal Mechanism

### Request Signal (projects/{consumer}/.claude/signals/request-sent.signal)

```json
{
  "type": "service_request",
  "request_id": "req-20250916-001",
  "provider": "deep-research",
  "service": "deep-market-research",
  "timestamp": "2025-09-16T10:00:00Z"
}
```

### Completion Signal (projects/{consumer}/.claude/signals/request-complete.signal)

```json
{
  "type": "service_complete",
  "request_id": "req-20250916-001",
  "status": "completed",
  "results_location": "projects/.shared/results/req-20250916-001/",
  "timestamp": "2025-09-17T14:30:00Z"
}
```

## Error Handling

### Error Response Format

```json
{
  "request_id": "req-20250916-001",
  "status": "failed",
  "error": {
    "code": "VALIDATION_FAILED",
    "message": "Research scope too broad for standard SLA",
    "details": {
      "suggested_sla": "comprehensive",
      "estimated_time": "3-5 days"
    },
    "recovery": {
      "action": "resubmit",
      "modifications": ["adjust_sla", "narrow_scope"]
    }
  }
}
```

### Error Codes

| Code | Description | Recovery |
|------|-------------|----------|
| VALIDATION_FAILED | Request doesn't meet requirements | Modify and resubmit |
| CAPACITY_EXCEEDED | Provider overloaded | Retry later |
| SERVICE_UNAVAILABLE | Service temporarily down | Check status |
| INVALID_SCHEMA | Request format invalid | Fix schema |
| SLA_EXCEEDED | Can't meet deadline | Negotiate SLA |
| EXECUTION_ERROR | Service execution failed | Contact provider |

## Polling vs Push

### Polling Pattern (Default)
```bash
# Consumer checks status
/check-request req-20250916-001
```

### Push Pattern (Via Hooks)
```bash
# Hook monitors signals directory
.claude/hooks/post-signal-service-complete.sh
```

## Security & Isolation

### Access Control
- Requests only in provider's .requests/ directory
- Results in neutral .shared/ space
- No direct cross-domain file access

### Validation
- Schema validation on requests
- Service contract compliance
- SLA feasibility checking

### Cleanup
- Auto-expire old requests (30 days)
- Retrieved results cleanup (7 days)
- Failed request retention (7 days)

## Performance Optimization

### Batching
```json
{
  "batch_request": true,
  "requests": [
    { "research_type": "market" },
    { "research_type": "customer" },
    { "research_type": "competitive" }
  ]
}
```

### Caching
- Result caching for identical requests
- Cache invalidation rules
- Cross-consumer cache sharing (opt-in)

## Implementation Notes

1. **File-based**: All communication via files
2. **Async**: No blocking operations
3. **Idempotent**: Requests can be retried
4. **Traceable**: Full audit trail
5. **Recoverable**: Failure recovery paths