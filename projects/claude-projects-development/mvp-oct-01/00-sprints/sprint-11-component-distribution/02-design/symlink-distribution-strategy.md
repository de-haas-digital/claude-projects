# Symlink-Based Distribution Strategy

## Key Insight

Instead of copying files (which creates maintenance burden and sync issues), we can use **symbolic links** to maintain a single source of truth while giving each domain access to the components it needs.

## Architecture

### Master Components (Source of Truth)
```
/Users/stephan/GitHub/claude-projects/.claude/
├── agents/                    # ALL agents live here
│   ├── claude-projects-*.md  # Development domain agents
│   ├── deep-research-*.md    # Research domain agents
│   └── app-prototyping-*.md  # Prototyping domain agents
├── hooks/                     # ALL hooks live here
│   ├── *-framework-*.sh      # Universal framework hooks
│   ├── *-research-*.sh       # Research domain hooks
│   ├── *-builder-*.sh        # Builder domain hooks
│   └── *-prototyping-*.sh    # Prototyping domain hooks
├── output-styles/             # ALL output-styles live here
│   ├── documentation-writer.md  # Universal style
│   ├── claude-projects-builder.md  # Development style
│   ├── deep-research.md         # Research style
│   └── app-prototyping-rapid.md # Prototyping style
└── commands/                  # ALL commands live here
```

### Domain Symlink Structure
```
projects/{DOMAIN}/.claude/
├── agents/                    # Directory with symlinks
│   ├── {domain}-*.md → ../../../.claude/agents/{domain}-*.md
│   └── universal-*.md → ../../../.claude/agents/universal-*.md
├── hooks/                     # Directory with symlinks
│   ├── *-framework-*.sh → ../../../.claude/hooks/*-framework-*.sh
│   └── *-{domain}-*.sh → ../../../.claude/hooks/*-{domain}-*.sh
├── output-styles/             # Directory with symlinks
│   ├── {domain}.md → ../../../.claude/output-styles/{domain}.md
│   └── documentation-writer.md → ../../../.claude/output-styles/documentation-writer.md
├── commands/                  # Directory with symlinks
└── settings.json             # ACTUAL FILE (domain-specific, not symlinked)
```

## Benefits of Symlink Approach

1. **Single Source of Truth**: Edit once in master, available everywhere
2. **No Sync Required**: Changes immediately visible in all domains
3. **Version Control Friendly**: Git tracks symlinks, not copies
4. **Space Efficient**: No duplicate files on disk
5. **Clear Relationships**: Easy to see what points where
6. **Selective Access**: Each domain only sees relevant components

## Implementation Strategy

### Phase 1: Clean Current State
```bash
# Remove any copied files from domain .claude directories
rm -rf projects/claude-projects-development/.claude/agents/*
rm -rf projects/claude-projects-development/.claude/hooks/*
rm -rf projects/claude-projects-development/.claude/output-styles/*

rm -rf projects/deep-research/.claude/agents/*
rm -rf projects/deep-research/.claude/hooks/*
rm -rf projects/deep-research/.claude/output-styles/*
```

### Phase 2: Create Symlink Script
```bash
#!/bin/bash
# File: .claude/scripts/create-symlinks.sh

create_domain_symlinks() {
    local domain=$1
    local domain_dir="projects/$domain/.claude"

    # Ensure directories exist
    mkdir -p "$domain_dir"/{agents,hooks,output-styles,commands}

    # Create relative symlinks (more portable)
    cd "$domain_dir"

    # Link framework hooks (universal)
    for hook in ../../../.claude/hooks/*-framework-*.sh; do
        [ -f "$hook" ] && ln -sf "$hook" hooks/
    done

    # Link domain-specific hooks
    local hook_pattern=$(get_hook_pattern "$domain")
    for hook in ../../../.claude/hooks/*-${hook_pattern}-*.sh; do
        [ -f "$hook" ] && ln -sf "$hook" hooks/
    done

    # Link domain agents
    for agent in ../../../.claude/agents/${domain}-*.md; do
        [ -f "$agent" ] && ln -sf "$agent" agents/
    done

    # Link domain output-style
    if [ -f "../../../.claude/output-styles/${domain}.md" ]; then
        ln -sf "../../../.claude/output-styles/${domain}.md" output-styles/
    fi

    # Link universal output-styles
    ln -sf ../../../.claude/output-styles/documentation-writer.md output-styles/

    # Link universal commands
    for cmd in ../../../.claude/commands/{help,status}.md; do
        [ -f "$cmd" ] && ln -sf "$cmd" commands/
    done

    cd - > /dev/null
}

get_hook_pattern() {
    case $1 in
        "claude-projects-development") echo "builder" ;;
        "deep-research") echo "research" ;;
        "app-prototyping") echo "prototyping" ;;
        *) echo "$1" ;;
    esac
}
```

