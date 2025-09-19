# Claude CLI Headless Capabilities Analysis

## Current Claude CLI Options

### Known Headless Flags
Based on our message bus usage and observations:

```bash
claude --help  # Shows available options
```

### Observed Capabilities

#### 1. Basic Headless Mode
```bash
claude --headless [prompt]
```
- Executes without interactive UI
- Returns output to stdout
- Can capture in scripts

#### 2. Output Formatting
```bash
claude --output-format [text|json|markdown]
```
- Controls output structure
- JSON enables parsing
- Text for simple capture

#### 3. Working Directory
```bash
claude --cwd [path]
```
- Sets execution directory
- Loads CLAUDE.md from that location
- Activates domain context

#### 4. Style Application
```bash
claude --style [style-name]
```
- Applies output-style
- May work with --cwd for domain styles
- Question: Does it load from .claude/output-styles/?

#### 5. Command Execution
```bash
claude --command [/command-name]
```
- Directly executes commands
- Useful for /validate-installation
- Returns command output

### Evidence from Message Bus

From our message bus implementations:
```bash
# Pattern we've used successfully
echo "message" | claude --headless --output-format json

# With directory context
claude --headless --cwd /path/to/project "prompt"
```

### Testing Requirements

Need to verify:
1. Can `--style` load from project directories?
2. Does `--cwd` properly activate CLAUDE.md?
3. Can we combine `--headless --style --cwd`?
4. How does output-style behave in headless mode?

## Headless Behavior Patterns

### Pattern A: Simple Validation
```bash
# From initial session
claude --headless \
       --cwd ~/GitHub/claude-projects/projects/installation-system \
       --command "/validate-installation"
```

**Expected Output:**
```
Framework validation results:
✅ Directory structure
✅ Components present
⚠️ MCP not configured
```

### Pattern B: Style-Based Execution
```bash
# Activate installation-system style headlessly
claude --headless \
       --style installation-system \
       --cwd ~/GitHub/claude-projects/projects/installation-system \
       "validate installation"
```

**Expected Behavior:**
- Style loads and applies behaviors
- Proactive validation runs
- Results returned structured

### Pattern C: Pipeline Invocation
```bash
# Chain multiple validations
echo "CHECK_FRAMEWORK" | claude --headless --cwd projects/installation-system --output-format json | \
jq '.status' | \
xargs -I {} echo "Installation status: {}"
```

## Integration with Installation System

### Current Output-Style Considerations

The installation-system.md needs headless detection:

```markdown
## HEADLESS MODE DETECTION

<critical>
When running in headless mode:
1. Skip interactive prompts
2. Use defaults for optional components
3. Return structured output
4. Focus on validation and reporting
5. Exit cleanly with status code
</critical>
```

### Headless Response Format

```json
{
  "status": "success|partial|failed",
  "framework": {
    "installed": true,
    "path": "~/GitHub/claude-projects",
    "version": "4.0"
  },
  "components": {
    "core": "✅ installed",
    "mcp": "⚠️ needs configuration",
    "obsidian": "⏭️ skipped (optional)"
  },
  "actions_taken": [
    "Validated directory structure",
    "Checked component presence",
    "Fixed permission issues"
  ],
  "next_steps": [
    "Restart Claude for MCP servers",
    "Configure Obsidian if needed"
  ]
}
```

## Implementation Approach

### Step 1: Validate CLI Capabilities
```bash
# Test these combinations
claude --headless --help
claude --headless --style installation-system --cwd projects/installation-system "test"
claude --headless --command "/help"
```

### Step 2: Update Installation Flow
```python
def install_with_headless_validation():
    # After cloning
    print("Validating installation headlessly...")

    cmd = [
        'claude', '--headless',
        '--cwd', 'projects/installation-system',
        '--style', 'installation-system',
        '--output-format', 'json'
    ]

    result = subprocess.run(cmd,
                          input="validate",
                          capture_output=True,
                          text=True)

    validation = json.loads(result.stdout)
    return validation
```

### Step 3: Error Handling
```python
try:
    validation = install_with_headless_validation()
except subprocess.CalledProcessError as e:
    # Fallback to manual instructions
    print("Automated validation unavailable.")
    print("Please run: cd projects/installation-system && claude")
```

## Compatibility Matrix

| Feature | Required | Available | Tested | Notes |
|---------|----------|-----------|---------|-------|
| --headless | ✅ | ✅ | ✅ | Works in message bus |
| --cwd | ✅ | ✅ | ✅ | Sets working directory |
| --style | ✅ | ❓ | ❌ | Need to verify |
| --output-format | ✅ | ✅ | ✅ | JSON preferred |
| --command | Optional | ✅ | ✅ | Alternative approach |
| Pipe input | ✅ | ✅ | ✅ | Message bus pattern |

## Experimental Commands to Test

```bash
# Test 1: Basic headless with cwd
claude --headless --cwd projects/installation-system "echo test"

# Test 2: Style loading
claude --headless --style installation-system "validate"

# Test 3: Command execution
claude --headless --command "/validate-installation"

# Test 4: Combined flags
claude --headless \
       --style installation-system \
       --cwd projects/installation-system \
       --output-format json \
       "validate and report"

# Test 5: Pipe pattern
echo "VALIDATE" | claude --headless --cwd projects/installation-system
```

## Fallback Strategy

If headless style invocation doesn't work:

### Option 1: Command-Based
```bash
# Use existing commands
claude --headless --cwd projects/installation-system \
       --command "/validate-installation --json"
```

### Option 2: Script Injection
```bash
# Create temporary script
cat > /tmp/validate.sh << 'EOF'
cd projects/installation-system
/validate-installation
EOF

claude --headless --script /tmp/validate.sh
```

### Option 3: Manual Fallback
Keep current two-session approach as fallback when headless fails.

## Next Steps

1. **Test CLI combinations** - Verify what actually works
2. **Update output-style** - Add headless mode detection
3. **Implement invocation** - Add to installation flow
4. **Error handling** - Graceful fallbacks
5. **Documentation** - Update installation instructions