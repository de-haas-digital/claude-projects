# Component Distribution System Guide

## Overview

The Claude Projects Framework uses a **hub-and-spoke distribution model** to manage components across multiple domains while maintaining clear public/private separation.

## Architecture

```
SOURCE → HUB → DOMAINS

Development Source (MASTER)
    ↓ distribute
Root Hub (PUBLIC COMPONENTS)
    ↓ symlinks
Domain Directories (CONSUMERS)
```

### 1. Development Source (Master)
**Location**: `/projects/claude-projects-development/.claude/`

This is where ALL components are developed and maintained:
- Framework hooks (public)
- Research components (public)
- Builder components (PRIVATE)
- All output-styles
- All commands

### 2. Root Hub (Distribution Point)
**Location**: `/.claude/`

Receives only PUBLIC components via distribution:
- Framework hooks
- Research agents and hooks
- Public output-styles
- Universal commands
- NO private/builder components

### 3. Domain Directories (Consumers)
**Locations**: `/projects/{domain}/.claude/`

Each domain has symlinks to hub components:
- `deep-research/` → research + framework components
- `app-prototyping/` → prototyping + framework components
- `claude-projects-development/` → uses source directly (no symlinks)

## Key Scripts

### 1. Distribution Script
**Path**: `/projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh`
**Purpose**: Copies PUBLIC components from development source to root hub
**When to run**: After making changes to components in development

```bash
# Run from anywhere
/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh
```

### 2. Symlink Creation Script
**Path**: `/.claude/scripts/create-domain-symlinks.sh`
**Purpose**: Creates symlinks from domain directories to hub
**When to run**: After distribution or when setting up new domain

```bash
# Run from anywhere
/Users/stephan/GitHub/claude-projects/.claude/scripts/create-domain-symlinks.sh
```

## Workflow

### Making Component Changes

1. **Edit in development source**
   ```
   cd /projects/claude-projects-development/.claude/
   # Edit components here
   ```

2. **Distribute to hub**
   ```bash
   ./scripts/distribute-to-hub.sh
   ```

3. **Verify distribution**
   - Check hub has public components only
   - Verify no private components leaked

4. **Domains automatically see changes**
   - Symlinks point to hub
   - No additional action needed

### Adding New Domain

1. **Create domain project structure**
   ```bash
   mkdir -p projects/new-domain/.claude
   ```

2. **Add to symlink script**
   - Edit `create-domain-symlinks.sh`
   - Add case for new domain

3. **Run symlink creation**
   ```bash
   ./create-domain-symlinks.sh
   ```

## Component Rules

### Public Components (Distributed)
- `*-framework-*.sh` hooks
- `*-research-*` components
- `deep-research.md` output-style
- `documentation-writer.md` universal style
- Universal commands (help, status)

### Private Components (Never Distributed)
- `claude-projects-*` agents
- `*-builder-*` hooks
- `claude-projects-builder.md` output-style
- `builder-*` commands

## Verification

### Check Distribution
```bash
# What's in hub?
ls /Users/stephan/GitHub/claude-projects/.claude/{agents,hooks,output-styles}/

# Should NOT see:
# - claude-projects-*.md agents
# - *-builder-*.sh hooks
# - claude-projects-builder.md style
```

### Check Domain Access
```bash
# From domain directory
cd projects/deep-research
ls .claude/agents/  # Should see research agents via symlinks
ls .claude/hooks/   # Should see framework + research hooks
```

### Test Script
```bash
/projects/claude-projects-development/mvp/00-sprints/sprint-11-component-distribution/99-artifacts/test-domain-components.sh
```

## Troubleshooting

### Broken Symlinks
```bash
# Find broken symlinks
find projects/*/.claude -type l ! -exec test -e {} \; -print

# Recreate symlinks
./create-domain-symlinks.sh
```

### Missing Components
1. Check component exists in development source
2. Run distribution script
3. Verify component appears in hub
4. Check symlinks point to hub

### Private Components in Hub
1. Remove from hub manually
2. Update distribution script to exclude
3. Re-run distribution

## Benefits

1. **Single Source of Truth**: All development in one place
2. **Clean Separation**: Public/private boundary enforced
3. **Automatic Updates**: Changes propagate via symlinks
4. **Domain Isolation**: Each domain sees only its components
5. **Version Control**: Git tracks symlinks and scripts

## Summary

The distribution system ensures:
- Development happens in `claude-projects-development/.claude/`
- Public components distribute to root `/.claude/` hub
- Domains access components via symlinks to hub
- Private components never leave development
- Claude Code works correctly from any domain directory