### Phase 3: Handle Special Cases

#### Settings.json - NOT Symlinked
Each domain needs its own `settings.json` because:
- Hook configurations are domain-specific
- User preferences may vary by domain
- Claude Code writes to this file

#### Platform Compatibility
- Use relative symlinks (`../../../`) not absolute paths
- Works across macOS, Linux, WSL
- Git preserves symlinks in repository

## Migration Path

1. **Backup Current State**
   ```bash
   cp -r projects/claude-projects-development/.claude projects/claude-projects-development/.claude.backup
   cp -r projects/deep-research/.claude projects/deep-research/.claude.backup
   ```

2. **Clean Domain Directories**
   ```bash
   # Remove all except settings.json and CLAUDE.md
   find projects/*/claude/agents -type f -delete
   find projects/*/claude/hooks -type f -delete
   find projects/*/claude/output-styles -type f -delete
   ```

3. **Create Symlinks**
   ```bash
   ./claude/scripts/create-symlinks.sh claude-projects-development
   ./claude/scripts/create-symlinks.sh deep-research
   ./claude/scripts/create-symlinks.sh app-prototyping
   ```

4. **Verify Symlinks**
   ```bash
   # Check symlinks are valid
   find projects/*/.claude -type l -exec test ! -e {} \; -print
   ```

5. **Test Claude Code**
   - Start from each domain directory
   - Verify components are accessible
   - Test that changes in master reflect immediately

## Handling Edge Cases

### Adding New Components
When adding a new component to master:
1. Create it in master `.claude/`
2. Run symlink script for relevant domain(s)
3. Component immediately available

### Removing Components
When removing a component:
1. Delete from master `.claude/`
2. Broken symlinks will be obvious (and harmless)
3. Clean up with: `find projects/*/.claude -xtype l -delete`

### Windows Compatibility
- Git on Windows supports symlinks with proper config
- Requires admin privileges or developer mode
- Fallback: Use junction points for directories

## Validation Tests

1. **Symlink Integrity**
   ```bash
   # Find broken symlinks
   find projects/*/.claude -type l ! -exec test -e {} \; -print
   ```

2. **Component Accessibility**
   ```bash
   cd projects/deep-research
   # Should see only research + framework components
   ls -la .claude/agents/
   ```

3. **Real-time Updates**
   ```bash
   # Edit master file
   echo "# Test" >> .claude/agents/deep-research-planner.md
   # Check it's immediately visible in domain
   tail projects/deep-research/.claude/agents/deep-research-planner.md
   ```

## Advantages Over Copying

| Aspect | Copying | Symlinks |
|--------|---------|----------|
| Source of Truth | Multiple copies | Single source |
| Sync Required | Yes, after each change | No, instant |
| Disk Space | Duplicated | Minimal |
| Version Control | Tracks all copies | Tracks links only |
| Maintenance | High (sync scripts) | Low (one-time setup) |
| Error Prone | Yes (forgot to sync) | No (always current) |

## Decision: Use Symlinks

The symlink approach is superior because:
1. **Zero Maintenance**: No sync scripts to run or forget
2. **Instant Updates**: Changes immediately available everywhere
3. **Clear Structure**: Easy to understand what's linked where
4. **Git Friendly**: Symlinks are tracked, work across clones
5. **Fail Safe**: Broken symlinks are obvious, not silent failures

This is the recommended approach for the component distribution system.