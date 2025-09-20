# Architecture Comparison: Message Bus vs Headless Execution

## Executive Summary

Both architectures can work for deep-research, but **headless execution is simpler and more direct** since deep-research already uses file-based coordination with no message bus dependencies.

## Detailed Comparison

### Message Bus Architecture

```
User → Terminal 1 → Message Bus → Terminal 2 → Deep-Research → Results
         (Request)    (Queue)      (Provider)    (Execute)     (Files)
```

**Characteristics:**
- **Complexity**: HIGH - Requires message bus infrastructure
- **Setup Time**: 3-4 days to implement
- **Maintenance**: Ongoing - Queue management, lock files, cleanup
- **Debugging**: Complex - Multiple moving parts
- **Use Case**: Cross-domain service orchestration

### Headless Execution Architecture

```
User → Claude CLI → Deep-Research → Results
      (Direct Call)  (Output-Style)  (Files)
```

**Characteristics:**
- **Complexity**: LOW - Direct CLI invocation
- **Setup Time**: Hours to implement
- **Maintenance**: Minimal - Just wrapper scripts
- **Debugging**: Simple - Single process to trace
- **Use Case**: Direct research execution

## Comparison Matrix

| Aspect | Message Bus | Headless | Winner |
|--------|------------|----------|---------|
| **Setup Complexity** | High - Queue infrastructure | Low - CLI flags | ✅ Headless |
| **Execution Speed** | Slower - Queue overhead | Fast - Direct | ✅ Headless |
| **Async Support** | Native - Built for async | Manual - Polling/signals | ✅ Message Bus |
| **Cross-Domain** | Excellent - Designed for it | Limited - Single context | ✅ Message Bus |
| **State Management** | Complex - Distributed | Simple - Local files | ✅ Headless |
| **Error Recovery** | Complex - Queue states | Simple - Rerun | ✅ Headless |
| **Scalability** | High - Multiple providers | Medium - Process limits | ✅ Message Bus |
| **Monitoring** | Complex - Multiple points | Simple - Single process | ✅ Headless |
| **Integration** | Complex - Commands/hooks | Simple - Shell scripts | ✅ Headless |
| **Maintenance** | High - Queue cleanup | Low - Stateless | ✅ Headless |

**Score: Headless 7-3 for deep-research use case**

## Implementation Comparison

### Message Bus Implementation
```bash
# Complex multi-step process
1. Create message bus structure
2. Implement request/response protocol
3. Build provider polling mechanism
4. Create lock management
5. Add signal system
6. Build commands for interaction
7. Setup hooks for automation
8. Handle cleanup and errors
```

### Headless Implementation
```bash
# Simple wrapper script
#!/bin/bash
cd /projects/deep-research
claude -p "Research: $1" \
  --output-format stream-json \
  --allowedTools Task WebSearch Read Write
```

## Performance Analysis

### Message Bus Overhead
- Request creation: ~1s
- Queue polling: 30-60s delay
- Lock acquisition: ~1s
- Response handling: ~1s
- **Total overhead**: 32-63s per request

### Headless Performance
- Startup: ~2s
- Direct execution: 0s overhead
- **Total overhead**: 2s per request

**30-60x faster response time with headless**

## Use Case Analysis

### When to Use Message Bus

1. **True Async Requirements**
   - Long-running research (hours/days)
   - User needs to submit and forget
   - Results consumed much later

2. **Cross-Domain Services**
   - Lean-canvas needs deep-research
   - Multiple domains interacting
   - Service provider model

3. **Multiple Concurrent Requests**
   - Queue management needed
   - Priority handling required
   - Resource allocation control

### When to Use Headless

1. **Direct Research Needs**
   - Immediate research execution
   - Single domain context
   - Results needed in same session

2. **Automation/CI/CD**
   - Scripted workflows
   - Pipeline integration
   - Batch processing

3. **Simple Integration**
   - Quick implementation needed
   - Minimal infrastructure
   - Easy maintenance

## Hybrid Approach

**Best of Both Worlds:**

```bash
# Direct headless for immediate needs
claude -p "Quick research: $topic"

# Message bus wrapper for async
submit_async_research() {
  REQUEST_ID=$(uuidgen)
  echo "{
    \"id\": \"$REQUEST_ID\",
    \"command\": \"claude -p 'Research: $1'\"
  }" > .message-bus/requests/$REQUEST_ID.json
}
```

## Recommendations

### For Deep-Research Specifically

1. **Primary**: Use headless execution
   - Simpler implementation
   - Faster execution
   - Already compatible

2. **Optional**: Add message bus later
   - Only if async needed
   - Only if cross-domain required
   - As enhancement, not replacement

### Implementation Priority

1. **Phase 1**: Headless wrapper scripts (1 day)
2. **Phase 2**: Phase-based execution (1 day)
3. **Phase 3**: Progress monitoring (1 day)
4. **Future**: Message bus if needed (4 days)

## Conclusion

**Headless execution is the clear winner for deep-research:**

- ✅ Already compatible (no changes needed)
- ✅ 30-60x faster execution
- ✅ Simpler implementation
- ✅ Easier maintenance
- ✅ Better debugging

Message bus adds unnecessary complexity for a use case that doesn't require it. Deep-research's file-based design already handles coordination perfectly in headless mode.