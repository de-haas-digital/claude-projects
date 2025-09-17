---
name: request-research
description: Send a research request to deep-research domain via message bus
domain: lean-canvas
---

# Request Research Command

Sends a research request to the deep-research domain using the message bus architecture.

## Usage

```bash
/request-research [query]
```

## Parameters

- `query` (optional): Specific research question. If not provided, uses configuration from `research-request.json`

## Examples

```bash
# Use default configuration
/request-research

# Specific query
/request-research "AI healthcare market size and growth projections 2025"
```

## Implementation

```bash
#!/bin/bash

QUERY="${1:-}"
MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"

# If query provided, create research-request.json
if [[ -n "$QUERY" ]]; then
  cat > research-request.json <<EOF
{
  "query": "$QUERY",
  "depth": "comprehensive",
  "focus_areas": ["market_analysis", "competitors", "trends"]
}
EOF
  echo "📝 Research request prepared: $QUERY"
fi

# Trigger the research request hook
if [[ -x "$HOME/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/post-canvas-request-research.sh" ]]; then
  "$HOME/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/post-canvas-request-research.sh"
else
  echo "❌ Research request hook not found"
  exit 1
fi

# Monitor for response
if [[ -f ".research-request-id" ]]; then
  REQUEST_ID=$(cat .research-request-id)
  echo "📊 Monitoring request: $REQUEST_ID"
  echo "   Check status with: /check-research"
fi
```

## Related Commands

- `/check-research` - Check status of research request
- `/cancel-research` - Cancel pending research request
- `/list-research` - List all research requests