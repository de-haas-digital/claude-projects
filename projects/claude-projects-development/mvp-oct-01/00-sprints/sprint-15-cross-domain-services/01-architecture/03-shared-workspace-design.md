# Shared Workspace Design

## Overview

Domain-neutral workspace for cross-domain result delivery and collaboration, solving the isolation problem while maintaining security boundaries.

## Workspace Structure

```
projects/
├── .shared/                          # Root shared workspace
│   ├── results/                      # Completed service results
│   │   ├── {request-id}/            # Per-request results
│   │   │   ├── metadata.json        # Result metadata
│   │   │   ├── summary.md           # Executive summary
│   │   │   └── {deliverables}/      # Service outputs
│   │   └── .cleanup.log             # Cleanup tracking
│   ├── staging/                      # In-progress work
│   │   └── {request-id}/            # Temporary workspace
│   ├── templates/                    # Shared templates
│   │   ├── research/                # Research templates
│   │   └── validation/              # Validation templates
│   └── .registry.json               # Active workspaces
```

## Result Organization

### Metadata Structure (metadata.json)

```json
{
  "request_id": "req-20250916-001",
  "service": {
    "provider": "deep-research",
    "name": "deep-market-research",
    "version": "1.0"
  },
  "requester": {
    "domain": "lean-canvas",
    "project": "sustainable-innovation"
  },
  "execution": {
    "started": "2025-09-16T10:15:00Z",
    "completed": "2025-09-17T14:30:00Z",
    "duration": "28h15m"
  },
  "deliverables": [
    {
      "file": "executive-summary.md",
      "type": "summary",
      "size": "12KB"
    },
    {
      "file": "market-analysis.md",
      "type": "analysis",
      "size": "145KB"
    },
    {
      "file": "data/market-stats.json",
      "type": "data",
      "size": "89KB"
    }
  ],
  "quality": {
    "validation": "passed",
    "confidence": 0.95,
    "sources": 47
  },
  "lifecycle": {
    "expires": "2025-09-24T14:30:00Z",
    "archive": "2025-10-17T14:30:00Z",
    "retrieval_count": 0
  }
}
```

## Access Patterns

### Writing Results (Provider Domain)

```bash
# Provider writes to staging
STAGING=projects/.shared/staging/req-001
mkdir -p $STAGING
cp research-output.md $STAGING/

# Move to results when complete
RESULTS=projects/.shared/results/req-001
mv $STAGING $RESULTS

# Create metadata
echo "{...}" > $RESULTS/metadata.json
```

### Reading Results (Consumer Domain)

```bash
# Consumer retrieves results
RESULTS=projects/.shared/results/req-001
cp -r $RESULTS/* projects/lean-canvas/project/99-research/

# Update retrieval count
jq '.lifecycle.retrieval_count += 1' $RESULTS/metadata.json
```

## Lifecycle Management

### Result States

1. **staging** - Being created by provider
2. **available** - Ready for retrieval
3. **retrieved** - Consumer has copied
4. **archived** - Moved to cold storage
5. **expired** - Scheduled for deletion

### Retention Policy

| Type | Staging | Available | Retrieved | Archive |
|------|---------|-----------|-----------|---------|
| Standard | 24h | 7 days | 3 days | 30 days |
| Extended | 48h | 14 days | 7 days | 90 days |
| Research | 72h | 30 days | 14 days | 1 year |

### Cleanup Process

```json
{
  "cleanup_rules": {
    "staging_timeout": "24h",
    "unretrieved_timeout": "7d",
    "retrieved_retention": "3d",
    "archive_retention": "30d"
  },
  "cleanup_schedule": "daily",
  "cleanup_hook": "post-shared-cleanup.sh"
}
```

## Registry Management

### Active Registry (.shared/.registry.json)

```json
{
  "version": "1.0",
  "updated": "2025-09-16T12:00:00Z",
  "active_results": [
    {
      "request_id": "req-20250916-001",
      "status": "available",
      "provider": "deep-research",
      "consumer": "lean-canvas",
      "created": "2025-09-17T14:30:00Z",
      "expires": "2025-09-24T14:30:00Z"
    }
  ],
  "statistics": {
    "total_requests": 145,
    "active_results": 12,
    "archived": 98,
    "cleaned": 35
  }
}
```

## Template System

### Shared Templates for Common Outputs

```
templates/
├── research/
│   ├── executive-summary.md
│   ├── market-analysis.md
│   └── competitive-landscape.md
├── validation/
│   ├── hypothesis-results.md
│   └── experiment-report.md
└── canvas/
    ├── segment-validation.md
    └── pivot-analysis.md
```

### Template Variables

```markdown
<!-- executive-summary.md -->
# Executive Summary: {{REQUEST_ID}}

**Service**: {{SERVICE_NAME}}
**Requested by**: {{CONSUMER_DOMAIN}}
**Date**: {{COMPLETION_DATE}}

## Key Findings
{{FINDINGS}}

## Recommendations
{{RECOMMENDATIONS}}
```

## Security & Isolation

### Access Rules

1. **Write Access**:
   - Providers: staging/{request-id} only
   - System: cleanup and registry updates

2. **Read Access**:
   - Consumers: results/{their-requests} only
   - Providers: results/{their-deliveries} only

3. **No Access**:
   - Cross-consumer result access
   - Direct staging access by consumers
   - Modification of delivered results

### Validation

```bash
# Validate request ownership
validate_access() {
  local request_id=$1
  local domain=$2

  metadata=$(cat .shared/results/$request_id/metadata.json)
  requester=$(echo $metadata | jq -r '.requester.domain')

  if [[ "$requester" != "$domain" ]]; then
    echo "Access denied: Domain mismatch"
    return 1
  fi
}
```

## Integration Examples

### Example 1: Research Delivery

```bash
# Deep-research delivers market analysis
RESULTS=projects/.shared/results/req-001
mkdir -p $RESULTS

# Copy deliverables
cp 99-artifacts/market-analysis.md $RESULTS/
cp 99-artifacts/competitor-matrix.csv $RESULTS/
cp 99-artifacts/executive-summary.md $RESULTS/

# Create metadata
create_metadata > $RESULTS/metadata.json

# Signal completion
echo "completed" > projects/lean-canvas/.claude/signals/req-001.signal
```

### Example 2: Canvas Integration

```bash
# Lean-canvas retrieves research
REQUEST_ID=req-001
SOURCE=projects/.shared/results/$REQUEST_ID
TARGET=projects/lean-canvas/sustainable/99-research

# Retrieve results
cp -r $SOURCE/* $TARGET/deep-research-$REQUEST_ID/

# Update canvas based on findings
update_canvas_with_research $TARGET/deep-research-$REQUEST_ID/
```

## Performance Considerations

1. **File Size Limits**: Max 100MB per result set
2. **Cleanup Frequency**: Daily at 02:00 UTC
3. **Registry Updates**: Real-time on write
4. **Archive Compression**: After 7 days
5. **Index Maintenance**: Weekly rebuild

## Migration Path

From current DEPENDENCIES.json pattern:
- No shared workspace needed (direct copying)
- To service-based shared results
- Gradual migration per domain
- Backward compatibility maintained