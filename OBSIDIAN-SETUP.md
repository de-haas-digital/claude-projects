# Obsidian Terminal Plugin Setup - Quick Reference

## Why This Is Critical

The Obsidian Terminal plugin is **REQUIRED** for the full claude-projects framework experience. Without it, you're missing essential integration capabilities.

## Quick Verification

Run this command to check your Obsidian Terminal setup:
```
/validate-installation --obsidian
```

This will:
- ✅ Check if Terminal plugin is installed
- ✅ Verify configuration is correct
- ✅ Test Claude Code integration
- ✅ Provide specific fixes for any issues

## Installation Status Indicators

### ✅ Fully Configured
```
Obsidian Terminal: Plugin active, configuration valid
Claude Code Access: Framework components accessible
Integration Status: OPERATIONAL
```

### ⚠️ Needs Configuration
```
Obsidian Terminal: Plugin installed but not configured
Resolution: Run /install-framework --scenario obsidian
```

### ❌ Not Installed
```
Obsidian Terminal: Plugin not found
Resolution: Install Terminal plugin in Obsidian Community Plugins
```

## Quick Installation Steps

### 1. Install Terminal Plugin
1. Open Obsidian
2. Settings → Community Plugins → Browse
3. Search for "Terminal"
4. Install and Enable

### 2. Configure with Framework
```
/install-framework --scenario obsidian
```

This automatically:
- Creates launcher scripts
- Configures Terminal settings
- Sets up Claude Code integration
- Validates everything works

### 3. Verify Integration
```
/validate-installation --obsidian
```

## Manual Setup (If Automated Fails)

### Create Launcher Script
```bash
# Location: .obsidian/plugins/terminal/
cat > claude-terminal-launcher.sh << 'EOF'
#!/bin/bash
export CLAUDE_ROOT="$HOME/GitHub/claude-projects"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
exec claude-terminal "$@"
EOF
chmod +x claude-terminal-launcher.sh
```

### Update Terminal Configuration
Edit `.obsidian/plugins/terminal/data.json`:
```json
{
  "profiles": [{
    "name": "Claude Code",
    "executable": "./claude-terminal-launcher.sh",
    "type": "shell",
    "cwd": "~/GitHub/claude-projects"
  }]
}
```

## Troubleshooting

### Common Issues & Quick Fixes

**"Terminal not found"**
- Ensure Terminal plugin is installed and enabled
- Restart Obsidian after installation

**"Claude Code not accessible"**
- Check PATH includes Claude Code location
- Run: `which claude` to verify installation

**"Configuration keeps reverting"**
- The new installation system has self-healing capabilities
- Run: `/validate-installation --repair`

## Comprehensive Guide

For detailed technical documentation including:
- Python environment setup
- Cross-platform configuration
- Advanced troubleshooting
- Performance optimization

See: [Complete Obsidian Terminal Setup Guide](projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/99-artifacts/obsidian-terminal-setup.md)

## Support

If automated setup fails:
1. Run: `/validate-installation --obsidian --report`
2. The system will provide specific remediation steps
3. Each installation improves the system for future users

---

**Remember**: The Installation-as-Testing system makes setup issues impossible. If you encounter problems, the system automatically detects and resolves them, improving the experience for everyone.