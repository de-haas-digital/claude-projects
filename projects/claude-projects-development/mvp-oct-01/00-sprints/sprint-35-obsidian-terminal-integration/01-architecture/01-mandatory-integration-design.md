# Mandatory Terminal Integration Design

## Executive Summary

Transform Obsidian Terminal from an optional integration point to a **mandatory, self-configuring component** that is validated and enforced during installation.

## Design Principles

1. **Zero Manual Configuration**: Terminal must auto-configure itself
2. **Fail-Fast Validation**: Block installation if Terminal not functional
3. **Self-Healing**: Automatically fix configuration issues
4. **User Transparency**: Clear feedback on Terminal setup status

## Architecture Components

### 1. Terminal Configuration Agent

**Name**: `installation-terminal-configurator`

**Purpose**: Automatically configure and validate Obsidian Terminal integration

**Responsibilities**:
- Detect Terminal plugin installation status
- Generate optimal configuration based on system
- Validate Terminal functionality
- Report configuration status

**Location**: `/Users/stephan/GitHub/claude-projects/.claude/agents/installation-terminal-configurator.md`

### 2. Enhanced Validation Flow

```mermaid
graph TD
    A[Start Installation] --> B{Terminal Plugin Installed?}
    B -->|No| C[BLOCK: Terminal Required]
    C --> D[Guide User to Install]
    D --> B
    B -->|Yes| E{Configuration Valid?}
    E -->|No| F[Auto-Configure Terminal]
    F --> G[Generate data.json]
    G --> H[Create launcher script]
    H --> I[Set permissions]
    I --> E
    E -->|Yes| J{Terminal Functional?}
    J -->|No| K[Debug and Fix]
    K --> J
    J -->|Yes| L[✓ Terminal Ready]
    L --> M[Continue Installation]
```

### 3. Configuration Generator

**Purpose**: Generate optimal Terminal configuration

**Input Sources**:
1. System information (OS, screen size)
2. Obsidian settings (fonts, themes)
3. User preferences (if any)
4. Framework paths

**Output**: Complete `data.json` configuration

**Template**:
```json
{
  "profiles": {
    "claude": {
      "name": "Claude Terminal",
      "executable": "/bin/bash",
      "args": ["-c", "cd {{FRAMEWORK_PATH}} && exec {{LAUNCHER_PATH}}"],
      "env": {
        "TERM": "xterm-256color",
        "CLAUDE_PROJECTS_ROOT": "{{FRAMEWORK_PATH}}"
      },
      "cwd": "{{FRAMEWORK_PATH}}",
      "fontFamily": "{{SYNCHRONIZED_FONT_FAMILY}}",
      "fontSize": {{CALCULATED_FONT_SIZE}},
      "lineHeight": 1.4,
      "type": "shell"
    }
  },
  "addToCommand": true,
  "addToContextMenu": true,
  "focusOnNewInstance": true,
  "newInstanceBehavior": "newTab",
  "pinNewInstance": true,
  "preferredRenderer": "dom"
}
```

### 4. Validation Hooks

**Pre-Installation Hook**: `pre-installation-terminal-check.sh`
```bash
#!/bin/bash
# Check if Obsidian Terminal plugin exists
if [[ ! -d ".obsidian/plugins/terminal" ]]; then
    echo "ERROR: Obsidian Terminal plugin not installed"
    echo "Please install from Community Plugins first"
    exit 1
fi
```

**Post-Configuration Hook**: `post-terminal-config-validate.sh`
```bash
#!/bin/bash
# Validate Terminal configuration
if [[ ! -f ".obsidian/plugins/terminal/data.json" ]]; then
    echo "ERROR: Terminal configuration missing"
    exit 1
fi

# Test Terminal launcher
if [[ ! -x ".obsidian/plugins/terminal/claude-terminal" ]]; then
    echo "ERROR: Terminal launcher not executable"
    exit 1
fi
```

### 5. Installation Command Updates

**Modified `/validate-installation`**:
```markdown
## Terminal Integration (MANDATORY) ❗
❌ BLOCKING: Obsidian Terminal not configured
→ Running installation-terminal-configurator...
→ Detecting system configuration...
→ Generating Terminal settings...
→ Validating Terminal functionality...
✓ Terminal successfully configured

**Terminal Configuration**:
- Screen Size: 14"
- Font Size: 14px (adapted from Obsidian 16px)
- Font Family: SF Mono (synced with Obsidian)
- Launcher: Configured and executable
```

### 6. Error Recovery Strategies

**Common Issues and Fixes**:

| Issue | Detection | Auto-Fix |
|-------|-----------|----------|
| Plugin not installed | Directory check | Guide user to Community Plugins |
| Missing data.json | File existence | Generate from template |
| Wrong permissions | Execution test | chmod +x launcher |
| Path issues | Path validation | Regenerate with correct paths |
| Font too large | Screen size check | Recalculate based on display |

### 7. Integration Points

**With Installation System**:
- Add Terminal as first validation step
- Block further installation until Terminal ready
- Include Terminal in all health checks

**With Framework Commands**:
- `/install-framework` - Enforce Terminal setup
- `/validate-installation` - Always check Terminal
- `/install-headless` - Generate Terminal config

**With Other Agents**:
- `installation-system-validator` - Call Terminal validator
- `installation-issue-reporter` - Report Terminal issues
- `installation-gap-detector` - Identify Terminal gaps

## Implementation Strategy

### Phase 1: Core Components
1. Create `installation-terminal-configurator` agent
2. Implement configuration generator
3. Add validation logic

### Phase 2: Integration
1. Update validation commands
2. Add Terminal hooks
3. Integrate with installation flow

### Phase 3: Testing
1. Test on fresh installations
2. Test on broken configurations
3. Test recovery mechanisms

### Phase 4: Documentation
1. Update installation guides
2. Add Terminal troubleshooting
3. Document configuration options

## Success Metrics

- **Zero Manual Steps**: Users never edit Terminal config manually
- **100% Success Rate**: All installations have working Terminal
- **Fast Configuration**: < 5 seconds to configure Terminal
- **Self-Healing**: Automatically fixes 95% of issues

## Risk Mitigation

| Risk | Mitigation |
|------|------------|
| User refuses Terminal | Explain it's core to framework UX |
| Plugin install fails | Provide direct plugin link |
| Config generation fails | Fallback to known-good template |
| Terminal won't start | Diagnostic mode with detailed errors |

## Future Enhancements

1. **Profile Management**: Multiple Terminal profiles for different contexts
2. **Theme Synchronization**: Match Terminal theme to Obsidian theme
3. **Performance Monitoring**: Track Terminal response times
4. **Remote Configuration**: Pull optimal configs from cloud