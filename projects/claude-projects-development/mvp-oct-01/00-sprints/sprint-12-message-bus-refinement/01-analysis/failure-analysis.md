# Message Bus Failure Analysis

**Date**: 2025-01-17
**Issue**: Terminal not spinning up despite message appearing
**Location**: `/projects/lean-canvas/claude-projects/00-sprints/sprint-03-supporting-research`

## Issue Description

User typed "validate the market" and received formatted response messages but no actual terminal execution occurred. The system displayed:
- "automatically using the lean-canvas-researcher agent"
- Task completion messages
- File creation reports

But these were **display-only** - no actual agent execution happened.

## Root Cause Analysis

### 1. Message Bus Request Creation
- ✅ Request file created: `market-research-request-001.json`
- ✅ Request properly formatted with research questions
- ✅ Status: "submitted"
- ❌ BUT: No provider field matches the monitoring hook

### 2. Hook Monitoring Issue
The `post-service-request-monitor.sh` hook:
- Expects: `.service.provider` field in request
- Reality: Request has `.service` = "market-research" and `.requester` = "lean-canvas-researcher"
- Result: Hook skips request as "not for our domain"

### 3. Signal File Issue
- Signal file exists but is empty: `lean-canvas-1758071376-40BF5527.signal`
- No mechanism to convert signal to actual agent execution
- Missing bridge between hook detection and terminal launch

### 4. Architecture Gap
**Critical Finding**: The system lacks:
1. **Automatic terminal spawning** - hooks can't launch terminals
2. **Agent invocation bridge** - no path from request → agent execution
3. **Response feedback loop** - no way to return results to requester

## Evidence

### Request Structure Mismatch
```json
// What exists:
{
  "service": "market-research",
  "requester": "lean-canvas-researcher",
  ...
}

// What hook expects:
{
  "service": {
    "provider": "domain-name",
    "name": "service-name"
  },
  ...
}
```

### Hook Logic Flaw (line 63-69)
```bash
# Hook checks provider field that doesn't exist
local provider=$(jq -r '.service.provider' "$request_file" 2>/dev/null)
if [[ "$provider" != "$DOMAIN" ]]; then
    return  # Not for us - ALWAYS RETURNS!
fi
```

## Impact Assessment

### Severity: CRITICAL
- Complete failure of message bus system
- No actual agent execution despite UI feedback
- User confusion due to misleading success messages

### Affected Components
1. All lean canvas workflows expecting agent execution
2. Cross-domain service requests
3. Any automation relying on message bus

## Immediate Actions Needed

1. **Fix Request Format**: Standardize request JSON structure
2. **Fix Hook Logic**: Update field extraction to match actual structure
3. **Add Execution Bridge**: Create mechanism for hook → terminal → agent
4. **Add Response Handling**: Complete the feedback loop
5. **Add Error Visibility**: Surface failures to user instead of silent failure

## Test Results Summary

The lean canvas project exposed fundamental architectural issues:
- Message bus creates requests but can't execute them
- Hooks monitor but can't act on findings
- System provides false positive feedback
- No error reporting when execution fails

This explains why the user saw formatted messages but no actual terminal/agent execution.