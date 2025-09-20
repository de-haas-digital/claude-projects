# Event-Driven Message Resolution

## Overview

Instead of polling for responses, the message bus can use filesystem events or signal files to wake up immediately when a response arrives. This reduces CPU usage and provides faster response times.

## Event Mechanisms

### 1. Filesystem Watcher (Preferred)

Uses native filesystem monitoring tools to detect new response files:

**macOS (fswatch)**:
```bash
fswatch -1 --event Created \
  -i "${request_id}-response\.json" \
  "$MESSAGE_BUS/responses"
```

**Linux (inotifywait)**:
```bash
inotifywait -q -e create \
  --format '%f' \
  "$MESSAGE_BUS/responses" | \
  grep "${request_id}-response.json"
```

**Advantages**:
- Instant notification when file appears
- No CPU usage while waiting
- Native OS-level efficiency

**Disadvantages**:
- Requires fswatch (macOS) or inotify-tools (Linux)
- Platform-specific implementation

### 2. Signal Files

Receiver creates a signal file to wake up the sender:

```bash
# Receiver side - after creating response
touch "$MESSAGE_BUS/signals/${REQUEST_ID}.signal"

# Sender side - watching for signal
while [[ ! -f "$MESSAGE_BUS/signals/${REQUEST_ID}.signal" ]]; do
  sleep 0.5  # Very short sleep
done
```

**Advantages**:
- Works on all platforms
- Simple implementation
- Easy to debug

**Disadvantages**:
- Still uses polling (but much faster)
- Requires cleanup of signal files

### 3. Named Pipes (FIFO)

Uses inter-process communication for signaling:

```bash
# Create named pipe
mkfifo /tmp/message-bus-${REQUEST_ID}

# Sender - blocks until data arrives
cat /tmp/message-bus-${REQUEST_ID}

# Receiver - sends signal
echo "ready" > /tmp/message-bus-${REQUEST_ID}
```

**Advantages**:
- True blocking wait (no polling)
- Works across processes
- Minimal resource usage

**Disadvantages**:
- Requires both processes on same machine
- Can block indefinitely without timeout

## Implementation Strategy

### Hybrid Approach

Use multiple mechanisms with fallback:

```bash
# Priority order:
1. Try filesystem watcher (fastest)
2. Fall back to signal files
3. Last resort: polling

if command -v fswatch >/dev/null; then
  wait_with_fswatch
elif [[ -w "$MESSAGE_BUS/signals" ]]; then
  wait_with_signals
else
  wait_with_polling
fi
```

### Hook Integration

The sender's hook can choose the wait mechanism:

```bash
#!/bin/bash
# .claude/hooks/post-canvas-wait-for-research.sh

# Send message
REQUEST_ID=$(...send message...)

# Wait for response (auto-selects best method)
$MESSAGE_BUS/bin/blocker-resolution-event-driven.sh \
  "$DOMAIN" "$PROJECT" wait-event 3600

if [[ $? -eq 0 ]]; then
  echo "✅ Research complete, continuing..."
  exit 0
else
  echo "❌ Research failed or timed out"
  exit 1
fi
```

## Response Notification Flow

```
Sender                    Message Bus              Receiver
  │                           │                        │
  ├──Send Message─────────────▶│                        │
  │                           ├──Queue Message─────────▶│
  │                           │                        │
  ├──Create Blocker           │                        ├──Process
  │                           │                        │
  ├──Watch for Event──┐       │                        ├──Generate Response
  │                   │       │                        │
  │  [Filesystem      │       │◄──Save Response────────┤
  │   Watcher or      │       │                        │
  │   Signal File     │       ├──Create Signal─────────┤
  │   Waiting...]     │       │                        │
  │                   │       │                        │
  ◄──Event Fires──────┘       │                        │
  │                           │                        │
  ├──Read Response            │                        │
  │                           │                        │
  ├──Remove Blocker           │                        │
  │                           │                        │
  └──Continue Phase           │                        │
```

## Performance Comparison

| Method | CPU Usage | Response Time | Reliability | Platform |
|--------|-----------|---------------|-------------|----------|
| fswatch | Minimal | Instant | High | macOS |
| inotifywait | Minimal | Instant | High | Linux |
| Signal Files | Low | <500ms | High | All |
| Named Pipes | Minimal | Instant | Medium | Unix |
| Polling (10s) | Medium | 0-10s | High | All |

## Configuration

Add to domain's settings.json:

```json
{
  "message_bus": {
    "blocker": {
      "wait_strategy": "auto",  // auto, event, signal, poll
      "poll_interval": 10,      // Fallback polling interval
      "signal_check_interval": 0.5,
      "use_filesystem_events": true,
      "timeout": 3600
    }
  }
}
```

## Error Recovery

### Watcher Process Crashes

```bash
# Monitor watcher process
if ! kill -0 $WATCHER_PID 2>/dev/null; then
  echo "⚠️  Watcher died, falling back to polling"
  wait_with_polling
fi
```

### Signal File Cleanup

```bash
# Automatic cleanup on timeout or success
trap "rm -f $MESSAGE_BUS/signals/*.signal" EXIT

# Periodic cleanup of stale signals
find $MESSAGE_BUS/signals -name "*.signal" \
  -mmin +60 -delete
```

### Deadlock Prevention

```bash
# Always use timeout wrapper
timeout $MAX_WAIT wait_for_event || {
  echo "⏱️  Event wait timed out"
  cleanup_and_exit
}
```

## Testing

### Test Event Detection

```bash
# Start watcher in background
./wait-for-event.sh test-request &
WATCHER_PID=$!

# Simulate response arrival
sleep 2
cp test-response.json $MESSAGE_BUS/responses/test-request-response.json

# Verify watcher detected it
wait $WATCHER_PID
echo "Exit code: $?"
```

### Load Testing

```bash
# Send multiple messages simultaneously
for i in {1..10}; do
  send-message.sh &
done

# Verify all blockers resolve
wait
```

## Best Practices

1. **Always set timeouts** - Never wait indefinitely
2. **Clean up resources** - Remove signal files and pipes
3. **Log events** - Track wait times and resolution methods
4. **Test fallbacks** - Ensure polling works when watchers fail
5. **Monitor performance** - Track CPU usage and response times