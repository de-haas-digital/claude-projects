# Deep-Research Domain Migration

## Current State

### Agents Being Used by Others
```
deep-research/.claude/agents/
├── deep-research-executor.md      # Used by lean-canvas
├── deep-research-fact-checker.md  # Used by lean-canvas
├── deep-research-synthesizer.md   # Used by lean-canvas
└── ... (other research agents)
```

### No Service Interface
- Agents are copied directly
- No service contracts
- No request handling

## Migration Changes

### Step 1: Define Services

**NEW: deep-research/.claude/services/market-research.yaml**
```yaml
version: "1.0"
service:
  name: market-research
  domain: deep-research
  description: Comprehensive market research and analysis

capabilities:
  - market-analysis
  - competitor-research
  - customer-validation
  - trend-analysis
  - statistical-validation

request_schema:
  type: object
  required: ["scope"]
  properties:
    scope:
      type: string
      description: Research scope and requirements
    depth:
      type: string
      enum: [light, standard, comprehensive]
      default: standard
    context:
      type: string
      description: Additional context from requester
    focus_areas:
      type: array
      items:
        type: string
      description: Specific areas to investigate

response_format:
  location: "projects/deep-research/services/{request-id}/"
  structure:
    - RESULTS.md          # Executive summary
    - market-analysis.md  # Detailed findings
    - data/              # Supporting data
    - sources.md         # References

sla:
  light: "4-8 hours"
  standard: "1-2 days"
  comprehensive: "3-5 days"

handler: service-handler
```

**NEW: deep-research/.claude/services/fact-verification.yaml**
```yaml
version: "1.0"
service:
  name: fact-verification
  domain: deep-research
  description: Deep fact-checking and claim verification

capabilities:
  - claim-verification
  - source-validation
  - statistical-checking
  - cross-reference-analysis

request_schema:
  type: object
  required: ["claims"]
  properties:
    claims:
      type: array
      items:
        type: string
      description: Claims to verify
    priority:
      type: string
      enum: [low, normal, high]
      default: normal
    evidence_required:
      type: boolean
      default: true

sla:
  standard: "2-4 hours"

handler: service-handler
```

### Step 2: Create Service Handler

**NEW: deep-research/.claude/agents/service-handler.md**
```markdown
---
name: service-handler
description: Process incoming service requests from message bus
tools: Read, Write, Task, TodoWrite, Bash
---

# Deep-Research Service Handler

## Purpose
Process service requests from other domains via the message bus.

## Workflow

### 1. Request Processing

When activated (via monitor or manual):

1. **Read Request**:
```bash
REQUEST_FILE=".message-bus/requests/$REQUEST_ID.json"
SERVICE=$(jq -r '.service.name' $REQUEST_FILE)
SCOPE=$(jq -r '.payload.scope' $REQUEST_FILE)
DEPTH=$(jq -r '.payload.depth // "standard"' $REQUEST_FILE)
```

2. **Create Project**:
```bash
PROJECT_DIR="projects/deep-research/services/$REQUEST_ID"
mkdir -p $PROJECT_DIR/{00-sprints,99-artifacts}
```

3. **Delegate to Appropriate Agent**:

For market-research:
```
Task: deep-research-executor
Project: services/$REQUEST_ID
Instructions: |
  Conduct $DEPTH market research
  Scope: $SCOPE
  Output to: 99-artifacts/
