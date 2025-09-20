# Message Bus Solution Design

## Problem Summary
The message bus creates requests but fails to execute them due to:
1. Request format mismatch with hook expectations
2. No mechanism to spawn terminals or invoke agents from hooks
3. Silent failures with misleading success messages

## Proposed Solution Architecture

### Phase 1: Fix Request/Hook Communication

#### 1.1 Standardize Request Format
```json
{
  "request_id": "unique-id",
  "timestamp": "ISO-8601",
  "routing": {
    "provider": "target-domain",
    "service": "service-name",
    "requester": "source-domain"
  },
  "payload": {
    // Service-specific data
  },
  "execution": {
    "type": "agent|command|script",
    "target": "agent-name|command-path",
    "parameters": {}
  }
}
```

#### 1.2 Fix Hook Field Extraction
```bash
# Updated extraction logic
local provider=$(jq -r '.routing.provider // .service.provider // .provider' "$request_file" 2>/dev/null)
local service=$(jq -r '.routing.service // .service.name // .service' "$request_file" 2>/dev/null)
```

### Phase 2: Create Execution Bridge

#### 2.1 Command-Based Execution
Since hooks can't spawn terminals directly, use command pattern:

```bash
# In hook: Write execution request
cat > "$MESSAGE_BUS/execution/$request_id.exec" <<EOF
{
  "request_id": "$request_id",
  "command": "/request-service execute $request_id",
  "domain": "$DOMAIN"
}
EOF

# Signal user to run command
echo "🔔 Service request ready. Run: /request-service execute $request_id"
```

#### 2.2 Create `/request-service` Command
New command to handle execution:
- `execute <id>`: Run the service for a request
- `status <id>`: Check request status
- `results <id>`: Retrieve results

### Phase 3: Add Error Visibility

#### 3.1 Status Tracking
```bash
# Add status updates throughout lifecycle
echo "pending" > "$MESSAGE_BUS/status/$request_id.status"
echo "executing" > "$MESSAGE_BUS/status/$request_id.status"
echo "completed|failed|timeout" > "$MESSAGE_BUS/status/$request_id.status"
```

#### 3.2 Error Reporting
```bash
# Capture and report errors
if [[ "$?" -ne 0 ]]; then
    echo "❌ Execution failed for $request_id"
    echo "$error_message" > "$MESSAGE_BUS/errors/$request_id.error"
fi
```

### Phase 4: Complete Feedback Loop

#### 4.1 Response Handler
```bash
# After agent execution, write response
write_response() {
    local request_id="$1"
    local status="$2"
    local results="$3"

    # Write standardized response
    cat > "$MESSAGE_BUS/responses/$request_id.json" <<EOF
{
  "request_id": "$request_id",
  "status": "$status",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "results": $results,
  "metadata": {
    "provider": "$DOMAIN",
    "execution_time_ms": $duration
  }
}
EOF
}
```

#### 4.2 Result Retrieval
```bash
# Command to retrieve results
/retrieve-results <request_id>
```

## Implementation Priority

### Critical (Sprint 12 - Immediate)
1. Fix hook field extraction logic
2. Standardize request format
3. Add basic error visibility

### High (Sprint 12 - Phase 2)
1. Create `/request-service` command
2. Add status tracking
3. Implement execution bridge

### Medium (Future Sprint)
1. Automatic agent invocation
2. Response aggregation
3. Performance optimization

## Testing Strategy

### Unit Tests
1. Request format validation
2. Hook field extraction
3. Status transitions
4. Error handling

### Integration Tests
1. End-to-end request flow
2. Cross-domain communication
3. Error propagation
4. Timeout handling

### Performance Tests
1. Concurrent request handling
2. Lock contention
3. File system limits
4. Response time benchmarks

## Success Metrics

1. **Reliability**: 100% request tracking accuracy
2. **Performance**: <2 second response initiation
3. **Visibility**: All failures reported to user
4. **Completeness**: Full request→response lifecycle

## Risk Mitigation

1. **Backward Compatibility**: Support old and new request formats
2. **Gradual Rollout**: Test in lean-canvas before other domains
3. **Fallback Mechanism**: Manual execution path remains available
4. **Monitoring**: Log all state transitions for debugging

## Next Steps

1. Update `post-service-request-monitor.sh` with fixes
2. Create `/request-service` command
3. Test with lean canvas market validation
4. Document new workflow
5. Deploy to all domains