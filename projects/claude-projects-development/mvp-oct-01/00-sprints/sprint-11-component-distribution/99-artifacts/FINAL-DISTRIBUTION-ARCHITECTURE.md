# Final Component Distribution Architecture

## Clean Domain-Based Distribution

All `.claude` content lives ONLY in domain directories. The root `.claude/` is minimal (scripts and structure only).

## Architecture

```
SOURCE → DOMAINS (direct symlinks)

Development Source (MASTER)
    ↓ symlinks
Domain Directories (CONSUMERS)

NO root hub needed!
```

### 1. Development Source (Master of Everything)
**Location**: `/projects/claude-projects-development/.claude/`

Contains ALL components:
- All agents (builder, research, prototyping)
- All hooks (framework, builder, research)
- All output-styles
- All commands

This is the single source of truth.

### 2. Root .claude (Minimal)
**Location**: `/.claude/`

Contains ONLY:
- Scripts (distribution, symlink creation)
- Empty directory structure
- Settings files
- NO components

### 3. Domain Directories (Component Consumers)
**Locations**: `/projects/{domain}/.claude/`

Each domain has DIRECT symlinks to development source:
- `deep-research/.claude/` → symlinks to research + framework components
- `app-prototyping/.claude/` → symlinks to prototyping + framework components
- `claude-projects-development/.claude/` → IS the source (no symlinks)

## Key Insight

By having domains symlink DIRECTLY to the development source, we:
- Eliminate the need for a distribution hub
- Remove redundancy
- Simplify the mental model
- Maintain clean separation

## Scripts

### Direct Symlink Script
**Path**: `/.claude/scripts/create-domain-symlinks-direct.sh`
**Purpose**: Creates symlinks from domains directly to development source
**When to run**: When setting up a domain or after adding new components

```bash
/Users/stephan/GitHub/claude-projects/.claude/scripts/create-domain-symlinks-direct.sh
```

## Workflow

### Making Changes

1. **Edit in development source**
   ```
   cd /projects/claude-projects-development/.claude/
   # Edit any component
   ```

2. **Changes immediately visible**
   - Domains have symlinks to source
   - No distribution needed
   - Instant updates

### Adding New Domain

1. **Create domain structure**
   ```bash
   mkdir -p projects/new-domain/.claude
   ```

2. **Update symlink script**
   - Add case for new domain
   - Define which components it needs

3. **Run symlink creation**
   ```bash
   ./create-domain-symlinks-direct.sh
   ```

## Component Access Rules

### Deep-Research Domain
Gets symlinks to:
- `deep-research-*.md` agents
- `*-framework-*.sh` hooks
- `*-research-*.sh` hooks
- `deep-research.md` output-style
- `documentation-writer.md` universal style

Does NOT get:
- `claude-projects-*.md` agents (builder)
- `*-builder-*.sh` hooks
- `claude-projects-builder.md` style

### Claude-Projects-Development Domain
Has direct access to EVERYTHING (it's the source):
- All agents
- All hooks
- All styles
- All commands

## Benefits

1. **Simplicity**: No intermediate hub layer
2. **Efficiency**: Direct symlinks, no copying
3. **Clarity**: Components live in one place only
4. **Speed**: Instant updates, no distribution step
5. **Clean**: Root .claude stays minimal

## Verification

### Check Root is Empty
```bash
ls /Users/stephan/GitHub/claude-projects/.claude/agents/
# Should be empty
```

### Check Domain Has Symlinks
```bash
ls -l projects/deep-research/.claude/agents/
# Should show symlinks to ../../claude-projects-development/.claude/agents/
```

### Test Symlink Validity
```bash
find projects/deep-research/.claude -type l ! -exec test -e {} \; -print
# Should show no broken symlinks
```

## Summary

The final architecture is beautifully simple:
- **Development source**: Has everything
- **Root .claude**: Has nothing (except scripts)
- **Domain .claude**: Has symlinks to what it needs from source

This ensures Claude Code reads the correct components from each domain's working directory, with no redundancy or confusion.