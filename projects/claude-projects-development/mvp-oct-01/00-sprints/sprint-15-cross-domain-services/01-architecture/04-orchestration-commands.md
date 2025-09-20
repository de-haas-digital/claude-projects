# Orchestration Commands Design

## Overview

Commands that enable cross-domain service interaction, request management, and result retrieval.

## Core Commands

### 1. /list-services - Service Discovery

```yaml
name: list-services
description: Discover available cross-domain services
parameters:
  - domain: Filter by provider domain (optional)
  - capability: Filter by capability type (optional)
usage: "/list-services [--domain=deep-research] [--capability=market-analysis]"
```

**Implementation**:
```bash
# List all services
/list-services

# Output:
Available Cross-Domain Services:
┌─────────────────┬──────────────────────┬───────────────┬────────┐
│ Domain          │ Service              │ Capabilities  │ SLA    │
├─────────────────┼──────────────────────┼───────────────┼────────┤
│ deep-research   │ deep-market-research │ market,       │ 1-2d   │
│                 │                      │ customer,     │        │
│                 │                      │ competitive   │        │
├─────────────────┼──────────────────────┼───────────────┼────────┤
│ lean-canvas     │ canvas-validation    │ hypothesis,   │ 4-8h   │
│                 │                      │ model,        │        │
│                 │                      │ pivot         │        │
├─────────────────┼──────────────────────┼───────────────┼────────┤
│ app-prototyping │ ui-generation        │ components,   │ 2-4h   │
│                 │                      │ layouts       │        │
└─────────────────┴──────────────────────┴───────────────┴────────┘
```

### 2. /request-service - Submit Service Request

```yaml
name: request-service
description: Request a service from another domain
agent: service-orchestrator
parameters:
  - service: Service identifier (required)
  - scope: Request scope/details (required)
  - depth: Service depth level (optional)
  - sla: SLA requirement (optional)
usage: "/request-service deep-market-research --scope='EU packaging' --depth=comprehensive"
```

**Workflow**:
```mermaid
graph LR
    A[Parse Request] --> B[Validate Service]
    B --> C[Check Prerequisites]
    C --> D[Generate Request ID]
    D --> E[Create Request File]
    E --> F[Signal Provider]
    F --> G[Return Request ID]
```

**Example Execution**:
```bash
/request-service deep-market-research \
  --scope="European sustainable packaging market" \
  --depth=comprehensive \
  --context="validating lean canvas problem segment"

# Output:
✅ Service request submitted successfully
Request ID: req-20250916-001-canvas-research
Provider: deep-research
Service: deep-market-research
SLA: 3-5 days (comprehensive)
Status: pending

Track with: /check-request req-20250916-001-canvas-research
```

### 3. /check-request - Monitor Request Status

```yaml
name: check-request
description: Check status of a service request
parameters:
  - request_id: Request identifier (required)
  - verbose: Show detailed updates (optional)
usage: "/check-request req-20250916-001 [--verbose]"
```

**Status Display**:
```bash
/check-request req-20250916-001

# Output:
Request: req-20250916-001-canvas-research
Status: IN_PROGRESS (40% complete)
Provider: deep-research
Started: 2 hours ago
Estimated: 46 hours remaining

Recent Updates:
- 10:00 Request accepted by provider
- 11:00 Research execution started
- 12:30 Market analysis phase complete
- 14:00 Competitor research in progress
```

### 4. /retrieve-results - Get Service Results

```yaml
name: retrieve-results
description: Retrieve completed service results
parameters:
  - request_id: Request identifier (required)
  - destination: Local destination path (optional)
usage: "/retrieve-results req-20250916-001 [--destination=99-research/]"
```

**Retrieval Process**:
```bash
/retrieve-results req-20250916-001 --destination=99-research/

# Output:
📥 Retrieving results for req-20250916-001...
Source: projects/.shared/results/req-20250916-001/
Destination: 99-research/deep-research-20250917/

Files retrieved:
✓ executive-summary.md (12KB)
✓ market-analysis.md (145KB)
✓ competitor-landscape.md (98KB)
✓ recommendations.md (24KB)
✓ data/market-stats.json (89KB)

Total: 5 files, 368KB
Results available at: 99-research/deep-research-20250917/
```

