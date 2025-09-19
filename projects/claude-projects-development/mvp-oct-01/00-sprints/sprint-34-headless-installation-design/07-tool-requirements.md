# Installation System Tool Requirements

## Complete Tool List for Print Mode Validation

The installation-system requires these tools to function properly:

### Core Tools
| Tool | Purpose | Used For |
|------|---------|----------|
| **Read** | File reading | Reading configuration files, documentation, CLAUDE.md |
| **Bash** | System commands | Checking directories, running system validation |
| **Grep** | Pattern search | Finding specific content in files |
| **Glob** | File patterns | Finding files by wildcard patterns |
| **Write** | File creation | Creating missing configuration files |

### Agent Tools
| Tool | Purpose | Used For |
|------|---------|----------|
| **Task** | Agent invocation | Calling specialized installation agents |
| **TodoWrite** | Progress tracking | Tracking validation steps |

### External Tools
| Tool | Purpose | Used For |
|------|---------|----------|
| **WebFetch** | Web resources | Fetching online documentation |
| **WebSearch** | Solution search | Finding solutions to issues |

## Agent Tool Requirements

### installation-system-validator
```yaml
tools: Read, Bash, Grep, TodoWrite
```

### installation-system-environment-checker
```yaml
tools: Read, Bash, Grep, Glob, Write, WebFetch
```

### installation-system-orchestrator
```yaml
tools: Bash, Read, Write, TodoWrite
```

### installation-system-gap-detector
```yaml
tools: Read, Grep, WebSearch
```

### installation-issue-reporter
```yaml
tools: Read, Bash, Grep, WebSearch
```

## Print Mode Command

### Full Validation Command
```bash
claude -p \
  --allowed-tools "Read Bash Grep Glob Write Task TodoWrite WebFetch WebSearch" \
  --output-format text
```

### Minimal Validation Command (Faster)
```bash
claude -p \
  --allowed-tools "Read Bash Glob" \
  --output-format text
```

### With JSON Output
```bash
claude -p \
  --allowed-tools "Read Bash Grep Glob Write Task TodoWrite WebFetch WebSearch" \
  --output-format json
```

## Security Considerations

### Why Explicit Permissions?
- Print mode runs with restricted permissions by default
- Protects user system from unintended modifications
- Makes tool usage transparent to users
- Allows fine-grained control over capabilities

### Permission Modes Available
1. **Default**: Most restrictive, denies most tools
2. **--allowed-tools**: Explicit list of permitted tools
3. **--permission-mode bypassPermissions**: Allow all (not recommended)
4. **--dangerously-skip-permissions**: Complete bypass (avoid)

## Implementation in Code

### Python Example
```python
def get_installation_tools():
    """Return list of tools needed for installation validation"""
    return [
        "Read",      # File reading
        "Bash",      # System commands
        "Grep",      # Pattern search
        "Glob",      # File patterns
        "Write",     # File creation
        "Task",      # Agent invocation
        "TodoWrite", # Progress tracking
        "WebFetch",  # Web resources
        "WebSearch"  # Solution search
    ]

def validate_with_tools():
    """Run validation with all required tools"""
    tools = " ".join(get_installation_tools())
    cmd = ['claude', '-p', '--allowed-tools', tools, '--output-format', 'text']
    # ... rest of implementation
```

### Bash Example
```bash
# Define tools
INSTALLATION_TOOLS="Read Bash Grep Glob Write Task TodoWrite WebFetch WebSearch"

# Run validation
echo "Validate installation" | \
  claude -p --allowed-tools "$INSTALLATION_TOOLS" --output-format text
```

## Troubleshooting

### If Validation Times Out
1. Reduce tool list to essentials: `"Read Bash Glob"`
2. Use simpler validation prompt
3. Avoid Task tool (agent invocation)
4. Set shorter timeout

### If Permissions Denied
1. Check tool names are correct (case-sensitive)
2. Ensure all needed tools are listed
3. Verify Claude version supports the tools
4. Consider using --permission-mode flag

### If Output Not Captured
1. Use --output-format text for simple parsing
2. Use --output-format json for structured data
3. Handle both stdout and stderr
4. Set appropriate timeout value

## Best Practices

1. **Always specify tools explicitly** - Don't rely on defaults
2. **Start with minimal set** - Add tools as needed
3. **Handle timeouts gracefully** - Provide fallback
4. **Parse output robustly** - Check for success indicators
5. **Document tool requirements** - For maintenance