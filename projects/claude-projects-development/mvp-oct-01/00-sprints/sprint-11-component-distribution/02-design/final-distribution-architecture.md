# Final Distribution Architecture

## The Correct Model

```
SOURCE OF TRUTH:
/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/
├── agents/
│   ├── claude-projects-*.md              # Builder agents (PRIVATE - never distributed)
│   ├── deep-research-*.md                # Research agents (PUBLIC - distribute to hub)
│   └── app-prototyping-*.md              # Prototyping agents (PUBLIC - distribute to hub)
├── hooks/
│   ├── *-framework-*.sh                  # Framework hooks (PUBLIC - distribute to hub)
│   ├── *-builder-*.sh                    # Builder hooks (PRIVATE - never distributed)
│   ├── *-research-*.sh                   # Research hooks (PUBLIC - distribute to hub)
│   └── *-prototyping-*.sh                # Prototyping hooks (PUBLIC - distribute to hub)
├── output-styles/
│   ├── claude-projects-builder.md        # Builder style (PRIVATE - never distributed)
│   ├── deep-research.md                  # Research style (PUBLIC - distribute to hub)
│   ├── app-prototyping-rapid.md          # Prototyping style (PUBLIC - distribute to hub)
│   └── documentation-writer.md           # Universal style (PUBLIC - distribute to hub)
└── commands/
    ├── builder-*.md                      # Builder commands (PRIVATE - never distributed)
    ├── help.md                          # Universal (PUBLIC - distribute to hub)
    └── status.md                        # Universal (PUBLIC - distribute to hub)

                    ↓ DISTRIBUTION SCRIPT ↓

DISTRIBUTION HUB:
/Users/stephan/GitHub/claude-projects/.claude/
├── agents/
│   ├── deep-research-*.md                # From development source
│   └── app-prototyping-*.md              # From development source
├── hooks/
│   ├── *-framework-*.sh                  # From development source
│   ├── *-research-*.sh                   # From development source
│   └── *-prototyping-*.sh                # From development source
├── output-styles/
│   ├── deep-research.md                  # From development source
│   ├── app-prototyping-rapid.md          # From development source
│   └── documentation-writer.md           # From development source
└── commands/
    ├── help.md                          # From development source
    └── status.md                        # From development source

                    ↓ SYMLINKS ↓

DOMAIN TARGETS:
/Users/stephan/GitHub/claude-projects/projects/deep-research/.claude/
├── agents/ → symlinks to ../../../.claude/agents/deep-research-*
├── hooks/ → symlinks to ../../../.claude/hooks/{framework,research}
├── output-styles/ → symlinks to ../../../.claude/output-styles/{deep-research,documentation-writer}
└── settings.json (actual file, domain-specific)

/Users/stephan/GitHub/claude-projects/projects/app-prototyping/.claude/
├── agents/ → symlinks to ../../../.claude/agents/app-prototyping-*
├── hooks/ → symlinks to ../../../.claude/hooks/{framework,prototyping}
├── output-styles/ → symlinks to ../../../.claude/output-styles/{app-prototyping,documentation-writer}
└── settings.json (actual file, domain-specific)
```

## Why This Architecture Works

### 1. Clear Source of Truth
- **ALL** components start in `/projects/claude-projects-development/.claude/`
- This is where development happens
- Single place to edit and maintain

### 2. Clean Distribution
- Distribution script copies ONLY public components to root hub
- Private builder components never leave development
- Root hub is purely a distribution point

### 3. Efficient Symlinks
- Public domains symlink to hub (same repo, short paths)
- Development domain uses its source directly (no symlinks needed!)
- Git tracks symlinks properly

### 4. Development Workflow
```
1. Edit in:     projects/claude-projects-development/.claude/
2. Distribute:  Run script to copy public → root .claude/
3. Domains:     Automatically see updates via symlinks
```

## Implementation Steps

### Step 1: Consolidate Everything in Development Source
```bash
# Move all components to development source
cp /Users/stephan/GitHub/claude-projects/.claude/agents/deep-research-*.md \
   /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/agents/

cp /Users/stephan/GitHub/claude-projects/.claude/hooks/*-research-*.sh \
   /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/hooks/

# etc...
```

### Step 2: Create Distribution Script
```bash
#!/bin/bash
# distribute-to-hub.sh - Run from development to populate hub

SOURCE="/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude"
HUB="/Users/stephan/GitHub/claude-projects/.claude"

# Clear hub first (except settings.json)
rm -rf $HUB/agents/* $HUB/hooks/* $HUB/output-styles/* $HUB/commands/*

# Copy public components only
cp $SOURCE/agents/deep-research-*.md $HUB/agents/
cp $SOURCE/agents/app-prototyping-*.md $HUB/agents/
cp $SOURCE/hooks/*-framework-*.sh $HUB/hooks/
cp $SOURCE/hooks/*-research-*.sh $HUB/hooks/
cp $SOURCE/hooks/*-prototyping-*.sh $HUB/hooks/
cp $SOURCE/output-styles/deep-research.md $HUB/output-styles/
cp $SOURCE/output-styles/app-prototyping-rapid.md $HUB/output-styles/
cp $SOURCE/output-styles/documentation-writer.md $HUB/output-styles/
cp $SOURCE/commands/help.md $HUB/commands/
cp $SOURCE/commands/status.md $HUB/commands/

echo "✅ Distributed public components to hub"
```

### Step 3: Create Domain Symlinks
```bash
#!/bin/bash
# create-domain-symlinks.sh

create_symlinks_for_domain() {
    local domain=$1
    local domain_dir="/Users/stephan/GitHub/claude-projects/projects/$domain/.claude"

    mkdir -p $domain_dir/{agents,hooks,output-styles,commands}
    cd $domain_dir

    # Remove old symlinks
    find . -type l -delete

    # Create new symlinks to hub
    case $domain in
        "deep-research")
            ln -s ../../../.claude/agents/deep-research-*.md agents/
            ln -s ../../../.claude/hooks/*-framework-*.sh hooks/
            ln -s ../../../.claude/hooks/*-research-*.sh hooks/
            ln -s ../../../.claude/output-styles/deep-research.md output-styles/
            ln -s ../../../.claude/output-styles/documentation-writer.md output-styles/
            ;;
        "app-prototyping")
            ln -s ../../../.claude/agents/app-prototyping-*.md agents/
            ln -s ../../../.claude/hooks/*-framework-*.sh hooks/
            ln -s ../../../.claude/hooks/*-prototyping-*.sh hooks/
            ln -s ../../../.claude/output-styles/app-prototyping-rapid.md output-styles/
            ln -s ../../../.claude/output-styles/documentation-writer.md output-styles/
            ;;
    esac

    ln -s ../../../.claude/commands/help.md commands/
    ln -s ../../../.claude/commands/status.md commands/
}

create_symlinks_for_domain "deep-research"
create_symlinks_for_domain "app-prototyping"
```

## Key Benefits

1. **Development domain is self-contained**
   - Has everything it needs locally
   - No symlinks required for development work
   - Can test both public and private components

2. **Public/Private separation enforced**
   - Distribution script acts as filter
   - Private components physically can't leak
   - Clear boundary

3. **Simple mental model**
   - Develop in development
   - Distribute to hub
   - Domains consume from hub
   - One-way flow

## Success Criteria

- [x] Single source of truth (development/.claude/)
- [x] Clear distribution mechanism (script)
- [x] Public/private separation (filter in script)
- [x] Efficient symlinks (same repo, short paths)
- [x] Development workflow works (edit→distribute→use)