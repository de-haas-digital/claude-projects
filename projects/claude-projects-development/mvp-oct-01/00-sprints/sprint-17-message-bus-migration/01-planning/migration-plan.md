# Message Bus Migration Plan

## Current State Analysis

### DEPENDENCIES.json Pattern (To Be Replaced)

```json
// lean-canvas/.claude/DEPENDENCIES.json
{
  "dependencies": [{
    "source": "deep-research",
    "assets": [
      "agents/deep-research-executor.md",
      "agents/deep-research-fact-checker.md",
      "agents/deep-research-synthesizer.md"
    ]
  }]
}
```

**Problems**:
- Assets copied to lean-canvas/.claude/agents/
- Synchronization issues when source updates
- Duplicate agents across domains
- No real service boundary

### Message Bus Pattern (Target State)

```bash
# Service request via message bus
lean-canvas → .message-bus/requests/ → deep-research
           ← .message-bus/responses/ ←
```

**Benefits**:
- No asset duplication
- Services run in provider domain
- Clean service contracts
- Async processing

## Migration Phases

### Phase 1: Infrastructure Setup (Day 1)

#### 1.1 Message Bus Initialization
```bash
# Create if not exists
mkdir -p ~/.message-bus/{requests,responses,signals}

# Initialize registry
cp sprint-15/registry.json ~/.message-bus/
```

#### 1.2 Command Installation
```bash
# Install global commands
cp .claude/commands/{request-service,check-request,retrieve-results}.md \
   ~/.claude/commands/

# Install monitoring hooks
cp .claude/hooks/post-service-request-monitor.sh \
   ~/.claude/hooks/
```

### Phase 2: Domain Preparation (Day 2-3)

#### 2.1 Provider Domain (deep-research)

**Add Service Definitions**:
```yaml
# deep-research/.claude/services/market-research.yaml
service:
  name: market-research
  capabilities: [market-analysis, competitor-research]
  handler: deep-research-executor
```

**Create Service Handler**:
```bash
# deep-research/.claude/agents/service-handler.md
# Processes incoming requests from message bus
# Delegates to appropriate research agents
# Writes results back to message bus
```

#### 2.2 Consumer Domain (lean-canvas)

**Update Configuration**:
```json
// lean-canvas/.claude/SERVICES.json (new)
{
  "consumes": [
    {
      "provider": "deep-research",
      "services": ["market-research", "fact-verification"]
    }
  ]
}
```

**Update Agents**:
```markdown
# lean-canvas-researcher.md
// OLD: Use local deep-research-executor
Task: deep-research-executor

// NEW: Request service via message bus
Command: /request-service market-research --scope="..."
```

### Phase 3: Claude-Terminal Updates (Day 4-5)

#### 3.1 Remove Dependency Resolution

```python
# claude-terminal.py
# REMOVE: resolve_dependencies() function
# REMOVE: copy_assets() function
# REMOVE: DEPENDENCIES.json loading
```

#### 3.2 Add Message Bus Integration

```python
# claude-terminal.py
def check_pending_requests(domain):
    """Check for pending service requests when switching domains"""
    requests = glob.glob(f"{MESSAGE_BUS}/requests/*.json")
    for req in requests:
        data = json.load(open(req))
        if data['service']['provider'] == domain:
            print(f"📌 Pending request: {data['id']}")

def switch_domain(domain):
    """Enhanced domain switch with message bus awareness"""
    # ... existing code ...
    check_pending_requests(domain)
    print(f"💡 Tip: Run /list-requests to see incoming service requests")
```

#### 3.3 Add Service Commands

```python
# New commands in claude-terminal
COMMANDS = {
    'request-service': handle_request_service,
    'check-request': handle_check_request,
    'retrieve-results': handle_retrieve_results,
    'list-requests': handle_list_requests,
}
```

### Phase 4: Migration Execution (Day 6)

#### 4.1 Lean-Canvas Migration

1. **Backup current state**:
```bash
cp -r lean-canvas/.claude/agents lean-canvas/.claude/agents.backup
```

2. **Remove copied agents**:
```bash
rm lean-canvas/.claude/agents/deep-research-*.md
```

3. **Update lean-canvas agents to use services**:
- Edit lean-canvas-researcher.md
- Edit lean-canvas-synthesizer.md
- Remove Task calls to deep-research agents
- Add /request-service commands

4. **Test service flow**:
```bash
# From lean-canvas terminal
/request-service market-research --scope="test"
/check-request req-xxx
/retrieve-results req-xxx
```

#### 4.2 Deep-Research Setup

1. **Start monitoring**:
```bash
# In deep-research terminal
.claude/hooks/post-service-request-monitor.sh --background
```

2. **Verify service registration**:
```bash
/list-services --domain=deep-research
```

### Phase 5: Validation (Day 7)

#### 5.1 End-to-End Test

```bash
# Terminal 1 (lean-canvas)
1. Create lean canvas project
2. Request market research via /request-service
3. Monitor status with /check-request
4. Retrieve results with /retrieve-results
5. Verify canvas updated with research

# Terminal 2 (deep-research)
1. Monitor detects request
2. Service handler processes
3. Results written to domain
4. Response posted to message bus
```

#### 5.2 Performance Validation

- Request submission: <1 second
- Request detection: <30 seconds
- Service completion: Within SLA
- Result retrieval: <5 seconds

### Phase 6: Rollout (Week 2)

#### 6.1 Documentation Update
- Update CLAUDE.md with message bus info
- Create user guide for service requests
- Document migration for other domains

#### 6.2 User Communication
- Announce deprecation of DEPENDENCIES.json
- Provide migration guide
- Offer support period

#### 6.3 Gradual Deprecation
- Week 2: Both patterns work
- Week 3: Warning on DEPENDENCIES.json use
- Week 4: Remove DEPENDENCIES.json support

## Rollback Plan

If issues arise:

1. **Immediate**: Keep DEPENDENCIES.json files in place
2. **Quick Fix**: Re-copy agents with original pattern
3. **Terminal**: Revert claude-terminal changes
4. **Full Rollback**:
```bash
# Restore from backup
mv lean-canvas/.claude/agents.backup lean-canvas/.claude/agents
git checkout -- claude-terminal.py
```

## Success Metrics

| Metric | Target | Measurement |
|--------|--------|-------------|
| Service Success Rate | >95% | Completed/Total requests |
| Performance | <5min e2e | Request to retrieval time |
| User Satisfaction | >4/5 | Survey after migration |
| Error Rate | <5% | Failed requests/Total |
| Adoption | 100% | Domains using message bus |