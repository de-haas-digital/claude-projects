# Unified Environment Mapping Documentation

## Core Concept: Three Repos → One Environment

### The Fundamental Principle

**THREE separate GitHub repositories merge into ONE local claude-projects installation**

This is NOT about having three parallel installations. Instead, all three repos contribute components to a SINGLE unified environment at `~/GitHub/claude-projects/`.

## Repository Roles

### 1. Framework Repository (Public)
- **URL**: `https://github.com/claude-projects/framework`
- **Access**: Public - all Claude Code users
- **Provides**: Core structure, basic components, universal tools
- **Installs to**: `~/GitHub/claude-projects/`

### 2. Builder Repository (Private)
- **URL**: `https://github.com/claude-projects/builder`
- **Access**: Private - framework developers only
- **Provides**: Advanced tools, development components, builder agents
- **Extends**: Adds to existing `~/GitHub/claude-projects/`

### 3. Projects Repository (Private)
- **URL**: `https://github.com/claude-projects/projects`
- **Access**: Private - framework developers only
- **Provides**: Curated example projects, reference implementations
- **Populates**: `~/GitHub/claude-projects/projects/`

## Installation Sequence & Merging

```
Step 1: Framework Installation (Required for all)
┌─────────────────────────────────────────────┐
│ github.com/claude-projects/framework        │
│                    ↓                         │
│ Creates: ~/GitHub/claude-projects/          │
│   - CLAUDE.md                               │
│   - .claude/output-styles/framework.md      │
│   - .claude/hooks/universal-*.sh            │
│   - .claude/agents/framework-helper.md      │
│   - projects/ (empty directory)             │
│   - ops/ (operational tools)                │
└─────────────────────────────────────────────┘

Step 2: Builder Extension (Optional for builders)
┌─────────────────────────────────────────────┐
│ github.com/claude-projects/builder          │
│                    ↓                         │
│ Extends: ~/GitHub/claude-projects/          │
│   + .claude/output-styles/builder.md        │
│   + .claude/agents/*-specialist.md          │
│   + .claude/hooks/development-*.sh          │
│   + projects/claude-projects-development/   │
└─────────────────────────────────────────────┘

Step 3: Example Projects (Optional for builders)
┌─────────────────────────────────────────────┐
│ github.com/claude-projects/projects         │
│                    ↓                         │
│ Populates: ~/GitHub/claude-projects/projects│
│   + projects/deep-research/examples/        │
│   + projects/app-prototyping/examples/      │
│   + projects/lean-canvas/examples/          │
└─────────────────────────────────────────────┘
```

## Final Unified Structure

After all three installations, builders have:

```
~/GitHub/claude-projects/           # ONE environment, not three!
├── CLAUDE.md                       # From framework
├── .claude/                        # MERGED from all repos
│   ├── agents/
│   │   ├── framework-helper.md     # From framework
│   │   ├── validation-specialist.md # From builder
│   │   ├── documentation-generator.md # From builder
│   │   └── test-runner.md          # From builder
│   ├── hooks/
│   │   ├── universal-*.sh          # From framework
│   │   └── development-*.sh        # From builder
│   ├── output-styles/
│   │   ├── framework.md            # From framework
│   │   └── claude-projects-builder.md # From builder
│   └── commands/
│       ├── help.md                 # From framework
│       └── builder-commands/       # From builder
├── projects/
│   ├── deep-research/              # From projects repo
│   │   ├── example-1/              # Example project
│   │   └── example-2/              # Example project
│   ├── app-prototyping/            # From projects repo
│   │   └── example-app/            # Example project
│   └── claude-projects-development/ # From builder repo
│       └── mvp-oct-01/             # Active development
└── ops/                            # From framework
    └── maintenance-scripts/        # Operational tools
```

## Git Remote Configuration

The unified environment has THREE remotes, not origins:

