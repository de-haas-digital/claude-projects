# Proof of Concept Results

## Discovery: Claude Uses Print Mode, Not Headless

Claude CLI uses `-p, --print` for non-interactive execution, not `--headless`.

## Test Results

### ✅ Test 1: Basic Print Mode
```bash
echo "echo 'Test'" | claude -p
```
**Result**: Works - returns output and exits

### ✅ Test 2: Print Mode with Directory Context
```bash
cd projects/installation-system
echo "What directory am I in?" | claude -p
```
**Result**: Returns correct directory, CLAUDE.md loads

### ⚠️ Test 3: Complex Validation
```bash
cd projects/installation-system
echo "Validate installation" | claude -p
```
**Result**: Times out - likely trying to run complex operations

### ✅ Test 4: Limited Tool Execution
```bash
cd projects/installation-system
echo "Check framework" | claude -p --allowed-tools "Read Glob"
```
**Result**: Works with constrained tools

## Key Findings

1. **Print mode works** but is different from expected headless
2. **Context loads** - CLAUDE.md is read when cd to directory
3. **Complex operations timeout** - Need to constrain actions
4. **Tool limiting helps** - Can control what executes

## Implementation Approach

### Option 1: Constrained Validation
```bash
# In initial Claude session after cloning
validate_headless() {
    cd ~/GitHub/claude-projects/projects/installation-system
    echo "Check if these exist: .claude/, projects/, CLAUDE.md" | \
    claude -p --allowed-tools "Read Glob" --output-format text
}
```

### Option 2: Simple Status Check
```bash
# Quick validation without complex operations
check_installation() {
    result=$(cd ~/GitHub/claude-projects && \
             echo "Is framework installed here?" | \
             claude -p --allowed-tools "Glob" 2>/dev/null)

    if [[ $result == *"installed"* ]]; then
        echo "✅ Installation validated"
    else
        echo "❌ Installation needs completion"
    fi
}
```

### Option 3: Structured Query
```bash
# Use specific prompts that won't trigger complex operations
validate_structure() {
    cd ~/GitHub/claude-projects/projects/installation-system

    prompt="Only using Read and Glob tools, check if these exist:
    1. ~/GitHub/claude-projects/.claude/
    2. ~/GitHub/claude-projects/projects/
    3. ~/GitHub/claude-projects/CLAUDE.md
    Return 'VALID' if all exist, 'INVALID' otherwise."

    result=$(echo "$prompt" | claude -p --allowed-tools "Read Glob" 2>/dev/null)
    echo "$result"
}
```

## Revised Implementation Strategy

### Phase 1: Simple Validation (Immediate)
Use print mode with constrained tools for basic checks:
```python
def validate_with_print_mode():
    """Simple validation using print mode"""

    cmd = [
        'claude', '-p',
        '--allowed-tools', 'Read,Glob',
        '--output-format', 'text'
    ]

    prompt = "Check if framework installed at ~/GitHub/claude-projects"

    result = subprocess.run(
        cmd,
        input=prompt,
        capture_output=True,
        text=True,
        timeout=10,
        cwd='~/GitHub/claude-projects/projects/installation-system'
    )

    return "installed" in result.stdout.lower()
```

### Phase 2: Enhanced Validation (Next)
Create specific validation prompts that won't timeout:
```python
VALIDATION_CHECKS = [
    "Check .claude/ directory exists",
    "Check projects/ directory exists",
    "Check CLAUDE.md exists",
    "List .claude/output-styles/",
    "Count files in .claude/agents/"
]

def structured_validation():
    results = {}
    for check in VALIDATION_CHECKS:
        result = run_print_check(check)
        results[check] = parse_result(result)
    return results
```

### Phase 3: Fallback Strategy
If print mode validation fails or times out:
```python
def installation_with_fallback():
    print("Validating installation...")

    try:
        # Try print mode validation
        if validate_with_print_mode():
            print("✅ Installation validated successfully!")
            return True
    except TimeoutError:
        pass

    # Fallback to manual
    print("Please complete setup manually:")
    print("1. cd ~/GitHub/claude-projects/projects/installation-system")
    print("2. claude")
    print("3. Follow the installation guide")
    return False
```

## Updated User Flow

### Current Implementation
```
User: [pastes installation prompt]
Claude: [clones repos]
Claude: "Checking your installation..."
Claude: [runs constrained print mode validation]
Claude: "✅ Framework installed at ~/GitHub/claude-projects"
Claude: "To configure additional components:
        cd ~/GitHub/claude-projects/projects/installation-system
        claude"
```

### Benefits
- No timeout issues
- Quick validation
- Clear next steps
- Graceful fallback

## Next Steps

1. **Update README.md** with print mode approach
2. **Create validation script** with constrained tools
3. **Test end-to-end** with real installation
4. **Document limitations** of print mode
5. **Consider alternatives** if needed

## Lessons Learned

1. Claude uses `-p, --print` not `--headless`
2. Complex operations timeout in print mode
3. Constrained tools prevent timeouts
4. Simple validations work well
5. Context loads correctly with cd

## Alternative: Use Bash Checks

Instead of relying on Claude print mode, use simple bash:
```bash
validate_installation() {
    if [[ -d ~/GitHub/claude-projects/.claude ]] && \
       [[ -d ~/GitHub/claude-projects/projects ]] && \
       [[ -f ~/GitHub/claude-projects/CLAUDE.md ]]; then
        echo "✅ Framework structure validated"
        return 0
    else
        echo "❌ Framework structure incomplete"
        return 1
    fi
}
```

This might be more reliable than print mode for basic validation.