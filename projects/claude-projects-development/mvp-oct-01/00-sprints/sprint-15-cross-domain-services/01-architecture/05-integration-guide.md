# Cross-Domain Service Integration Guide

## Complete Example: Lean Canvas Requesting Deep Research

This guide demonstrates how the cross-domain service architecture enables lean-canvas to request deep market research without copying any agents.

## Scenario

A lean-canvas project needs comprehensive market research for validating assumptions about the European sustainable packaging market.

## Step-by-Step Flow

### 1. Service Discovery (Lean-Canvas User)

```bash
# User in lean-canvas project checks available services
/list-services --capability=market-research

# Output shows deep-research offers the service
deep-research: deep-market-research (SLA: 1-5 days)
```

### 2. Service Request Submission

```bash
# User submits request from lean-canvas project
/request-service deep-market-research \
  --scope="European sustainable packaging market analysis:
    - Market size and growth projections 2024-2030
    - Regulatory landscape and upcoming changes
    - Major competitors and market share
    - Customer segments and pain points
    - Technology trends and innovations" \
  --depth=comprehensive \
  --context="Validating lean canvas for B2B sustainable packaging startup"

# System creates request file
projects/deep-research/.requests/req-20250916-001-canvas-research.json
```

### 3. Provider Detection (Deep-Research Domain)

```bash
# Hook detects new request
.claude/hooks/post-request-monitor.sh

# Provider command shows pending request
/provide-service list

# Provider accepts request
/provide-service accept req-20250916-001-canvas-research
```

### 4. Service Execution (Deep-Research)

```bash
# Deep-research agents execute the research
Task: deep-research-executor
Project: projects/deep-research/canvas-request-001/

# Research workflow creates:
00-sprints/sprint-01-market-research/
├── 01-planning/
├── 02-execution/
├── 03-validation/
├── 04-synthesis/
└── 05-reports/
    ├── executive-summary.md
    ├── market-analysis.md
    ├── competitor-landscape.md
    └── recommendations.md
```

### 5. Result Delivery

```bash
# Provider completes and delivers
/provide-service complete req-20250916-001-canvas-research \
  --results=05-reports/

# System copies to shared workspace
projects/.shared/results/req-20250916-001-canvas-research/
├── metadata.json
├── executive-summary.md
├── market-analysis.md
├── competitor-landscape.md
├── recommendations.md
└── data/
    └── market-stats.json

# Signal sent to lean-canvas
projects/lean-canvas/.claude/signals/request-complete.signal
```

### 6. Result Retrieval (Lean-Canvas)

```bash
# User checks request status
/check-request req-20250916-001

Status: COMPLETED
Results ready for retrieval

# User retrieves results
/retrieve-results req-20250916-001 \
  --destination=99-research/deep-research/

# Results integrated into lean-canvas project
projects/lean-canvas/sustainable-packaging/99-research/deep-research/
├── executive-summary.md
├── market-analysis.md
├── competitor-landscape.md
└── recommendations.md
```

### 7. Canvas Update

```bash
# Lean-canvas agents use research results
Task: lean-canvas-validator
Instructions: "Validate canvas assumptions using research in 99-research/deep-research/"

# Canvas updated with evidence-based insights
- Problem segment validated with market data
- Customer segments refined based on research
- Competitive advantage identified from landscape analysis
- Revenue model adjusted per market insights
```

## Benefits Demonstrated

### 1. No Asset Duplication
- No deep-research agents copied to lean-canvas
- Each domain uses its native agents only
- Clean separation of concerns

### 2. True Domain Leveraging
- Deep-research executes in its specialized environment
- Uses its full agent portfolio and workflows
- Maintains its quality standards

### 3. Async Collaboration
- Request submitted and forgotten
- Work proceeds independently
- Results retrieved when ready

### 4. Clean Interfaces
- Standardized request format
- Clear service contracts
- Predictable delivery

### 5. Traceable Process
- Request ID tracks entire flow
- Metadata preserves context
- Audit trail maintained

## Configuration Required

### For Lean-Canvas Domain

```json
// .claude/SERVICES-CONSUMER.json
{
  "consumes": [
    {
      "provider": "deep-research",
      "services": ["deep-market-research", "fact-verification"]
    }
  ],
  "delivery_preference": "shared",
  "notification": "signal"
}
```

### For Deep-Research Domain

```yaml
# .claude/services/deep-market-research.yaml
service:
  name: deep-market-research
  domain: deep-research
capabilities:
  - market-analysis
  - competitor-research
  - customer-validation
sla:
  light: "4-8 hours"
  standard: "1-2 days"
  comprehensive: "3-5 days"
```

### Shared Infrastructure

```bash
# Create shared workspace (one-time setup)
mkdir -p projects/.shared/{results,staging,templates}

# Install orchestration commands
cp commands/*.md ~/.claude/commands/

# Configure cleanup hooks
cp hooks/post-shared-cleanup.sh ~/.claude/hooks/
```

## Migration from DEPENDENCIES.json

### Before (Asset Copying)

```json
// lean-canvas DEPENDENCIES.json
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
- 3 agents copied to lean-canvas
- Agents out of sync when updated
- Lean-canvas has to understand deep-research agents

### After (Service Requests)

```json
// lean-canvas SERVICES-CONSUMER.json
{
  "consumes": [{
    "provider": "deep-research",
    "services": ["deep-market-research"]
  }]
}
```

**Benefits**:
- No agents copied
- Always uses latest version
- Clean service interface

## Implementation Phases

### Phase 1: Core Infrastructure (Week 1)
- [ ] Shared workspace setup
- [ ] Basic request/response protocol
- [ ] Signal mechanism

### Phase 2: Commands (Week 2)
- [ ] /list-services
- [ ] /request-service
- [ ] /check-request
- [ ] /retrieve-results

### Phase 3: Provider Tools (Week 3)
- [ ] /provide-service
- [ ] Provider-side automation
- [ ] Result delivery workflow

### Phase 4: Production (Week 4)
- [ ] Error handling
- [ ] Cleanup automation
- [ ] Performance optimization
- [ ] Documentation

## Success Criteria

1. **Functional**: Services can be requested and fulfilled
2. **Performance**: <5 min request submission to acknowledgment
3. **Reliability**: 95% success rate
4. **Usability**: Single command to request services
5. **Maintainability**: Clear separation of concerns

## Next Steps

1. Review and approve architecture
2. Implement Phase 1 infrastructure
3. Test with lean-canvas ↔ deep-research
4. Expand to other domain pairs
5. Deprecate DEPENDENCIES.json pattern