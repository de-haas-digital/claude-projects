# Framework Agent Distribution Model

## Overview
Framework-level agents (prefixed with `framework-`) are universal tools that should be available in all domains. The distribution happens automatically through the terminal switching protocol.

## How It Works

### 1. Master Repository
Framework agents are developed and maintained in:
```
/Users/stephan/GitHub/claude-projects/.claude/agents/framework-*.md
```

### 2. Automatic Distribution
When users launch Claude Code via the terminal script and select a domain, the script:
1. Prepares the domain environment
2. Resolves dependencies
3. **Ensures framework agents are synchronized**

### 3. The Distribution Function
```bash
ensure_framework_agents() {
    # Copies framework-* agents from master to domain
    # Only copies if missing or outdated
    # Runs automatically on domain selection
}
```

## Current Framework Agents

| Agent | Purpose | Status |
|-------|---------|--------|
| `framework-slide-consultant` | Create PowerPoint presentations using McKinsey pyramid principles | ✅ Active |

## Benefits

### No Manual Distribution
- Users don't need to run distribution scripts
- Agents are automatically available when needed
- Always get the latest version

### Domain Independence
- Framework agents work in any domain
- No need to duplicate across repositories
- Single source of truth

### Seamless Updates
- Changes to framework agents propagate automatically
- Next time user switches to a domain, they get updates
- No version conflicts

## Usage

### For Users
Simply select your domain when launching Claude Code:
```bash
# Launch from Obsidian terminal or command line
claude-terminal
# Select domain (e.g., deep-research)
# Framework agents are automatically available
```

### For Developers
Create new framework agents in master repository:
```
/Users/stephan/GitHub/claude-projects/.claude/agents/framework-{name}.md
```

The terminal script will handle distribution automatically.

## Architecture

```
User launches Claude Code
        ↓
Terminal shows domain menu
        ↓
User selects domain
        ↓
ensure_claude_directory()
        ├── Create .claude if needed
        ├── resolve_dependencies()
        └── ensure_framework_agents()  ← NEW
                ↓
        Framework agents copied/updated
                ↓
        Claude Code starts in domain
                ↓
        All agents available
```

## Testing

To verify framework agent distribution:
```bash
# Remove agent from a domain
rm projects/deep-research/.claude/agents/framework-*.md

# Launch terminal and select that domain
./claude-terminal
# Select deep-research

# Agent will be automatically restored
ls projects/deep-research/.claude/agents/framework-*.md
```

## Future Enhancements

1. **Version tracking**: Track which version of agents each domain has
2. **Selective distribution**: Allow domains to opt-out of certain framework agents
3. **Dependency resolution**: Framework agents that depend on other components
4. **Rollback capability**: Keep previous versions in case of issues

## Summary

The terminal switching protocol now automatically ensures framework-level agents are available in all domains. This provides:
- 🚀 Automatic distribution
- 🔄 Always up-to-date
- 🎯 Single source of truth
- 💼 Universal availability

Framework agents like `framework-slide-consultant` are now truly universal - available everywhere, maintained in one place, distributed automatically.