```bash
# After full installation:
cd ~/GitHub/claude-projects
git remote -v

framework  https://github.com/claude-projects/framework (fetch)
framework  https://github.com/claude-projects/framework (push)
builder    https://github.com/claude-projects/builder (fetch)
builder    https://github.com/claude-projects/builder (push)
projects   https://github.com/claude-projects/projects (fetch)
projects   https://github.com/claude-projects/projects (push)
```

## Builder Workflow Examples

### Example 1: Update a Framework Component

```bash
cd ~/GitHub/claude-projects

# Edit a framework component
vim .claude/output-styles/framework.md

# Commit and push to framework repo
git add .claude/output-styles/framework.md
git commit -m "Update framework output style"
git push framework main
```

### Example 2: Add a Builder Tool

```bash
cd ~/GitHub/claude-projects

# Create new builder agent
vim .claude/agents/new-builder-agent.md

# Commit and push to builder repo
git add .claude/agents/new-builder-agent.md
git commit -m "Add new builder agent"
git push builder main
```

### Example 3: Add an Example Project

```bash
cd ~/GitHub/claude-projects

# Create new example
mkdir -p projects/deep-research/new-example
# ... develop example ...

# Commit and push to projects repo
git add projects/deep-research/new-example/
git commit -m "Add deep research example"
git push projects main
```

## Component Ownership Matrix

| Component Type | Framework | Builder | Projects | Location |
|----------------|-----------|---------|----------|----------|
| Core CLAUDE.md | ✅ Owner | 🔄 Updates | - | `/CLAUDE.md` |
| Basic agents | ✅ Owner | - | - | `/.claude/agents/framework-*.md` |
| Advanced agents | - | ✅ Owner | - | `/.claude/agents/*-specialist.md` |
| Universal hooks | ✅ Owner | - | - | `/.claude/hooks/universal-*.sh` |
| Dev hooks | - | ✅ Owner | - | `/.claude/hooks/development-*.sh` |
| Framework style | ✅ Owner | - | - | `/.claude/output-styles/framework.md` |
| Builder style | - | ✅ Owner | - | `/.claude/output-styles/builder.md` |
| Example projects | - | - | ✅ Owner | `/projects/*/example-*` |
| Dev workspace | - | ✅ Owner | - | `/projects/claude-projects-development/` |

## Key Principles for Builders

1. **Single Environment**: You work in ONE claude-projects directory, not three
2. **Selective Pushing**: Use `git push <remote> main` to push to specific repos
3. **Component Ownership**: Each component belongs to exactly one repository
4. **Merge on Pull**: Updates from all three repos merge into your local environment
5. **No Conflicts**: Components are segregated by naming conventions

## Common Misconceptions

❌ **WRONG**: "I have three separate claude-projects installations"
✅ **RIGHT**: "I have one claude-projects with components from three repos"

❌ **WRONG**: "I need to switch between repos to work"
✅ **RIGHT**: "I work in one directory and push to different remotes"

❌ **WRONG**: "Each repo is a complete framework"
✅ **RIGHT**: "Framework is base, builder extends, projects adds examples"

## Installation Verification

After complete installation, verify the unified environment:

```bash
# Check directory structure
ls -la ~/GitHub/claude-projects/
# Should show .claude/, projects/, ops/, CLAUDE.md

# Check git remotes
cd ~/GitHub/claude-projects
git remote -v
# Should show framework, builder, projects

# Check merged components
ls .claude/agents/
# Should show both framework and builder agents

ls projects/
# Should show example projects and claude-projects-development/

# Verify Claude Code sees everything
claude
> /help
# Should show all commands from all repos
```

## Troubleshooting

### Issue: "I only see framework components"
**Solution**: Run builder and projects installations

### Issue: "Git push goes to wrong repo"
**Solution**: Use explicit remote: `git push builder main`

### Issue: "Components missing after update"
**Solution**: Pull from all remotes:
```bash
git pull framework main
git pull builder main
git pull projects main
```

### Issue: "Merge conflicts"
**Solution**: Components shouldn't conflict due to naming conventions.
If conflicts occur, check naming patterns.