### 5. /provide-service - Provider-Side Management

```yaml
name: provide-service
description: Manage incoming service requests (provider side)
agent: service-provider
parameters:
  - action: list|accept|reject|complete (required)
  - request_id: For accept/reject/complete (conditional)
usage: "/provide-service list"
```

**Provider Actions**:
```bash
# List pending requests
/provide-service list

Pending Service Requests:
1. req-20250916-001 from lean-canvas (2h ago)
   Service: deep-market-research
   Scope: EU sustainable packaging

2. req-20250916-002 from app-prototyping (30m ago)
   Service: fact-verification
   Priority: standard

# Accept a request
/provide-service accept req-20250916-001

✅ Request accepted
Estimated completion: 2025-09-18 14:00
Assigned to: deep-research workflow
```

## Supporting Commands

### 6. /service-stats - Usage Statistics

```yaml
name: service-stats
description: View service usage statistics
parameters:
  - domain: Filter by domain (optional)
  - period: Time period (optional)
usage: "/service-stats [--domain=deep-research] [--period=week]"
```

**Output**:
```
Service Statistics (Last 7 days):
┌─────────────────┬──────────┬───────────┬──────────┬───────┐
│ Service         │ Requests │ Completed │ Avg Time │ Score │
├─────────────────┼──────────┼───────────┼──────────┼───────┤
│ market-research │ 12       │ 11        │ 32h      │ 4.8   │
│ canvas-valid    │ 8        │ 8         │ 6h       │ 4.9   │
│ ui-generation   │ 15       │ 14        │ 3h       │ 4.6   │
└─────────────────┴──────────┴───────────┴──────────┴───────┘
```

### 7. /cancel-request - Cancel Pending Request

```yaml
name: cancel-request
description: Cancel a pending or in-progress request
parameters:
  - request_id: Request to cancel (required)
  - reason: Cancellation reason (optional)
usage: "/cancel-request req-20250916-001 --reason='Requirements changed'"
```

## Command Integration

### With Agents

Each command delegates to specialized agents:

```yaml
# service-orchestrator agent
Tools: Read, Write, Task, TodoWrite
Role: Manages request submission and routing

# service-provider agent
Tools: Read, Write, Task, TodoWrite
Role: Handles incoming requests for domain

# service-monitor agent
Tools: Read, Grep, TodoWrite
Role: Tracks request status and signals
```

### With Hooks

Commands trigger hooks for automation:

```bash
# pre-service-request.sh
# Validates request before submission

# post-service-complete.sh
# Processes results on completion

# prompt-service-check.sh
# Reminds about pending requests
```

## Error Handling

### Command Failures

```bash
/request-service invalid-service

❌ Error: Service 'invalid-service' not found
Available services in deep-research:
- deep-market-research
- fact-verification

Try: /list-services --domain=deep-research
```

### Recovery Commands

```yaml
# Retry failed request
/retry-request req-20250916-001

# Force retrieve partial results
/retrieve-results req-20250916-001 --partial

# Clean up failed requests
/cleanup-requests --status=failed --older-than=7d
```

## Performance Commands

### Batch Operations

```bash
# Submit multiple requests
/batch-request batch.json

# Batch file format:
{
  "requests": [
    {"service": "market-research", "scope": "EU"},
    {"service": "customer-validation", "scope": "B2B"},
    {"service": "competitive-analysis", "scope": "Global"}
  ]
}
```

### Parallel Retrieval

```bash
# Retrieve multiple results
/retrieve-all --status=completed --domain=lean-canvas
```

## Implementation Priority

1. **Phase 1**: Core commands (list, request, check, retrieve)
2. **Phase 2**: Provider commands (provide-service)
3. **Phase 3**: Support commands (stats, cancel)
4. **Phase 4**: Advanced features (batch, parallel)

## Success Metrics

- Request submission time: <5 seconds
- Status check time: <2 seconds
- Result retrieval time: <30 seconds
- Command success rate: >95%
- User satisfaction: >4.5/5