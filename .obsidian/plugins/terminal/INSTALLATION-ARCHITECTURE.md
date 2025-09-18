# Installation Architecture Pattern

## Core Principle

> "Generate everything on-demand based on the user's environment. Never require manual setup steps."

This document describes the self-configuring installation pattern implemented by the Terminal plugin, which serves as a reference for other Claude Projects components.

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

## The Solution: Self-Configuration

### 1. Detection Phase
Scripts detect their runtime environment dynamically:
```bash
# Detect script location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Calculate relative paths
VAULT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
```

### 2. Auto-Generation Phase
Missing configuration is generated automatically:
```bash
# Check if configuration exists
if [ ! -f "$SCRIPT_DIR/data.json" ] && [ -f "$SCRIPT_DIR/data.json.template" ]; then
    # Generate from template
    sed -e "s|{{PLUGIN_DIR}}|$SCRIPT_DIR|g" \
        -e "s|{{VAULT_ROOT}}|$VAULT_ROOT|g" \
        "$SCRIPT_DIR/data.json.template" > "$SCRIPT_DIR/data.json"
fi
```

### 3. Self-Healing Phase
System repairs itself when configuration is missing or corrupt:
- Scripts check configuration on every run
- Missing files are regenerated
- Permissions are auto-fixed
- Paths are recalculated dynamically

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

## Summary

The Installation Architecture pattern ensures that Claude Projects components:
1. **Work immediately** after cloning
2. **Adapt automatically** to any environment
3. **Repair themselves** when broken
4. **Require zero configuration** from users

This creates a friction-free experience that "just works" for everyone.