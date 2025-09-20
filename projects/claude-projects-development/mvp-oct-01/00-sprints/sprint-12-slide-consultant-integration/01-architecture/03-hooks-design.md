# Integration Hooks Design

## Hook Architecture

### 1. Primary Hooks

#### post-research-synthesis-complete.sh
**Purpose**: Trigger presentation generation after synthesis
**Classification**: research-*
**Distribution**: deep-research domain only

```bash
#!/bin/bash
set -e

# Hook: post-research-synthesis-complete
# Purpose: Auto-generate presentation after synthesis
# Timeout: 60 seconds

PROJECT_DIR="$(pwd)"
SPRINT_DIR="$(find . -type d -name '00-sprints' -exec find {} -type d -name 'sprint-*' -maxdepth 1 \; | sort | tail -1)"

# Check if synthesis complete
if [[ ! -f "${SPRINT_DIR}/03-synthesis/synthesis-report.md" ]]; then
  echo "Synthesis not complete, skipping presentation generation"
  exit 0
fi

# Template detection
find_template() {
  local templates=()
  
  # Check 00-pm directory
  if [[ -d "${PROJECT_DIR}/00-pm" ]]; then
    templates+=($(find "${PROJECT_DIR}/00-pm" -name "*.pptx" -type f 2>/dev/null))
  fi
  
  # Return first template or "default"
  if [[ ${#templates[@]} -gt 0 ]]; then
    echo "${templates[0]}"
  else
    echo "default"
  fi
}

TEMPLATE=$(find_template)

# Create presentation request via message bus
REQUEST_ID="presentation-$(date +%s)"
REQUEST_FILE="${HOME}/GitHub/claude-projects/.message-bus/requests/${REQUEST_ID}.json"

cat > "${REQUEST_FILE}" <<EOF
{
  "id": "${REQUEST_ID}",
  "type": "presentation_generation",
  "source": "deep-research",
  "target": "framework",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "payload": {
    "synthesis_path": "${SPRINT_DIR}/03-synthesis/synthesis-report.md",
    "template": "${TEMPLATE}",
    "output_path": "${SPRINT_DIR}/99-artifacts/management-presentation.pptx",
    "pyramid_requirements": {
      "min_score": 70,
      "methodology": "auto-detect"
    }
  }
}
EOF

echo "✅ Presentation request created: ${REQUEST_ID}"
exit 0
```

#### post-sprint-closedown-presentation.sh
**Purpose**: Generate final presentation during sprint closedown
**Classification**: universal-*
**Distribution**: All domains

```bash
#!/bin/bash
set -e

# Hook: post-sprint-closedown-presentation
# Purpose: Generate presentation during sprint finalization
# Timeout: 60 seconds

# Only for research sprints
if [[ ! -d "99-research" ]]; then
  exit 0  # Not a research sprint
fi

# Similar logic to synthesis-complete hook
# But includes all sprint artifacts, not just synthesis
```

### 2. Supporting Hooks

#### pre-presentation-template-validate.sh
**Purpose**: Validate template before generation
**Classification**: framework-*
**Distribution**: Framework operations

```bash
#!/bin/bash
# Validate template accessibility and format
# Block if template invalid
# Exit code 2 to block, 0 to proceed
```

#### post-presentation-delivery-confirm.sh
**Purpose**: Verify presentation delivery
**Classification**: framework-*
**Distribution**: Framework operations

```bash
#!/bin/bash
# Confirm PowerPoint file created
# Log delivery metrics
# Alert on failures
```

## Hook Registration

### settings.json Integration
```json
{
  "hooks": {
    "post-write": [
      {
        "pattern": "**/03-synthesis/synthesis-report.md",
        "script": ".claude/hooks/post-research-synthesis-complete.sh"
      }
    ],
    "post-task": [
      {
        "pattern": "sprint-closedown",
        "script": ".claude/hooks/post-sprint-closedown-presentation.sh"
      }
    ],
    "pre-task": [
      {
        "pattern": "presentation-generation",
        "script": ".claude/hooks/pre-presentation-template-validate.sh"
      }
    ]
  }
}
```

## Message Bus Integration

### Request Processing Flow
1. Hook creates request in `.message-bus/requests/`
2. Monitor hook detects new request
3. Spawns headless Claude: `claude -p --allowed-tools "Read mcp TodoWrite"`
4. Framework-slide-consultant processes request
5. Delivers presentation to specified location
6. Creates response in `.message-bus/responses/`

### Request Schema
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "object",
  "required": ["id", "type", "source", "target", "payload"],
  "properties": {
    "id": {"type": "string"},
    "type": {"enum": ["presentation_generation"]},
    "source": {"type": "string"},
    "target": {"enum": ["framework"]},
    "payload": {
      "type": "object",
      "required": ["synthesis_path", "output_path"],
      "properties": {
        "synthesis_path": {"type": "string"},
        "template": {"type": "string"},
        "output_path": {"type": "string"},
        "pyramid_requirements": {"type": "object"}
      }
    }
  }
}
```

## Error Handling

### Hook Failure Modes
1. **Synthesis not found**: Silent exit (not an error)
2. **Template inaccessible**: Log warning, use default
3. **Message bus unavailable**: Queue for retry
4. **Timeout exceeded**: Kill process, log error

### Recovery Strategies
- Exponential backoff for retries
- Dead letter queue for failed requests
- Manual fallback via command invocation

## Performance Requirements

### Execution Time Limits
- Hook execution: < 5 seconds
- Template detection: < 1 second
- Request creation: < 1 second
- Total overhead: < 10 seconds

### Resource Constraints
- Memory usage: < 50MB
- File I/O: Minimal, async where possible
- CPU: Single-threaded, non-blocking

## Testing Strategy

### Unit Tests
- Template detection with various layouts
- Request creation and validation
- Error handling paths

### Integration Tests
- End-to-end synthesis trigger
- Message bus communication
- Sprint closedown flow

### Performance Tests
- Hook execution time measurement
- Concurrent request handling
- Resource usage monitoring