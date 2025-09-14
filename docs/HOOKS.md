# Claude Projects Framework - Hooks System

## Overview

Hooks are event-driven automation scripts that enforce methodology, quality standards, and workflow consistency throughout the Claude Projects Framework. They execute automatically in response to Claude Code tool events, providing guardrails and automation without manual intervention.

## Hook Architecture

### Execution Model

Hooks follow an event-driven architecture:

```
Tool Event Triggered
        ↓
Pre-Hooks Execute (validation)
        ↓
Tool Executes (if not blocked)
        ↓
Post-Hooks Execute (enforcement)
        ↓
Response Delivered
```

### Performance Requirements

Based on Sprint 56 optimization:
- **Framework tier**: 3-5 seconds per hook
- **Domain tier**: 1-2 seconds per hook
- **Builder tier**: 10-30 seconds per hook
- **Maximum timeout**: 60 seconds (hard limit)

### Exit Codes

- `0` - Success, continue operation
- `2` - Block operation with message
- Other - Warning, continue but log

## Naming Convention

As of Sprint 57, all hooks follow a strict naming pattern:

```
{event}-{domain}-{function}.sh
```

Components:
- **event**: `pre`, `post`, `prompt`, `stop`
- **domain**: `framework`, `research`, `builder`, etc.
- **function**: Specific purpose in kebab-case

## Hook Categories

### Framework Hooks (Public Distribution)

Universal framework operations that apply across all domains:

| Hook | Event | Purpose | Performance |
|------|-------|---------|-------------|
| `pre-framework-enforce-initialization.sh` | PreToolUse | Ensures project/sprint initialization | 3-5s |
| `pre-framework-validate-structure.sh` | PreToolUse | Validates project structure compliance | 3-5s |
| `pre-framework-check-boundary.sh` | PreToolUse | Enforces domain boundaries | 3-5s |
| `pre-framework-validate-sprint-naming.sh` | PreToolUse | Validates sprint naming conventions | 3-5s |
| `pre-framework-approval-enforcement.sh` | PreToolUse | Enforces design approval gates | 3-5s |
| `post-framework-design-approval-gate.sh` | PostToolUse | Manages design approval workflow | 3-5s |
| `post-framework-sprint-closedown.sh` | PostToolUse | Automates sprint closure ceremony | 3-5s |
| `post-framework-sync-docs.sh` | PostToolUse | Synchronizes documentation | 3-5s |
| `post-framework-trigger-validation.sh` | PostToolUse | Triggers validation workflows | 3-5s |
| `post-framework-trigger-docs.sh` | PostToolUse | Triggers documentation generation | 3-5s |
| `prompt-framework-trigger-switch.sh` | PromptSubmit | Manages context switching | 3-5s |
| `stop-framework-check-quality.sh` | ConversationEnd | Final quality checks | 3-5s |

### Research Domain Hooks (Public Distribution)

Specialized for deep-research workflows:

| Hook | Event | Purpose | Performance |
|------|-------|---------|-------------|
| `pre-research-validate-plan.sh` | PreToolUse | Validates research plans | 1-2s |
| `pre-research-guard-citations.sh` | PreToolUse | Protects citation integrity | 1-2s |
| `post-research-validate-knowledge.sh` | PostToolUse | Validates knowledge graph updates | 1-2s |
| `post-research-check-quality.sh` | PostToolUse | Ensures research quality standards | 1-2s |
| `post-research-check-transition.sh` | PostToolUse | Manages phase transitions | 1-2s |
| `post-research-validate-iteration.sh` | PostToolUse | Validates iteration cycles | 1-2s |

## Hook Implementation

### Basic Structure

```bash
#!/bin/bash
# Hook: {event}-{domain}-{function}.sh
# Classification: {Framework|Domain|Builder} ({Public|Private})
# Event: {PreToolUse|PostToolUse|PromptSubmit|ConversationEnd}
# Purpose: Clear description
# Domain: {framework|research|builder|etc}
# Performance: {time range} (Sprint 56 {tier} tier)
# Exit codes: 0=success, 2=block

set -e

# Hook logic here

exit 0
```