```

For fact-verification:
```
Task: deep-research-fact-checker
Project: services/$REQUEST_ID
Claims: $CLAIMS
Priority: $PRIORITY
```

### 2. Result Packaging

After research completes:

1. **Create Summary**:
```markdown
# RESULTS.md
Executive summary of findings
Key insights and recommendations
```

2. **Organize Artifacts**:
```
services/$REQUEST_ID/
├── RESULTS.md
├── 99-artifacts/
│   ├── market-analysis.md
│   ├── competitor-matrix.csv
│   └── data/
└── metadata.json
```

3. **Write Response**:
```json
{
  "id": "$REQUEST_ID",
  "status": "completed",
  "results": {
    "location": "projects/deep-research/services/$REQUEST_ID/"
  }
}
```

### 3. Quality Assurance

Before marking complete:
- Validate all required outputs present
- Check confidence scores
- Verify source citations
- Ensure SLA compliance

## Service-Specific Handlers

### Market Research Handler
- Creates research sprint
- Runs search batches
- Synthesizes findings
- Packages for business use

### Fact Verification Handler
- Extracts claims
- Searches multiple sources
- Cross-references findings
- Provides confidence scores
```

### Step 3: Setup Monitoring

**UPDATE: deep-research/.claude/hooks/startup.sh**
```bash
#!/bin/bash
# Auto-start service monitor when entering deep-research domain

echo "🚀 Starting deep-research services..."

# Start request monitor
~/.claude/hooks/post-service-request-monitor.sh --background

# Show service status
echo "📡 Services active:"
echo "  • market-research (SLA: 1-2 days)"
echo "  • fact-verification (SLA: 2-4 hours)"
echo ""
echo "📬 Check requests: /list-requests"
```

### Step 4: Create Service Registry Entry

**UPDATE: .message-bus/registry.json**
```json
{
  "services": {
    "deep-research": [
      {
        "service": "market-research",
        "description": "Comprehensive market research and analysis",
        "capabilities": ["market-analysis", "competitor-research"],
        "sla": {
          "light": "4-8 hours",
          "standard": "1-2 days",
          "comprehensive": "3-5 days"
        },
        "status": "active"
      },
      {
        "service": "fact-verification",
        "description": "Deep fact-checking and validation",
        "capabilities": ["claim-verification", "source-validation"],
        "sla": {
          "standard": "2-4 hours"
        },
        "status": "active"
      }
    ]
  }
}
```

### Step 5: Migration Execution

#### 5.1 Install Service Definitions
```bash
cd projects/deep-research
mkdir -p .claude/services
cp sprint-17/services/*.yaml .claude/services/
```

#### 5.2 Install Service Handler
```bash
cp sprint-17/agents/service-handler.md .claude/agents/
```

#### 5.3 Update Registry
```bash
# Update central registry
cp sprint-17/registry-updates.json ~/.message-bus/registry.json
```

#### 5.4 Start Monitoring
```bash
# In deep-research terminal
.claude/hooks/post-service-request-monitor.sh --background

# Verify
ps aux | grep service-monitor
```

#### 5.5 Test Request Processing
```bash
# Create test request (from another terminal)
cat > ~/.message-bus/requests/req-test-002.json <<EOF
{
  "id": "req-test-002",
  "service": {
    "provider": "deep-research",
    "name": "market-research"
  },
  "payload": {
    "scope": "Test request for migration",
    "depth": "light"
  }
}
EOF

# Monitor should detect and process
```

## Service Patterns

### Pattern 1: Sprint-Based Research
For comprehensive requests, create full sprint:
```
services/req-xxx/00-sprints/sprint-01/
├── 01-planning/
├── 02-research/
├── 03-validation/
└── 99-artifacts/
```

### Pattern 2: Direct Execution
For simple requests, direct output:
```
services/req-xxx/
├── RESULTS.md
└── findings.md
```

### Pattern 3: Batch Processing
For multiple related requests:
```
services/batch-xxx/
├── req-001/
├── req-002/
└── req-003/
```

## Success Criteria

1. ✅ Services registered in message bus
2. ✅ Monitor detects requests
3. ✅ Handler processes correctly
4. ✅ Results written to correct location
5. ✅ Response posted to message bus

## Timeline

- **Hour 1**: Install service definitions
- **Hour 2**: Deploy service handler
- **Hour 3**: Start monitoring
- **Hour 4**: Test end-to-end flow