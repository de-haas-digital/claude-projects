# Lean-Canvas Domain Migration

## Current State

### Assets Copied from Deep-Research
```
lean-canvas/.claude/agents/
├── deep-research-executor.md (16KB)
├── deep-research-fact-checker.md (12KB)
├── deep-research-synthesizer.md (21KB)
└── ... (native lean-canvas agents)
```

### DEPENDENCIES.json
```json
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

### Agent Usage Pattern
```markdown
# lean-canvas-researcher.md
Task: deep-research-executor
Instructions: "Conduct market analysis..."

# lean-canvas-synthesizer.md
Task: deep-research-synthesizer
Instructions: "Synthesize findings..."
```

## Migration Changes

### Step 1: Create Service Configuration

**NEW: lean-canvas/.claude/SERVICES.json**
```json
{
  "version": "1.0",
  "domain": "lean-canvas",
  "consumes": [
    {
      "provider": "deep-research",
      "services": [
        "market-research",
        "fact-verification"
      ],
      "usage": "on-demand",
      "fallback": "local-research"
    }
  ],
  "provides": [
    {
      "service": "canvas-validation",
      "status": "planned",
      "target": "Q1-2025"
    }
  ]
}
```

### Step 2: Update Lean-Canvas Agents

#### lean-canvas-researcher.md Updates

**BEFORE**:
```markdown
### Phase 4: DEEP VALIDATION (When Required)
1. **Deep-Research Integration**:
   - Delegate comprehensive market analysis to deep-research-executor
   - Use deep-research-fact-checker for hypothesis validation
   - Leverage deep-research-synthesizer for evidence integration

**Market Analysis Delegation**:
Task: deep-research-executor
Instructions: "Conduct comprehensive market analysis..."
```

**AFTER**:
```markdown
### Phase 4: DEEP VALIDATION (When Required)
1. **Deep-Research Service Integration**:
   - Request market analysis service from deep-research
   - Submit fact verification requests as needed
   - Retrieve results when complete

**Market Analysis Service Request**:
I'll request comprehensive market analysis from the deep-research domain.

Command: /request-service market-research
Parameters:
  --scope="[MARKET/INDUSTRY detailed requirements]"
  --depth=comprehensive
  --context="lean-canvas validation phase"

Then monitor with: /check-request [request-id]
And retrieve with: /retrieve-results [request-id]
```

#### lean-canvas-synthesizer.md Updates

**BEFORE**:
```markdown
3. **Research Integration**
   - Use Task tool to leverage deep-research-synthesizer when available
```

**AFTER**:
```markdown
3. **Research Integration**
   - Check for completed research requests in 99-research/
   - If deep synthesis needed, request via message bus
   - Integrate retrieved results into canvas
```

### Step 3: Create Service Request Wrapper

**NEW: lean-canvas/.claude/agents/service-requester.md**
```markdown
---
name: service-requester
description: Handle service requests to other domains
tools: Bash, Read, Write, TodoWrite
---

# Service Request Handler

## Purpose
Manage cross-domain service requests for lean-canvas projects.

## Workflow

1. **Submit Request**:
   - Use /request-service command
   - Track request ID
   - Create placeholder in 99-research/

2. **Monitor Progress**:
   - Periodic /check-request
   - Update user on status
   - Handle timeouts

3. **Retrieve Results**:
   - /retrieve-results when complete
   - Organize in project structure
   - Signal dependent agents

## Request Templates

### Market Research
```bash
/request-service market-research \
  --scope="$RESEARCH_SCOPE" \
  --depth=comprehensive \
  --context="Canvas: $CANVAS_STAGE"
```

### Fact Verification
```bash
/request-service fact-verification \
  --claims="$CLAIMS_TO_VERIFY" \
  --priority=high
```
```

### Step 4: Update Commands

**UPDATE: lean-canvas/.claude/commands/canvas-research.md**

Add service request option:
```yaml
parameters:
  - method: local|service (default: local)
```

```markdown
## Implementation

When method=service:
1. Submit request to deep-research via message bus
2. Return request ID for tracking
3. Advise user to check status

When method=local:
1. Use existing local research flow
2. WebSearch and basic validation
```

### Step 5: Migration Execution

#### 5.1 Backup Current State
```bash
cd projects/lean-canvas
cp -r .claude .claude.backup-pre-migration
```

#### 5.2 Remove Copied Agents
```bash
rm .claude/agents/deep-research-executor.md
rm .claude/agents/deep-research-fact-checker.md
rm .claude/agents/deep-research-synthesizer.md
```

#### 5.3 Archive DEPENDENCIES.json
```bash
mv .claude/DEPENDENCIES.json .claude/DEPENDENCIES.json.deprecated
```

#### 5.4 Install Service Configuration
```bash
# Copy from sprint artifacts
cp sprint-17/SERVICES.json .claude/
```

#### 5.5 Test Service Flow
```bash
# Terminal 1: lean-canvas
/request-service market-research --scope="test migration"

# Should see:
✅ Service request submitted
Request ID: req-20250916-001
Provider: deep-research
```

## Validation Tests

### Test 1: Basic Service Request
```bash
# From lean-canvas project
/canvas-research market --method=service

# Verify:
- Request created in .message-bus/requests/
- Request ID returned
- Status checkable
```

### Test 2: Results Retrieval
```bash
# After deep-research processes
/retrieve-results req-xxx

# Verify:
- Results copied to 99-research/
- Metadata preserved
- Content accessible
```

### Test 3: Fallback to Local
```bash
# If service unavailable
/canvas-research market --method=local

# Verify:
- Local research executes
- No dependency on deep-research agents
- Results still generated
```

## Rollback Procedure

If issues occur:

### Quick Rollback
```bash
cd projects/lean-canvas
rm -rf .claude
mv .claude.backup-pre-migration .claude
```

### Gradual Rollback
1. Restore DEPENDENCIES.json
2. Re-copy deep-research agents
3. Keep service config for future

## Success Criteria

1. ✅ No deep-research agents in lean-canvas
2. ✅ Service requests work end-to-end
3. ✅ Results retrievable
4. ✅ Existing workflows continue
5. ✅ Performance acceptable

## Timeline

- **Hour 1**: Backup and preparation
- **Hour 2**: Update agents
- **Hour 3**: Test service flow
- **Hour 4**: Validate and document