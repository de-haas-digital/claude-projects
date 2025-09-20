# Implementation Plan for Component Distribution

## Understanding the Requirements

Based on your feedback, here's what I understand:

1. **Master Source**: Should be in `claude-projects-development/.claude/` (or similar central location)
2. **Distribution Targets**: Domain directories like `projects/deep-research/.claude/`
3. **Public Root**: `/Users/stephan/GitHub/claude-projects/.claude/` should probably be minimal or empty
4. **Framework Components**: Should be available to all domains that need them

## Current State

```
claude-projects/.claude/                    # Has mix of components (should be cleaned up)
├── agents/
│   ├── claude-projects-*.md              # PRIVATE (shouldn't be here)
│   └── deep-research-*.md                # PUBLIC (belongs in distribution)
├── hooks/
│   ├── *-framework-*.sh                  # PUBLIC (needed everywhere)
│   └── *-research-*.sh                   # PUBLIC (for research domain)
└── output-styles/
    ├── deep-research.md                  # PUBLIC (for research domain)
    └── documentation-writer.md           # PUBLIC (universal)

projects/deep-research/.claude/            # TARGET: Needs complete component set
├── agents/                               # Has some via broken symlinks
├── hooks/                                # Has some via broken symlinks
└── output-styles/                        # Has some via broken symlinks

projects/claude-projects-development/.claude/  # Has builder components
├── agents/
│   └── claude-projects-*.md              # PRIVATE (correct location)
├── hooks/
│   └── *-framework-*.sh                  # Has framework hooks
└── output-styles/
    └── claude-projects-builder.md        # PRIVATE (correct location)
```

## Proposed End State

### Option A: Development Repo as Master Source

```
claude-projects-development/.claude/       # MASTER SOURCE (everything here)
├── agents/
│   ├── claude-projects-*.md              # Builder (private, not distributed)
│   ├── deep-research-*.md                # Research (distributed to research domain)
│   └── app-prototyping-*.md              # Prototyping (distributed to proto domain)
├── hooks/
│   ├── *-framework-*.sh                  # Framework (distributed everywhere)
│   ├── *-builder-*.sh                    # Builder (not distributed)
│   ├── *-research-*.sh                   # Research (distributed to research)
│   └── *-prototyping-*.sh                # Prototyping (distributed to proto)
└── output-styles/
    ├── All styles here
    └── Distributed selectively

claude-projects/.claude/                   # MINIMAL or EMPTY
└── Maybe just a README explaining the structure

projects/deep-research/.claude/            # Symlinks or copies from master
├── agents/ -> selected from master
├── hooks/ -> selected from master
└── output-styles/ -> selected from master
```

### Option B: Public Root as Distribution Hub

```
claude-projects/.claude/                   # DISTRIBUTION HUB (public components only)
├── agents/
│   ├── deep-research-*.md
│   └── app-prototyping-*.md
├── hooks/
│   ├── *-framework-*.sh
│   ├── *-research-*.sh
│   └── *-prototyping-*.sh
└── output-styles/
    ├── deep-research.md
    ├── app-prototyping-rapid.md
    └── documentation-writer.md

projects/deep-research/.claude/            # Symlinks to root .claude
├── agents/ -> ../../../.claude/agents/deep-research-*
├── hooks/ -> ../../../.claude/hooks/{framework,research}
└── output-styles/ -> ../../../.claude/output-styles/{deep-research,universal}
```

## Questions to Resolve

1. **Where should the master source be?**
   - In development repo (private, all components)?
   - In public root (public components only)?
   - Somewhere else?

2. **How should distribution work?**
   - Symlinks from domains to master?
   - Copy script that syncs?
   - Git submodules?

3. **What about private components?**
   - Keep only in development repo?
   - Never distribute to public?

4. **Root .claude purpose?**
   - Distribution hub?
   - Empty with just docs?
   - Minimal framework only?

## Next Steps

Once you clarify the above, I can:

1. Move components to the correct master location
2. Create appropriate symlinks or distribution scripts
3. Clean up incorrect locations
4. Test that Claude Code works from each domain

Please let me know:
- Should master source be in development repo or public root?
- Should we use symlinks or copying?
- What role should root .claude play?