### Common Patterns

#### File Path Extraction
```bash
FILE_PATH=""
for arg in "$@"; do
  if [[ "$arg" =~ ^[^-] ]] && [[ -n "$arg" ]]; then
    FILE_PATH="$arg"
    break
  fi
done
```

#### Project Detection
```bash
if [[ "$FILE_PATH" =~ projects/([^/]+)/([^/]+)/ ]]; then
  DOMAIN="${BASH_REMATCH[1]}"
  PROJECT="${BASH_REMATCH[2]}"
fi
```

#### Sprint Detection
```bash
if [[ "$FILE_PATH" =~ sprint-([0-9]+) ]]; then
  SPRINT_NUM="${BASH_REMATCH[1]}"
fi
```

#### Blocking with Message
```bash
echo "❌ Operation blocked: Reason for blocking"
echo "💡 Suggestion: How to resolve"
exit 2
```

## Hook Events

### PreToolUse

Executes before tool operations:
- Validates preconditions
- Enforces requirements
- Blocks invalid operations
- Sets up context

**Available Environment**:
- `TOOL_NAME` - Tool being invoked
- `FILE_PATH` - Target file (if applicable)
- Command arguments

### PostToolUse

Executes after tool operations:
- Enforces post-conditions
- Triggers follow-up actions
- Updates tracking
- Generates reports

**Available Environment**:
- `TOOL_NAME` - Tool that was invoked
- `FILE_PATH` - Modified file (if applicable)
- `EXIT_CODE` - Tool exit status

### PromptSubmit

Executes on user prompts:
- Analyzes user intent
- Triggers context switches
- Validates requests
- Provides guidance

**Available Environment**:
- `USER_PROMPT` - User's message
- Current context information

### ConversationEnd

Executes at conversation end:
- Final quality checks
- Cleanup operations
- Report generation
- State persistence

## Configuration

### settings.json Integration

Hooks are registered in `.claude/settings.json`:

```json
{
  "hooks": {
    "pre_tool_use": [
      ".claude/hooks/pre-framework-enforce-initialization.sh",
      ".claude/hooks/pre-framework-validate-structure.sh"
    ],
    "post_tool_use": [
      ".claude/hooks/post-framework-design-approval-gate.sh",
      ".claude/hooks/post-framework-sprint-closedown.sh"
    ],
    "prompt_submit": [
      ".claude/hooks/prompt-framework-trigger-switch.sh"
    ],
    "conversation_end": [
      ".claude/hooks/stop-framework-check-quality.sh"
    ]
  }
}
```

### Execution Order

Hooks execute in alphabetical order within each event type. Use naming prefixes to control order when needed:

```
pre-framework-01-first.sh
pre-framework-02-second.sh
pre-framework-03-third.sh
```

## Advanced Patterns

### Hook-to-Agent Communication

Hooks cannot directly invoke agents. Use the Command Bridge pattern:

```bash
# In hook: Create signal file
cat > /tmp/VALIDATION_NEEDED.json << EOF
{
  "component": "$FILE_PATH",
  "validation_type": "architecture",
  "requested_by": "hook"
}
EOF

# Command bridge reads signal and invokes agent
```

### Parallel Execution

For independent checks, design hooks to run in parallel:

```bash
# Quick check that doesn't depend on others
if [[ -f ".ceremony-state.json" ]]; then
  # Fast validation
  exit 0
fi
```

### State Management

Hooks can maintain state between executions:

```bash
STATE_FILE=".hook-state.json"

# Read state
if [[ -f "$STATE_FILE" ]]; then
  LAST_RUN=$(jq -r '.last_run' "$STATE_FILE")
fi

# Update state
jq -n --arg time "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{last_run: $time}' > "$STATE_FILE"
```

## Testing Hooks

### Manual Testing

