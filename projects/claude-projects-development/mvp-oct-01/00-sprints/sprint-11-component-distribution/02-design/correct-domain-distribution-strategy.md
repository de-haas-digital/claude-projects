# Correct Domain Distribution Strategy

## The Actual Structure We Have

```
claude-projects/                           # PUBLIC REPO
├── .claude/                              # Currently minimal/empty
├── projects/
│   ├── deep-research/
│   │   └── .claude/                      # TARGET: Needs research + framework components
│   └── app-prototyping/
│       └── .claude/                      # TARGET: Needs prototyping + framework components
```

```
claude-projects-development/               # PRIVATE REPO (or working area)
├── .claude/                              # MASTER SOURCE: Has ALL components
│   ├── agents/
│   │   ├── claude-projects-*.md         # Builder agents (PRIVATE)
│   │   ├── deep-research-*.md           # Research agents (PUBLIC - distribute)
│   │   └── app-prototyping-*.md         # Prototyping agents (PUBLIC - distribute)
│   ├── hooks/
│   │   ├── *-framework-*.sh             # Framework hooks (PUBLIC - distribute)
│   │   ├── *-builder-*.sh               # Builder hooks (PRIVATE)
│   │   └── *-research-*.sh              # Research hooks (PUBLIC - distribute)
│   └── output-styles/
│       ├── claude-projects-builder.md   # Builder style (PRIVATE)
│       ├── deep-research.md             # Research style (PUBLIC - distribute)
│       └── documentation-writer.md      # Universal (PUBLIC - distribute)
```

## Distribution Flow

```
SOURCE: claude-projects-development/.claude/ (MASTER - everything here)
                    |
                    | Distribution/Symlinks
                    ↓
TARGETS: claude-projects/projects/{domain}/.claude/ (domain-specific subsets)
```

## What Each Domain Target Gets

### Target: projects/deep-research/.claude/
Should receive (via symlinks or copies):
- Framework hooks (`*-framework-*.sh`)
- Research hooks (`*-research-*.sh`)
- Research agents (`deep-research-*.md`)
- Research output-style (`deep-research.md`)
- Universal styles (`documentation-writer.md`)
- Universal commands (`help.md`, `status.md`)

### Target: projects/app-prototyping/.claude/
Should receive (via symlinks or copies):
- Framework hooks (`*-framework-*.sh`)
- Prototyping hooks (`*-prototyping-*.sh`)
- Prototyping agents (`app-prototyping-*.md`)
- Prototyping output-style (`app-prototyping-rapid.md`)
- Universal styles (`documentation-writer.md`)
- Universal commands (`help.md`, `status.md`)

### Target: projects/claude-projects-development/.claude/
Already has everything (it's in the same repo as master source)
Could potentially symlink to master for consistency

## Current State Analysis

**Problem 1**: Components are scattered
- Some in `claude-projects/.claude/` (public repo root)
- Some in `claude-projects-development/.claude/` (private repo)
- Some in domain directories

**Problem 2**: No clear distribution mechanism
- No automated way to get components to targets
- Manual copying leads to inconsistency

**Problem 3**: Claude Code behavior
- Only reads from current working directory's `.claude/`
- Won't traverse up to find parent `.claude/`
- Each domain needs its own complete `.claude/`

## Proposed Solution

### Step 1: Consolidate Master Source
Location: `claude-projects-development/.claude/`

This should contain:
- ALL agents (builder, research, prototyping)
- ALL hooks (framework, builder, research)
- ALL output-styles
- ALL commands
- Master settings.json template

### Step 2: Distribution Mechanism

**Option A: Symlinks** (Preferred)
```bash
# From projects/deep-research/.claude/agents/
ln -s ../../../../../claude-projects-development/.claude/agents/deep-research-*.md .

# Pros: Single source, instant updates
# Cons: Cross-repo symlinks might be fragile
```

**Option B: Distribution Script**
```bash
# Copy from master to targets
cp $MASTER/.claude/agents/deep-research-*.md $TARGET/projects/deep-research/.claude/agents/

# Pros: Self-contained repos
# Cons: Need to re-run after changes
```

### Step 3: Clean Architecture

```
claude-projects-development/.claude/      # MASTER SOURCE
    ↓ distributes to
claude-projects/projects/deep-research/.claude/         # PUBLIC TARGET
claude-projects/projects/app-prototyping/.claude/       # PUBLIC TARGET
```

## Implementation Plan

1. **Gather all components in master**
   - Move research components to development/.claude/
   - Move framework components to development/.claude/
   - Ensure everything is in one place

2. **Create distribution script**
   ```bash
   distribute_to_domain() {
       local domain=$1
       local source="$DEV_REPO/.claude"
       local target="$PUBLIC_REPO/projects/$domain/.claude"

       # Copy framework components (all domains need these)
       cp $source/hooks/*-framework-*.sh $target/hooks/

       # Copy domain-specific components
       cp $source/agents/${domain}-*.md $target/agents/
       cp $source/output-styles/${domain}.md $target/output-styles/

       # Copy universal components
       cp $source/output-styles/documentation-writer.md $target/output-styles/
   }
   ```

3. **Or create symlink structure**
   ```bash
   create_domain_symlinks() {
       local domain=$1
       local source="../../../../../../claude-projects-development/.claude"
       local target="projects/$domain/.claude"

       cd $target
       ln -s $source/hooks/*-framework-*.sh hooks/
       ln -s $source/agents/${domain}-*.md agents/
       # etc
   }
   ```

## Key Decisions Needed

1. **Where is the development repo?**
   - Separate repo that we sync from?
   - Or development happens in claude-projects with private gitignore?

2. **Distribution method?**
   - Symlinks (instant updates, fragile)
   - Copy script (stable, manual sync)
   - Git submodules (complex, versioned)

3. **Root .claude/ purpose?**
   - Keep empty?
   - Minimal framework only?
   - Remove entirely?

## Success Criteria

- [ ] Single source of truth for all components
- [ ] Each domain has exactly the components it needs
- [ ] Claude Code works from any domain directory
- [ ] Public/private separation is maintained
- [ ] Distribution is automated/scripted