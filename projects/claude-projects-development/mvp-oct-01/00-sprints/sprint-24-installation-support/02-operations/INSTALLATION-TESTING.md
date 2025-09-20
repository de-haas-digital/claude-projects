# Installation Testing Guide

## Test Scenarios

### Scenario 1: Fresh Framework Installation

**Setup**: Clean system with only Claude Code installed

**Test Steps**:
1. Clone framework repository
2. Ask Claude: "Install claude-projects framework from this repository"
3. Verify Claude:
   - Detects environment correctly
   - Creates directory structure
   - Copies components
   - Configures git
   - Copies .mcp.json

**Expected Result**:
```
✅ Framework installed successfully at ~/GitHub/claude-projects
⚠️ IMPORTANT: Please restart Claude Code for MCP servers to load
📖 See MCP-SETUP.md for API configuration
```

**Verification**:
```bash
# Claude should be able to run these checks:
ls -la ~/GitHub/claude-projects/
# Shows: .claude/, projects/, ops/, CLAUDE.md, .mcp.json

git remote -v
# Shows: framework remote

ls .claude/
# Shows: agents/, hooks/, output-styles/, commands/
```

### Scenario 2: MCP Server Verification

**Setup**: Framework installed, Claude Code restarted

**Test Steps**:
1. Navigate to installation directory
2. Start Claude Code
3. Test MCP availability

**Test Commands**:
```
# Test web search
"Search the web for Claude Projects framework"

# Test sequential thinking
"Use sequential thinking to plan a project"

# Test filesystem
"List files in the current directory"
```

**Expected**: Each MCP tool works without errors

### Scenario 3: Builder Tools Extension

**Setup**: Framework installed, access to builder repo

**Test Steps**:
1. Clone builder repository
2. Ask Claude: "Install builder tools"
3. Verify Claude:
   - Checks framework exists
   - Extends (not replaces) components
   - Adds builder remote

**Verification**:
```bash
git remote -v
# Shows: framework AND builder remotes

ls .claude/agents/
# Shows BOTH framework and builder agents

ls .claude/output-styles/
# Shows: framework.md AND claude-projects-builder.md
```

### Scenario 4: Projects Installation

**Setup**: Framework + Builder installed

**Test Steps**:
1. Clone projects repository
2. Ask Claude: "Install example projects"
3. Verify Claude:
   - Copies to projects/ directory
   - Preserves existing projects
   - Adds projects remote

**Verification**:
```bash
ls projects/
# Shows: deep-research/, app-prototyping/, lean-canvas/

git remote -v
# Shows: framework, builder, AND projects remotes
```

## Error Recovery Tests

### Test 1: Missing Node.js

**Setup**: No Node.js installed

**Expected Behavior**:
- Framework installs successfully
- MCP servers won't work
- Claude provides clear message about Node.js requirement
- Framework still functional without MCPs

### Test 2: Existing Installation

**Setup**: Framework already installed

**Expected Behavior**:
- Claude detects existing installation
- Offers to update or skip
- Doesn't overwrite user's work
- Preserves git configuration

### Test 3: No Git

**Setup**: Git not installed

**Expected Behavior**:
- Claude detects missing git
- Provides installation instructions
- Continues with file copying
- Skips git configuration

### Test 4: API Key Configuration

**Setup**: Try to use Excel consultant

**Expected Behavior**:
- Claude detects missing API key
- Provides clear instructions
- Points to MCP-SETUP.md
- Suggests restart after configuration

## Platform-Specific Tests

### macOS

```bash
# Test Obsidian detection
[ -d "/Applications/Obsidian.app" ] && echo "Found"

# Test homebrew availability
command -v brew && echo "Brew available"
```

### Linux

```bash
# Test package manager
command -v apt || command -v yum

# Test home directory
echo $HOME
```

### Windows (WSL)

```bash
# Test path handling
echo $USERPROFILE

# Test executable permissions
ls -la .claude/hooks/
```

## Automated Test Script

Claude can create and run this verification:

```bash
#!/bin/bash
# Claude generates this test script

echo "🔍 Testing Claude Projects Installation"

ERRORS=0

# Test 1: Directory structure
[ -d "$HOME/GitHub/claude-projects" ] || ((ERRORS++))
[ -f "$HOME/GitHub/claude-projects/CLAUDE.md" ] || ((ERRORS++))
[ -f "$HOME/GitHub/claude-projects/.mcp.json" ] || ((ERRORS++))
[ -d "$HOME/GitHub/claude-projects/.claude" ] || ((ERRORS++))

# Test 2: Git configuration
cd "$HOME/GitHub/claude-projects"
git remote -v | grep framework || ((ERRORS++))

# Test 3: Component check
[ -d ".claude/output-styles" ] || ((ERRORS++))
[ -d ".claude/agents" ] || ((ERRORS++))

# Test 4: MCP configuration
[ -f ".mcp.json" ] || ((ERRORS++))
grep "claude-api" .mcp.json || ((ERRORS++))

if [ $ERRORS -eq 0 ]; then
    echo "✅ All tests passed!"
else
    echo "❌ $ERRORS tests failed"
fi
```

## Success Criteria

### Framework Installation
- [ ] Directory structure created correctly
- [ ] Components copied to right locations
- [ ] Git repository initialized
- [ ] Framework remote added
- [ ] .mcp.json present
- [ ] MCP-SETUP.md present

### Builder Extension
- [ ] Components merged (not replaced)
- [ ] Builder remote added
- [ ] Development workspace created
- [ ] Specialist agents available

### Projects Installation
- [ ] Examples copied to projects/
- [ ] Existing projects preserved
- [ ] Projects remote added
- [ ] Examples are accessible

### MCP Functionality
- [ ] Restart message shown
- [ ] MCP servers load after restart
- [ ] Web search works
- [ ] Sequential thinking works
- [ ] Claude API works (if configured)

## User Acceptance Criteria

1. **Simple**: One command installation
2. **Clear**: Understandable messages
3. **Robust**: Handles errors gracefully
4. **Smart**: Adapts to environment
5. **Complete**: Everything works after installation