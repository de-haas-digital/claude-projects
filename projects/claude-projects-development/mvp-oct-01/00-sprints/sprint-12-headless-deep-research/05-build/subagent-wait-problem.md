# The Subagent Wait Problem

## The Critical Issue

**When a subagent calls deep-research service, it can't just wait for hours!**

```
Main Claude → Subagent → Deep-Research Service → [BLOCKS FOR HOURS] ❌
```

This would:
- Block the entire Claude session
- Timeout the subagent
- Frustrate the user
- Waste resources

## The Real Scenarios

### Scenario 1: User Direct Call (Can Wait)
```bash
User → Terminal → Claude Headless → Deep Research
# User expects wait, runs in tmux/screen
# ✅ This is fine
```

### Scenario 2: Subagent Service Call (Cannot Wait)
```
User → Claude → Lean-Canvas Agent → Deep-Research Service
                                     ↓
                                [Can't block here!]
```

## The Architecture Split

We need **TWO different patterns**:

### Pattern A: Direct Execution (User-Initiated)
```bash
# User runs directly and waits
cd /projects/deep-research
claude -p "Research: topic" --output-format stream-json
# Blocking is fine here
```

### Pattern B: Service Architecture (Agent-Initiated)
```bash
# Agent submits request and continues
submit_to_message_bus("deep-research", query)
# Returns immediately with request ID
# Agent continues with other work
```

## Why Message Bus IS Needed (But Only Sometimes)

### When Message Bus Required:
1. **Subagent calls** - Cannot block
2. **Cross-domain services** - Async coordination
3. **Multiple concurrent requests** - Queue management
4. **Long-running background tasks** - Hours/days

### When Direct Execution Works:
1. **User-initiated research** - Can wait
2. **CI/CD pipelines** - Designed to wait
3. **Batch processing** - Sequential is fine
4. **Single-purpose scripts** - Simple and direct

## The Hybrid Solution

```python
def request_deep_research(query, mode="async"):
    if mode == "async":
        # For subagents - non-blocking
        request_id = submit_to_message_bus(query)
        return {
            "status": "submitted",
            "request_id": request_id,
            "message": "Check back later"
        }

    elif mode == "direct":
        # For direct execution - blocking
        result = execute_headless_claude(query)
        return {
            "status": "completed",
            "result": result
        }

    elif mode == "smart":
        # Try quick execution, fallback to async
        with timeout(minutes=5):
            try:
                return execute_headless_claude(query)
            except TimeoutError:
                return submit_to_message_bus(query)
```

## Implementation Strategy

### 1. Message Bus for Agents
```bash
# .claude/commands/request-deep-research.md
implementation: |
  # Always async when called from agents
  REQUEST_ID=$(uuidgen)
  echo "{
    'service': 'deep-research',
    'query': '$1'
  }" > .message-bus/requests/$REQUEST_ID.json

  echo "Research request submitted: $REQUEST_ID"
  echo "Results will be available at: .message-bus/responses/$REQUEST_ID.json"
```

### 2. Direct Script for Users
```bash
# bin/deep-research-direct.sh
#!/bin/bash
# For users who want to wait
cd /projects/deep-research
claude -p "Research: $1"
```

### 3. Smart Wrapper
```bash
# bin/deep-research.sh
#!/bin/bash
# Detects context and chooses approach

if [[ -n "$CLAUDE_AGENT_CONTEXT" ]]; then
  # Called from agent - must be async
  submit_async_request "$1"
else
  # Called by user - can wait
  echo "Starting research (this may take hours)..."
  execute_direct "$1"
fi
```

## The Revelation

**We need BOTH architectures:**

1. **Message Bus** - For agent-to-service calls (async required)
2. **Direct Headless** - For user-initiated research (waiting acceptable)

The key insight: **Context determines architecture**

| Caller | Can Wait? | Architecture | Implementation |
|--------|-----------|--------------|----------------|
| User | Yes | Direct headless | Simple script |
| CI/CD | Yes | Direct headless | Simple script |
| Subagent | NO | Message bus | Async service |
| Command | NO | Message bus | Async service |
| Hook | NO | Message bus | Async service |

## Conclusion

The "just wait" solution is perfect for direct user execution, but **subagents need async** via message bus.

This means:
- ✅ Implement message bus for service architecture
- ✅ Provide direct headless for user scripts
- ✅ Let context determine which to use
- ✅ Don't force one pattern everywhere

The sprint revealed we need both approaches, not either/or!