# Master Source Distribution Strategy

## Critical Realization

**claude-projects-development is the MASTER SOURCE** for ALL framework components, not just builder tools!

### The Correct Model:

```
DEVELOPMENT REPO (Master Source)
├── Everything lives here first
├── All components developed here
├── This is where we work
└── Distribution happens FROM here TO public

PUBLIC REPO (Distribution Target)
├── Receives curated subset
├── Only gets stable, public components
├── Users clone this
└── Never the source of truth
```

## Correct Architecture

### Master Source: claude-projects-development/.claude/
```
claude-projects-development/.claude/
├── agents/
│   ├── claude-projects-*.md      # Builder agents (PRIVATE - stay here)
│   ├── deep-research-*.md        # Research agents (PUBLIC - distributed)
│   └── app-prototyping-*.md      # Prototype agents (PUBLIC - distributed)
├── hooks/
│   ├── *-framework-*.sh          # Framework hooks (PUBLIC - distributed)
│   ├── *-builder-*.sh            # Builder hooks (PRIVATE - stay here)
│   ├── *-research-*.sh           # Research hooks (PUBLIC - distributed)
│   └── *-prototyping-*.sh        # Prototype hooks (PUBLIC - distributed)
├── output-styles/
│   ├── claude-projects-builder.md     # Builder style (PRIVATE - stay here)
│   ├── deep-research.md              # Research style (PUBLIC - distributed)
│   ├── app-prototyping-rapid.md      # Prototype style (PUBLIC - distributed)
│   └── documentation-writer.md        # Universal style (PUBLIC - distributed)
└── commands/
    ├── builder-*.md               # Builder commands (PRIVATE - stay here)
    ├── help.md                   # Universal (PUBLIC - distributed)
    └── status.md                 # Universal (PUBLIC - distributed)
```

### Distribution Target: claude-projects/.claude/
```
claude-projects/.claude/
├── agents/
│   ├── deep-research-*.md        # From development repo
│   └── app-prototyping-*.md      # From development repo
├── hooks/
│   ├── *-framework-*.sh          # From development repo
│   ├── *-research-*.sh           # From development repo
│   └── *-prototyping-*.sh        # From development repo
├── output-styles/
│   ├── deep-research.md          # From development repo
│   ├── app-prototyping-rapid.md  # From development repo
│   └── documentation-writer.md    # From development repo
└── commands/
    ├── help.md                   # From development repo
    └── status.md                 # From development repo
```

## Distribution Flow

```mermaid
graph LR
    A[Development Repo<br/>Master Source] -->|Distribute<br/>Public Components| B[Public Repo<br/>Framework Users]
    A -->|Keep Private| A

    subgraph "Development Repo"
        D1[All Components]
        D2[Builder Tools]
        D3[Framework Core]
        D4[Domain Components]
    end

    subgraph "Public Repo"
        P1[Framework Core]
        P2[Domain Components]
        P3[NO Builder Tools]
    end
```

## Implementation Strategy

### Option 1: Distribution Script (Copying)
```bash
#!/bin/bash
# Run from development repo to distribute to public

DEVELOPMENT_SOURCE="$HOME/GitHub/claude-projects-development/.claude"
PUBLIC_TARGET="$HOME/GitHub/claude-projects/.claude"

# Copy public components
cp $DEVELOPMENT_SOURCE/agents/deep-research-*.md $PUBLIC_TARGET/agents/
cp $DEVELOPMENT_SOURCE/hooks/*-framework-*.sh $PUBLIC_TARGET/hooks/
cp $DEVELOPMENT_SOURCE/hooks/*-research-*.sh $PUBLIC_TARGET/hooks/
cp $DEVELOPMENT_SOURCE/output-styles/deep-research.md $PUBLIC_TARGET/output-styles/
cp $DEVELOPMENT_SOURCE/output-styles/documentation-writer.md $PUBLIC_TARGET/output-styles/

# Do NOT copy private components
# No claude-projects-*.md agents
# No *-builder-*.sh hooks
# No claude-projects-builder.md style
```

### Option 2: Symlinks FROM Development TO Public
```bash
# In public repo, create symlinks pointing to development repo
PUBLIC_CLAUDE="$HOME/GitHub/claude-projects/.claude"
DEV_CLAUDE="$HOME/GitHub/claude-projects-development/.claude"

cd $PUBLIC_CLAUDE
ln -s $DEV_CLAUDE/agents/deep-research-*.md agents/
ln -s $DEV_CLAUDE/hooks/*-framework-*.sh hooks/
# etc...
```

### Option 3: Git Submodules (Complex but Clean)
- Public components as a submodule
- Selective inclusion
- Version control benefits

## The Current Problem

Right now we have it BACKWARDS:
- Public repo `.claude/` has some components
- Development repo `.claude/` has other components
- No clear source of truth

## What We Need to Do

1. **Consolidate ALL components in development repo**
   - Move everything to claude-projects-development/.claude/
   - This becomes the single source of truth

2. **Create distribution mechanism**
   - Script to copy/sync public components
   - Or symlinks from public to development
   - Clear rules about what gets distributed

3. **Clean up public repo**
   - Remove all direct component files
   - Either have copies or symlinks
   - Never edit components here directly

## Benefits of This Approach

1. **Single Source of Truth**: All development happens in one place
2. **Clear Boundaries**: Distribution rules define public/private
3. **Version Control**: Development repo tracks all changes
4. **Security**: Private components never leave development repo
5. **Simplicity**: Edit in one place, distribute to many

## Domain-Specific Distribution

Each domain in the PUBLIC repo gets symlinks to PUBLIC components:

```
projects/deep-research/.claude/
├── agents/ -> symlinks to public repo master .claude/agents/deep-research-*
├── hooks/ -> symlinks to framework + research hooks
└── output-styles/ -> symlinks to deep-research.md + documentation-writer.md

projects/app-prototyping/.claude/
├── agents/ -> symlinks to public repo master .claude/agents/app-prototyping-*
├── hooks/ -> symlinks to framework + prototyping hooks
└── output-styles/ -> symlinks to app-prototyping-rapid.md + documentation-writer.md
```

## The Key Insight

**Development Repo Structure:**
```
claude-projects-development/
├── .claude/                      # MASTER SOURCE of all components
│   ├── Everything here
│   └── Single source of truth
└── projects/
    └── claude-projects-development/
        └── .claude/              # Working directory (could symlink to master)
```

**Public Repo Structure:**
```
claude-projects/
├── .claude/                      # DISTRIBUTED subset from development
│   ├── Only public components
│   └── Via copy or symlink
└── projects/
    └── {domain}/
        └── .claude/              # Symlinks to repo's .claude/
```

## Decision Required

We need to decide:
1. Keep everything in development repo as master source? ✅
2. Use copying or symlinking for distribution?
3. How to handle the two-repo split?

This is the correct mental model - development drives everything!