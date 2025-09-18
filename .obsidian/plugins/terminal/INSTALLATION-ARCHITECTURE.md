# Installation Architecture Pattern

## Core Principle

> "Claude Code IS the installer. When users report issues, Claude Code reads the environment and creates the correct configuration on-the-fly."

## The Key Insight

**Traditional approach**: Ship installation scripts → Users run them → Things break → Users report issues → Support burden

**Claude Code approach**: Users report issues → Claude Code reads environment → Claude Code generates correct config → Problem solved

This document describes how components should be designed to work with Claude Code as the intelligent installer.

## The Problem

Traditional installation approaches require users to:
- Run setup scripts manually
- Edit configuration files with their paths
- Follow multi-step installation guides
- Debug path issues specific to their system

This creates friction and support burden, especially when:
- Usernames differ (stephan vs stephandehaas vs alice)
- Installation paths vary (~/GitHub/claude-projects vs ~/claude-projects)
- Operating systems differ (macOS vs Linux)
- Software is installed in different locations

## The Solution: Claude Code as Installer

### The Two-Layer Strategy

**Layer 1: Self-Configuration (Preventive)**
Components auto-configure themselves to prevent issues:
```bash
# Detect environment and auto-configure
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ ! -f "config.json" ]; then
    generate_config_from_template
fi
```

**Layer 2: Claude Code Installation (Reactive)**
When issues arise, Claude Code acts as the intelligent installer:

```markdown
User: "The Terminal plugin isn't working"

Claude Code:
1. Reads the actual file structure
2. Detects the user's environment (username, paths, OS)
3. Generates the correct configuration files
4. Creates any missing components
5. Fixes permissions
6. Tests the installation
```

### Why This Works

1. **Claude Code has full system access** - Can read files, check paths, run commands
2. **Claude Code understands context** - Knows what the user is trying to achieve
3. **Claude Code can iterate** - Tests solutions and adjusts if they don't work
4. **Claude Code generates fresh** - Creates configs specific to THIS user's environment

### Real Example: Terminal Plugin Issue #7

**Before**: Users with different usernames had to manually edit hardcoded paths

**After**:
- Components self-configure when possible
- If issues arise, Claude Code reads the environment and generates correct configs
- No manual editing required

## Implementation Pattern

### File Structure
```
component/
├── config.json           # User-specific (git-ignored)
├── config.json.template  # Template with placeholders (committed)
├── launcher.sh           # Auto-configuring launcher
└── README.md            # Documentation (no setup steps!)
```

### Template Placeholders
Use clear, consistent placeholders:
- `{{COMPONENT_DIR}}` - Component installation directory
- `{{PROJECT_ROOT}}` - Project root directory
- `{{USER_HOME}}` - User's home directory
- `{{BINARY_PATH}}` - Detected binary location

### Launcher Pattern
```bash
#!/bin/bash

# Auto-configure if needed
if [ ! -f "config.json" ] && [ -f "config.json.template" ]; then
    # Generate configuration
    generate_config_from_template
fi

# Make scripts executable
chmod +x *.sh 2>/dev/null

# Continue with normal execution
exec main_script "$@"
```

## Benefits

### For Users
- **Zero setup required** - Just clone and run
- **Works everywhere** - Any username, any path
- **Self-repairing** - Fixes itself if broken
- **No documentation needed** - It just works

### For Developers
- **No support tickets** about path issues
- **Simplified testing** - Works in any environment
- **Clean git history** - No user-specific paths committed
- **Future-proof** - Adapts to new environments automatically

## Anti-Patterns to Avoid

### ❌ Don't: Hardcode Paths
```bash
CLAUDE_ROOT="/Users/stephan/GitHub/claude-projects"
```

### ✅ Do: Detect Dynamically
```bash
CLAUDE_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
```

### ❌ Don't: Require Manual Setup
```markdown
Installation:
1. Run ./setup.sh
2. Edit config.json with your paths
3. Set permissions...
```

### ✅ Do: Auto-Configure
```markdown
Installation:
1. Clone the repository
2. Open in Obsidian
3. Done! (auto-configures on first run)
```

### ❌ Don't: Commit User Config
```gitignore
# Nothing about config files
```

### ✅ Do: Use Templates
```gitignore
# User-specific configuration (auto-generated)
config.json
# Keep template
!config.json.template
```

## Testing Self-Configuration

To verify self-configuration works:

1. **Remove existing configuration**
   ```bash
   rm data.json
   ```

2. **Run the component**
   ```bash
   ./launcher.sh
   ```

3. **Verify auto-generation**
   ```bash
   ls -la data.json
   cat data.json | grep "correct/paths"
   ```

## Extending the Pattern

This pattern can be applied to:
- **Hooks** - Auto-detect project context
- **Commands** - Generate based on available tools
- **Agents** - Configure based on environment capabilities
- **Output-styles** - Adapt to user's workflow

## Migration Guide

To upgrade existing components:

1. **Create template file** with placeholders
2. **Add auto-configuration** to launcher/main script
3. **Update .gitignore** to exclude generated files
4. **Update documentation** to remove setup steps
5. **Test** with different paths/usernames

## Compliance Checklist

A component follows Installation Architecture if:
- [ ] No manual setup required
- [ ] Works with any username
- [ ] Works from any directory
- [ ] Auto-generates configuration
- [ ] Self-repairs if broken
- [ ] No hardcoded paths in code
- [ ] User config is git-ignored
- [ ] Templates are committed
- [ ] Documentation says "just clone and run"

## Reference Implementation

The Terminal plugin serves as the reference implementation:
- See: `.obsidian/plugins/terminal/`
- Auto-configures on first run
- Handles all path variations
- Self-healing capabilities
- Zero user intervention required

## Future Enhancements

Potential improvements to the pattern:
- Configuration validation with helpful error messages
- Automatic updates when template changes
- Multi-version configuration support
- Environment-specific optimizations
- Configuration backup/restore

## The Paradigm Shift

### Old Mental Model
"We ship installers → Users run them → Hope they work"

### New Mental Model
"We ship templates → Components self-configure → Claude Code fixes any issues"

### The Claude Code Advantage

When a user says "X isn't working", Claude Code can:
1. **Read** their actual file structure (`Read`, `Glob`)
2. **Understand** their environment (`Bash`, `pwd`, `which`)
3. **Generate** correct configurations (`Write`, `Edit`)
4. **Test** the solution (`Bash`, verification commands)
5. **Iterate** until it works

This means:
- **Less documentation needed** - Claude Code IS the documentation
- **Fewer support tickets** - Claude Code IS the support
- **No installation scripts** - Claude Code IS the installer
- **Works everywhere** - Claude Code adapts to each environment

## Summary

The Installation Architecture pattern leverages Claude Code as an intelligent installer:
1. **Components self-configure** when possible (Layer 1: Prevention)
2. **Claude Code fixes issues** when they arise (Layer 2: Intervention)
3. **Templates enable generation** of user-specific configs
4. **No manual steps required** - everything is automated

The key insight: Since Claude Code will be involved when issues arise anyway, design components to be easily configurable BY Claude Code. This turns installation problems into simple "Claude Code, please fix this" requests.