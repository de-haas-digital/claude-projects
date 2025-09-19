# Integration Patterns for Headless Installation

## Pattern Overview

Three integration patterns for seamless headless installation, ranked by implementation complexity and user experience.

## Pattern 1: Command Delegation (Simplest)

### Concept
Use existing `/validate-installation` command headlessly.

### Implementation
```bash
# In initial Claude session after cloning
result=$(claude --headless \
                --cwd ~/GitHub/claude-projects/projects/installation-system \
                --command "/validate-installation --json")
```

### Flow
```
Clone repos → Invoke command headlessly → Parse results → Present to user
```

### Pros
- Uses existing infrastructure
- No output-style changes needed
- Command already tested

### Cons
- Limited to command functionality
- Less flexible than style invocation

### Integration Code
```python
# Claude's behavior after cloning
def validate_headlessly():
    print("Validating your installation...")

    result = bash("""
        claude --headless \
               --cwd ~/GitHub/claude-projects/projects/installation-system \
               --command "/validate-installation --json" 2>/dev/null
    """)

    if result.success:
        data = json.loads(result.output)
        print(f"✅ Installation validated: {data['status']}")
    else:
        print("Please complete setup manually: cd projects/installation-system && claude")
```

## Pattern 2: Message Bus Style (Proven)

### Concept
Use our proven message bus pattern with structured messages.

### Implementation
```bash
# Send structured message to headless Claude
echo '{"action": "validate", "options": {"fix": true}}' | \
  claude --headless \
         --cwd ~/GitHub/claude-projects/projects/installation-system \
         --style installation-system \
         --output-format json
```

### Flow
```
Clone repos → Send JSON message → Headless processes → Return structured → Parse & present
```

### Message Types
```json
// Validation request
{"action": "validate", "options": {"fix": true, "verbose": false}}

// Configuration request
{"action": "configure", "target": "mcp", "options": {"interactive": false}}

// Status request
{"action": "status", "format": "summary"}
```

### Integration Code
```python
def message_bus_validation():
    message = json.dumps({
        "action": "validate",
        "options": {
            "fix": true,
            "report": "summary"
        }
    })

    result = bash(f"""
        echo '{message}' | \
        claude --headless \
               --cwd ~/GitHub/claude-projects/projects/installation-system \
               --style installation-system \
               --output-format json
    """)

    response = json.loads(result.output)
    process_validation_response(response)
```

### Output-Style Enhancement
```markdown
## MESSAGE BUS MODE

<rules>
When receiving JSON input in headless mode:
1. Parse action and options
2. Execute requested action
3. Return structured response
4. No interactive prompts

Supported actions:
- validate: Check installation
- configure: Setup components
- status: Report current state
</rules>
```

## Pattern 3: Full Style Invocation (Most Seamless)

### Concept
Invoke installation-system style with natural language prompts.

### Implementation
```bash
# Natural language prompt to headless instance
claude --headless \
       --style installation-system \
       --cwd ~/GitHub/claude-projects/projects/installation-system \
       "Please validate my installation and fix any issues found"
```

### Flow
```
Clone repos → Natural prompt → Style processes → Natural response → Present
```

### Prompt Templates
```python
VALIDATION_PROMPT = """
The framework has just been cloned to ~/GitHub/claude-projects.
Please validate the installation:
1. Check all components are present
2. Fix any issues found
3. Configure what's needed
4. Report the status
Return a structured summary.
"""

CONFIGURATION_PROMPT = """
Configure the MCP servers for the framework.
Use default settings where appropriate.
Skip interactive prompts.
Return configuration status.
"""
```

### Integration Code
```python
def style_based_validation():
    print("🔍 Running installation validation...")

    prompt = """
    Validate the Claude Projects Framework installation:
    - Check structure at ~/GitHub/claude-projects
    - Verify components in .claude/
    - Test basic functionality
    - Fix any issues found
    - Return structured status report
    """

    result = bash(f"""
        claude --headless \
               --style installation-system \
               --cwd ~/GitHub/claude-projects/projects/installation-system \
               --output-format json \
               "{prompt}"
    """)

    if result.success:
        report = json.loads(result.output)
        display_validation_report(report)
    else:
        fallback_to_manual()
```

### Output-Style Requirements
```markdown
## HEADLESS NATURAL LANGUAGE MODE

<rules>
When invoked headlessly with natural language:
1. Parse intent from prompt
2. Execute without interaction
3. Use sensible defaults
4. Return structured output
5. Include success status

Response format:
{
  "status": "success|partial|failed",
  "summary": "Human readable summary",
  "details": {...},
  "actions_taken": [...],
  "next_steps": [...]
}
</rules>
```

## Hybrid Pattern: Progressive Enhancement

### Concept
Try best pattern first, fallback gracefully.

### Implementation
```python
def smart_validation():
    """Try patterns in order of preference"""

    # Try 1: Full style invocation
    result = try_style_invocation()
    if result:
        return result

    # Try 2: Message bus
    result = try_message_bus()
    if result:
        return result

    # Try 3: Command delegation
    result = try_command_delegation()
    if result:
        return result

    # Fallback: Manual instructions
    return manual_fallback()
```

## Integration Points

### 1. Installation Prompt Enhancement
```markdown
4. Validate and complete the installation automatically using advanced integration
```

### 2. Claude Instructions Update
```markdown
After cloning, validate using one of these patterns:
1. Try: claude --headless --style installation-system --cwd ...
2. Fallback: claude --headless --command "/validate-installation"
3. Last resort: Manual instructions
```

### 3. Output-Style Updates
Add sections for:
- Headless detection
- Message bus handling
- Natural language parsing
- Structured output generation

### 4. Error Handling
```python
def handle_headless_error(error):
    if "command not found" in error:
        print("Headless mode not available")
        return manual_instructions()
    elif "style not found" in error:
        print("Trying command mode...")
        return try_command_mode()
    else:
        print(f"Validation error: {error}")
        return provide_debug_steps()
```

## Comparison Matrix

| Pattern | Complexity | Flexibility | Reliability | User Experience |
|---------|------------|-------------|-------------|-----------------|
| Command Delegation | Low | Low | High | Good |
| Message Bus | Medium | High | High | Better |
| Full Style | High | Very High | Medium | Best |
| Hybrid | High | Very High | Very High | Best |

## Recommended Approach

**Start with**: Command Delegation (Pattern 1)
- Quickest to implement
- Most reliable
- Good user experience

**Enhance to**: Message Bus (Pattern 2)
- Proven pattern
- More flexible
- Structured communication

**Ultimate goal**: Full Style Invocation (Pattern 3)
- Most seamless
- Natural interaction
- Best user experience

## Implementation Phases

### Phase 1: Command Pattern (Quick Win)
- Implement command delegation
- Test with /validate-installation
- Get working baseline

### Phase 2: Message Bus (Proven)
- Add JSON message handling
- Implement in output-style
- Test structured communication

### Phase 3: Natural Language (Ultimate)
- Add natural language processing
- Enhance output-style
- Achieve seamless experience

### Phase 4: Hybrid Resilience
- Implement fallback chain
- Add error recovery
- Ensure reliability

## Success Metrics

1. **Single Session**: Eliminate cd && claude requirement
2. **Time Saved**: ~30 seconds per installation
3. **Error Recovery**: 95% automated resolution
4. **User Satisfaction**: Seamless experience

## Next Steps

1. Test command delegation pattern
2. Update output-style for headless
3. Implement chosen pattern
4. Add error handling
5. Update documentation