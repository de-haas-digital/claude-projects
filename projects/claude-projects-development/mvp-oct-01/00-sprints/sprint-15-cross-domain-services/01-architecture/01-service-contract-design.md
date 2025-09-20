# Service Contract Design

## Overview

Service contracts define what capabilities each domain offers to other domains, creating a marketplace of specialized services without asset duplication.

## Contract Structure

### Service Definition Format (.claude/services/{service-name}.yaml)

```yaml
version: "1.0"
service:
  name: deep-market-research
  domain: deep-research
  description: Comprehensive market research and validation

capabilities:
  - market-analysis
  - competitor-research
  - customer-validation
  - trend-analysis

request_schema:
  type: object
  required:
    - research_type
    - scope
    - depth
  properties:
    research_type:
      enum: [market, customer, competitive, trend]
    scope:
      type: string
      description: Research boundaries and focus
    depth:
      enum: [light, standard, comprehensive]
    context:
      type: object
      description: Optional context from requesting domain
    delivery:
      type: object
      properties:
        format:
          enum: [markdown, json, structured]
        location:
          type: string
          description: Where to deliver results

response_schema:
  type: object
  properties:
    status:
      enum: [accepted, completed, failed]
    request_id:
      type: string
    results_location:
      type: string
    metadata:
      type: object

sla:
  light: "2-4 hours"
  standard: "1-2 days"
  comprehensive: "3-5 days"

prerequisites:
  - Clear research questions
  - Defined success criteria
```

## Service Registry

### Master Registry (.claude/SERVICES.json)

```json
{
  "version": "1.0",
  "services": {
    "deep-research": [
      {
        "service": "deep-market-research",
        "file": "services/deep-market-research.yaml",
        "status": "active"
      },
      {
        "service": "fact-verification",
        "file": "services/fact-verification.yaml",
        "status": "active"
      }
    ],
    "lean-canvas": [
      {
        "service": "canvas-validation",
        "file": "services/canvas-validation.yaml",
        "status": "active"
      }
    ],
    "app-prototyping": [
      {
        "service": "ui-generation",
        "file": "services/ui-generation.yaml",
        "status": "planned"
      }
    ]
  }
}
```

## Contract Lifecycle

### 1. Service Publication
- Domain defines service in .claude/services/
- Registers in SERVICES.json
- Creates service handler (agent/hook)

### 2. Service Discovery
- Consumer domains query SERVICES.json
- Read service contracts for capabilities
- Validate compatibility

### 3. Contract Validation
- Request schema validation
- Prerequisite checking
- SLA acknowledgment

### 4. Service Versioning
- Backward compatibility requirements
- Deprecation notices
- Migration guides

## Integration Points

### With Existing Architecture

1. **Agents**: Service handlers implemented as specialized agents
2. **Hooks**: Pre/post service execution hooks
3. **Commands**: /list-services, /request-service commands
4. **Output-styles**: Service-aware workflow patterns

### Migration Path

From DEPENDENCIES.json:
```json
// OLD: Asset copying
"dependencies": [{
  "source": "deep-research",
  "assets": ["agents/deep-research-executor.md"]
}]

// NEW: Service consumption
"services": [{
  "provider": "deep-research",
  "service": "deep-market-research",
  "usage": "on-demand"
}]
```

## Contract Examples

### Example 1: Research Service (Provider: deep-research)

```yaml
service:
  name: deep-market-research
  capabilities:
    - Full market analysis
    - Statistical validation
    - Academic research integration
```

### Example 2: Canvas Validation (Provider: lean-canvas)

```yaml
service:
  name: canvas-validation
  capabilities:
    - Business model validation
    - Hypothesis testing
    - Pivot recommendations
```

### Example 3: UI Generation (Provider: app-prototyping)

```yaml
service:
  name: ui-generation
  capabilities:
    - Component generation
    - Design system creation
    - Responsive layouts
```

## Benefits

1. **True Specialization**: Domains focus on core competencies
2. **No Duplication**: Services run in provider domain
3. **Clear Interfaces**: Standardized contracts
4. **Scalability**: Easy to add new services
5. **Maintainability**: Single source of truth per service