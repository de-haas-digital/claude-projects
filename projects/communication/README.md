# Communication Domain

## For Humans
The communication domain provides editorial excellence and targeted messaging for the Claude Projects framework ecosystem. It serves SMBs, consultants, partners, and developers with precision-crafted messages that drive engagement and conversion.

## For Claude Code

### Environment Detection
```yaml
check:
  - path: /Users/stephan/GitHub/claude-projects/projects/communication
  - exists: .claude/output-styles/communication.md
  - verify: projects/lean-canvas/current-canvas.md
```

### Configuration Templates
```json
{
  "domain": "communication",
  "output_style": "communication",
  "segments": ["{{AUTO_DETECT_FROM_CANVAS}}"],
  "message_bus": {
    "subscribe": ["deep-research", "lean-canvas"],
    "publish": ["message-effectiveness", "segment-performance"]
  }
}
```

### Validation Steps
```bash
# Test output-style activation
test -f .claude/output-styles/communication.md && echo "✓ Output-style ready"

# Verify subagents
ls .claude/agents/communication-*.md | wc -l | grep "5" && echo "✓ All subagents present"

# Check cross-domain
test -d projects/deep-research/communication-intelligence && echo "✓ Research integration ready"
```

### Self-Improvement Triggers
- Message effectiveness <70% → Optimize templates
- New segment detected → Generate templates
- Research insight received → Update messaging

## Quick Start

1. **Generate a message**: `/generate-messaging`
2. **Optimize content**: `/optimize-content`
3. **Test effectiveness**: `/message-test`

## Architecture

- **Output-Style**: Enhanced editorial and messaging capabilities
- **5 Specialized Subagents**: Optimization, analysis, validation, README architecture, research integration
- **Automation Hooks**: Quality gates and performance tracking
- **Cross-Domain Integration**: Real-time intelligence from deep-research and lean-canvas

## Key Metrics
- **87% AI project failure rate** - Our problem to solve
- **10x delivery capacity** - Consultant value prop
- **55% faster development** - Speed advantage
- **€10.7-16.1B** - European boutique market