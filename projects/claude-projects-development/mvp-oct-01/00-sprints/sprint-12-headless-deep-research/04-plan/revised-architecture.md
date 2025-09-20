# Revised Architecture: Domain Context Requirements

## Critical Discovery

**Claude Code loads output-styles from the current directory's `.claude/` configuration!**

This means we need to execute Claude from within the domain directory for the output-style to be loaded properly.

## Architecture Options Revisited

### Option 1: Direct Headless (Won't Work as Originally Designed)

```bash
# ❌ PROBLEM: This won't load the deep-research output-style
cd /some/other/location
claude -p "Research: topic"  # Uses output-style from /some/other/location/.claude/
```

### Option 2: Domain-Aware Headless

```bash
# ✅ SOLUTION: Execute from domain directory
cd /projects/deep-research
claude -p "Research: topic"  # Correctly loads deep-research output-style
```

### Option 3: Message Bus with Terminal Spawning

```bash
# Message bus spawns terminal in correct domain
process_request() {
  local request="$1"
  local domain=$(jq -r '.service.provider' "$request")

  # Spawn new terminal in domain directory
  (
    cd "/projects/$domain"
    claude -p "Process request: $request" \
      --output-format stream-json
  ) &
}
```

## Hybrid Architecture: Best of Both Worlds

### The Optimal Solution

**Message Bus + Headless Execution in Spawned Process**

```
User → Message Bus → Spawn Process → Claude Headless → Results
                     (in domain dir)  (with output-style)
```

### Implementation

```bash
#!/bin/bash
# message-bus-processor.sh - Process requests with correct domain context

WATCH_DIR="/projects/.message-bus/requests"
DOMAINS_ROOT="/projects"

process_request_in_domain() {
  local request_file="$1"
  local request_id=$(basename "$request_file" .json)
  local domain=$(jq -r '.service.provider' "$request_file")
  local payload=$(jq -r '.payload' "$request_file")

  echo "Processing request $request_id in domain $domain"

  # Create lock
  touch "${request_file%.json}.lock"

  # Execute in domain context (spawned subprocess)
  (
    cd "$DOMAINS_ROOT/$domain"

    # Check for output-style
    if [[ ! -f ".claude/output-styles/${domain}.md" ]]; then
      echo "Warning: No output-style found for domain $domain"
    fi

    # Build prompt based on request
    local prompt="Execute service request: $(jq -c . "$request_file")"

    # Execute with Claude in headless mode
    claude -p "$prompt" \
      --output-format stream-json \
      --allowedTools Task WebSearch Read Write MultiEdit Glob \
      > "/projects/.message-bus/responses/${request_id}.json" 2>&1

    # Update status
    jq '.status = "completed"' "$request_file" > "${request_file}.tmp"
    mv "${request_file}.tmp" "$request_file"

    # Remove lock
    rm -f "${request_file%.json}.lock"
  ) &

  # Store subprocess PID for monitoring
  echo $! > "/projects/.message-bus/pids/${request_id}.pid"
}

# Main watch loop
while true; do
  for request in "$WATCH_DIR"/*.json; do
    [[ -f "$request" ]] || continue

    # Check if already locked
    if [[ ! -f "${request%.json}.lock" ]]; then
      process_request_in_domain "$request"
    fi
  done
  sleep 10
done
```

## Architecture Comparison (Revised)

| Aspect | Pure Headless | Message Bus + Spawned Headless | Winner |
|--------|--------------|--------------------------------|---------|
| **Output-Style Loading** | Requires cd to domain | Automatic in spawned process | ✅ Message Bus |
| **Async Execution** | Manual process management | Built-in via message bus | ✅ Message Bus |
| **Domain Isolation** | Manual directory changes | Automatic per request | ✅ Message Bus |
| **Implementation Complexity** | Medium (need wrapper scripts) | Medium (spawn + message bus) | Tie |
| **Scalability** | Limited by manual management | Good (multiple spawned processes) | ✅ Message Bus |
| **Direct Execution** | Yes | No (via message bus) | ✅ Headless |
| **Cross-Domain Services** | Complex | Native support | ✅ Message Bus |

## Recommended Architecture

### For Deep-Research as a Service

**Use Message Bus + Spawned Headless Processes**

```bash
# Architecture Flow
1. Request arrives at message bus
2. Processor spawns headless Claude in domain directory
3. Output-style loads automatically from domain .claude/
4. Headless execution with full deep-research capabilities
5. Results written back to message bus
```

### Benefits

1. **Correct Context**: Output-style loads properly
2. **True Async**: Spawned processes handle long-running research
3. **Domain Isolation**: Each request runs in its domain
4. **Scalable**: Multiple requests can run in parallel
5. **Observable**: Process PIDs tracked for monitoring

### Implementation Simplicity

```bash
# Simple spawn in domain
spawn_deep_research() {
  local query="$1"
  local request_id="$2"

  (
    cd /projects/deep-research
    claude -p "Research: $query" > "results-$request_id.json"
  ) &
}
```

## Critical Insights

1. **Output-styles are directory-dependent** - Must execute from domain location
2. **Headless mode respects .claude/ config** - Gets output-style from cwd
3. **Spawning preserves context** - Subprocess inherits correct directory
4. **Message bus enables proper spawning** - Can launch in any domain

## Migration Strategy (Updated)

### Phase 1: Test Output-Style Loading
```bash
# Verify output-style loads correctly
cd /projects/deep-research
claude -p "Test: Check if deep-research style is active"
```

### Phase 2: Implement Spawn Wrapper
```bash
# Create domain-aware execution wrapper
deep_research_spawn() {
  (cd /projects/deep-research && claude -p "$1") &
}
```

### Phase 3: Integrate with Message Bus
```bash
# Add to message bus processor
if [[ "$domain" == "deep-research" ]]; then
  deep_research_spawn "$prompt" "$request_id"
fi
```

### Phase 4: Full Service Implementation
- Complete message bus infrastructure
- Request/response handling
- Process monitoring
- Error recovery

## Conclusion

**The domain context requirement changes everything!**

- Pure headless won't work without domain directory
- Message bus + spawned headless is the optimal solution
- Combines correct output-style loading with async capabilities
- Maintains domain isolation and scalability

The message bus isn't just for coordination - it's essential for spawning Claude in the correct domain context to load the appropriate output-style.