```bash
# Test with mock environment
TOOL_NAME="Write" FILE_PATH="/test/file.md" \
  .claude/hooks/pre-framework-validate-structure.sh

# Check exit code
echo "Exit code: $?"
```

### Automated Testing

Create test scripts in `ops/test/hooks/`:

```bash
#!/bin/bash
# test-hook-validation.sh

# Test blocking condition
TOOL_NAME="Write" FILE_PATH="/invalid/path" \
  .claude/hooks/pre-framework-check-boundary.sh

if [[ $? -eq 2 ]]; then
  echo "✅ Hook correctly blocked invalid operation"
else
  echo "❌ Hook failed to block"
  exit 1
fi
```

## Performance Optimization

### Sprint 56 Optimizations

Based on performance analysis:

1. **Minimize File I/O**
   - Cache frequently read files
   - Batch operations
   - Use memory when possible

2. **Optimize Conditionals**
   - Early exit for non-applicable cases
   - Most common cases first
   - Avoid complex regex when simple checks suffice

3. **Parallel Processing**
   - Design for concurrent execution
   - Avoid shared state
   - Use file locks when necessary

### Performance Monitoring

```bash
# Add timing to hooks
START=$(date +%s%N)

# Hook logic here

END=$(date +%s%N)
DURATION=$((($END - $START) / 1000000))
echo "Hook executed in ${DURATION}ms"
```

## Troubleshooting

### Common Issues

#### Hook Not Executing
- Check registration in settings.json
- Verify file permissions (executable)
- Check hook naming convention
- Review event type mapping

#### Hook Timeout
- Profile execution time
- Optimize file operations
- Consider async patterns
- Split into multiple hooks

#### Blocking Incorrectly
- Review exit codes
- Check condition logic
- Validate regex patterns
- Test edge cases

### Debug Mode

Enable debug output in hooks:

```bash
DEBUG=${DEBUG:-false}

if [[ "$DEBUG" == "true" ]]; then
  echo "[DEBUG] FILE_PATH: $FILE_PATH"
  echo "[DEBUG] TOOL_NAME: $TOOL_NAME"
  set -x  # Enable trace mode
fi
```

## Best Practices

### DO:
- ✅ Keep execution under tier limits
- ✅ Use clear, descriptive messages
- ✅ Exit early for non-applicable cases
- ✅ Follow naming conventions strictly
- ✅ Document purpose and behavior

### DON'T:
- ❌ Block research directories (99-research/)
- ❌ Perform heavy computations
- ❌ Make network requests
- ❌ Modify files directly
- ❌ Create infinite loops

## Creating New Hooks

### Using claude-projects-hook-manager

The recommended way to create hooks:

```bash
# Use the specialized agent
/task claude-projects-hook-manager "Create a pre-hook for validating test coverage"
```

### Manual Creation

1. **Determine Classification**:
   - Framework: Universal operations
   - Domain: Domain-specific logic
   - Builder: Development tools

2. **Choose Event Type**:
   - Pre: Validation before
   - Post: Actions after
   - Prompt: User input handling
   - Stop: Cleanup

3. **Implement Logic**:
   - Follow template structure
   - Include performance tier
   - Document thoroughly
   - Test comprehensively

4. **Register Hook**:
   - Add to settings.json
   - Update MANIFEST.md
   - Test integration

## Migration Guide

### From Old Naming to Sprint 57 Convention

Old format:
```
pre-write-validate.sh
post-edit-sync.sh
```

New format:
```
pre-framework-validate-structure.sh
post-framework-sync-docs.sh
```

Migration script available in Sprint 57 deliverables.

## Future Enhancements

### Planned Features
- Hook composition and chaining
- Conditional execution rules
- Performance profiling integration
- Visual hook flow editor
- Hook marketplace for sharing

### Community Contributions
- Submit hooks via pull requests
- Include comprehensive tests
- Document use cases
- Follow naming conventions
- Maintain performance standards

---

*Claude Projects Framework - Hooks System v3.0*
*Last Updated: Sprint 57*
*Performance Standards: Sprint 56*