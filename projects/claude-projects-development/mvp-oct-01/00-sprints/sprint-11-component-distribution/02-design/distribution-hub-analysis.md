# Analysis: Root .claude/ as Distribution Hub

## Option 1: Root .claude/ as Distribution Hub

### How it would work:
```
/Users/stephan/GitHub/claude-projects/.claude/     # DISTRIBUTION HUB
├── agents/
│   ├── deep-research-*.md                        # Public research agents
│   ├── app-prototyping-*.md                      # Public prototyping agents
│   └── (NO claude-projects-* agents)             # Private agents stay out
├── hooks/
│   ├── *-framework-*.sh                          # Framework hooks (all domains need)
│   ├── *-research-*.sh                           # Research domain hooks
│   └── *-prototyping-*.sh                        # Prototyping domain hooks
├── output-styles/
│   ├── deep-research.md                          # Research style
│   ├── app-prototyping-rapid.md                  # Prototyping style
│   └── documentation-writer.md                   # Universal style
└── commands/
    ├── help.md                                   # Universal commands
    └── status.md

/Users/stephan/GitHub/claude-projects/projects/deep-research/.claude/
├── agents/ → symlinks to ../../.claude/agents/deep-research-*
├── hooks/ → symlinks to ../../.claude/hooks/{framework,research}
├── output-styles/ → symlinks to ../../.claude/output-styles/{deep-research,documentation-writer}
└── settings.json (actual file, not symlinked)

/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/
├── agents/                                       # Has its OWN agents (claude-projects-*)
├── hooks/                                        # May symlink framework hooks from root
├── output-styles/                                # Has its OWN style (claude-projects-builder)
└── settings.json                                 # Own settings
```

## PROS of Distribution Hub

### 1. **Clear Separation of Concerns** ✅
- Root = public components only
- Private components never touch root
- Clean boundary between public/private

### 2. **Single Source of Truth for Public Components** ✅
- All public components in one place
- Easy to see what's being distributed
- Simple to manage versions

### 3. **Efficient Symlinks** ✅
- Short relative paths (../../.claude/)
- Same repository = reliable symlinks
- Git tracks symlinks properly

### 4. **Works with Current Deployment** ✅
- You mentioned "all agents deploy and look in claude-projects/.claude"
- This model supports that pattern
- Distribution scripts can populate root .claude/

### 5. **Domain Isolation** ✅
- Each domain only sees its components via symlinks
- Can't accidentally access other domain's components
- Clean, predictable structure

### 6. **Easy Maintenance** ✅
- Add new component to root = immediately available to domains
- Remove component from root = domains lose access
- No need to update multiple places

## CONS of Distribution Hub

### 1. **Root .claude/ Must Be Maintained** ⚠️
- Can't be empty or minimal
- Needs active curation
- Another directory to manage

### 2. **Mix of Sources** ⚠️
- Public components come from development repo
- Need distribution mechanism to populate root
- Not the original source of truth

### 3. **Symlink Management** ⚠️
- Each domain needs symlinks created
- Broken symlinks if root changes
- Need script to maintain symlinks

### 4. **Development Workflow Complexity** ⚠️
- Develop in claude-projects-development
- Distribute to root .claude/
- Symlink to domains
- Multiple steps

### 5. **Private Domain Special Case** ⚠️
- claude-projects-development can't fully symlink to root
- Has its own private components
- Hybrid approach needed

## Critical Insight

The **claude-projects-development domain** is special:
- Started from its own directory
- Has private components not in root
- Can't fully depend on root distribution hub
- Needs hybrid approach:
  - Symlink framework components from root
  - Keep private components local

## Comparison with Current State

### What We Have Now (Broken):
- Root .claude/ has mix of private and public
- Domains have partial/broken symlinks
- No clear distribution mechanism
- Components scattered across locations

### What Distribution Hub Would Give Us:
- Root .claude/ has public components only
- Domains have working symlinks to root
- Clear distribution path
- Organized, predictable structure

## Recommendation

**USE DISTRIBUTION HUB MODEL** with these caveats:

1. **Root .claude/ contains ONLY public components**
   - No claude-projects-* (builder) components
   - Only framework, research, prototyping

2. **Private domain is special**
   - claude-projects-development keeps private components local
   - May symlink framework hooks from root
   - Never distributes private components

3. **Need distribution script**
   ```bash
   # From development repo to public root
   distribute_public_components() {
       # Copy only public components to root .claude/
       cp deep-research-*.md → root/.claude/agents/
       cp *-framework-*.sh → root/.claude/hooks/
       # But NOT claude-projects-* components
   }
   ```

4. **Need symlink creation script**
   ```bash
   # For each public domain
   create_domain_symlinks() {
       cd projects/$domain/.claude
       ln -s ../../../.claude/agents/$domain-* agents/
       ln -s ../../../.claude/hooks/*-framework-* hooks/
   }
   ```

## Decision Points

1. **Accept root as distribution hub?** → Seems best given current architecture
2. **How to populate root?** → Distribution script from development
3. **When to run distribution?** → After development, before release
4. **How to handle private domain?** → Hybrid (local + some symlinks)