# Corrected Component Distribution Strategy

## Critical Understanding (from CLAUDE.md)

### Public Repository (Framework Users)
- `framework` domain - Universal framework operations
- `research` domain - Deep-research workflows USING the framework

### Private Repository (Framework Developers)
- `builder` domain - Building/developing the framework itself
- `prototype` domain - Internal prototyping

## This Means:

### What goes in PUBLIC master `.claude/`:
```
.claude/
├── agents/
│   ├── deep-research-*.md         # Research domain (PUBLIC)
│   └── (NO claude-projects-* agents - those are PRIVATE)
├── hooks/
│   ├── *-framework-*.sh           # Framework hooks (PUBLIC)
│   ├── *-research-*.sh            # Research hooks (PUBLIC)
│   └── (NO *-builder-*.sh - those are PRIVATE)
├── output-styles/
│   ├── deep-research.md           # Research style (PUBLIC)
│   ├── documentation-writer.md    # Universal (PUBLIC)
│   └── (NO claude-projects-builder.md - that's PRIVATE)
└── commands/
    ├── help.md                    # Universal (PUBLIC)
    ├── status.md                  # Universal (PUBLIC)
    └── (NO builder-*.md - those are PRIVATE)
```

### What stays in PRIVATE development domain:
```
projects/claude-projects-development/.claude/
├── agents/
│   └── claude-projects-*.md       # Builder agents (PRIVATE)
├── hooks/
│   └── *-builder-*.sh             # Builder hooks (PRIVATE)
├── output-styles/
│   └── claude-projects-builder.md # Builder style (PRIVATE)
└── commands/
    └── builder-*.md               # Builder commands (PRIVATE)
```

## Corrected Approach

### For Public Repository

The public `claude-projects` repository should have:

1. **Master `.claude/` contains:**
   - Framework hooks (universal operations)
   - Research domain components (for users doing research)
   - Universal styles (documentation-writer)
   - NO builder/development components

2. **Domain: deep-research**
   - Gets symlinks to research + framework components from master
   - For users doing deep-research WITH the framework

### For Private Repository

The private `claude-projects-development` repository has:

1. **Its own `.claude/` with:**
   - Builder-specific components
   - Development tools
   - Private methodologies
   - NOT distributed to public

2. **Domain: claude-projects-development**
   - Has its own components locally
   - Not symlinked from public master
   - Completely separate from public distribution

## The Symlink Strategy Still Works, BUT:

1. **Public Repository**: Use symlinks from master to domains
   - `deep-research/` gets symlinks to master components
   - Other public domains get symlinks to their components

2. **Private Repository**: Keep components local
   - `claude-projects-development/` has its own `.claude/`
   - No symlinks needed (or symlinks within private repo)
   - Never distributed to public

## What We Need to Fix:

1. **Remove from public master `.claude/`:**
   - All `claude-projects-*.md` agents
   - All `*-builder-*.sh` hooks
   - `claude-projects-builder.md` output-style
   - All `builder-*.md` commands

2. **Keep in public master `.claude/`:**
   - All `*-framework-*.sh` hooks
   - All `*-research-*.sh` hooks
   - All `deep-research-*.md` agents
   - `deep-research.md` output-style
   - `documentation-writer.md` output-style

3. **Ensure private repo has:**
   - Its own complete `.claude/` directory
   - All builder/development components
   - No dependency on public master

## Corrected Distribution Script Logic:

```bash
# For PUBLIC repository
create_public_domain_symlinks() {
    # Only process public domains
    if [[ "$domain" == "deep-research" ]]; then
        # Create symlinks to research + framework components
    fi
    # Skip claude-projects-development (it's private!)
}

# For PRIVATE repository
# claude-projects-development has its own .claude/
# No symlinks from public needed
```

## Key Insight:

We're conflating two different things:
1. **Public Framework** - For users to USE
2. **Private Development** - For us to BUILD the framework

The claude-projects-development domain should NEVER be in the public repository!