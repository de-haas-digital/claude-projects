# Repository Content Distribution Manifest

## Critical Purpose of This Document

**THIS IS A DISTRIBUTION STRATEGY DOCUMENT**

This MANIFEST answers the critical question: **"When we sync/distribute the Claude Projects Framework, what goes where?"**

### What This Document IS:
- A **distribution blueprint** for splitting our monorepo into multiple repositories
- A **sync script guide** telling automation what to copy to each repository
- A **boundary definition** between public framework and private development
- A **decision record** for what we share publicly vs keep proprietary

### What This Document IS NOT:
- An inventory of everything that exists (things may exist locally that we don't distribute)
- A development guide (that's in CLAUDE.md)
- A usage manual (that's in documentation)

## The Problem This Solves

We develop everything in one place (`~/GitHub/claude-projects/`) for convenience, but we need to distribute selectively:
- **Public users** get stable framework components without seeing our messy development
- **Private development** keeps our proprietary methodologies and work-in-progress
- **This MANIFEST** ensures consistent, intentional distribution

## Repository Purposes

### Framework Repository (Public)
**Path**: `$HOME/GitHub/claude-projects/`
**GitHub**: `[org]/framework`
**Purpose**: Public framework for users to clone and use

### Development Repository (Private)  
**Path**: `$HOME/GitHub/claude-projects-development/`
**GitHub**: `[org]/claude-projects-development`
**Purpose**: Private development, sprints, and sensitive operations

## Content Distribution

### ✅ FRAMEWORK (Public) Contains:

#### Projects
```
projects/
├── deep-research/            # ✅ Example domain (public)
│   ├── README.md
│   ├── ARCHITECTURE.md
│   ├── METHODOLOGY.md
│   └── EXAMPLES.md
└── claude-projects-development/  # ⚠️ WORKING COPY ONLY
    └── mvp/                      # Your local working copy
```

#### Output Styles
```
.claude/output-styles/
├── deep-research.md              # ✅ Public domain style
└── claude-projects-builder.md   # ⚠️ Builder (normally private)
```

#### Agents
```
.claude/agents/
├── deep-research-*.md                    # ✅ Public domain agents (9 files)
├── deep-research-executor-schema.json    # ✅ Schema for executor agent
├── claude-projects-*.md                  # ⚠️ Builder agents (5 files, normally private)
│   ├── claude-projects-documentation-generator.md
│   ├── claude-projects-hook-manager.md
│   ├── claude-projects-subagent-builder.md
│   ├── claude-projects-test-runner.md
│   └── claude-projects-validation-specialist.md
```

#### Hooks (19 total)
```
.claude/hooks/
├── *-framework-*.sh             # ✅ Core framework hooks (13)
│   ├── pre-framework-*.sh      # Enforcement and validation (7)
│   ├── post-framework-*.sh     # Triggers and ceremonies (4)
│   ├── prompt-framework-*.sh   # Domain switching (1)
│   └── stop-framework-*.sh     # Quality gates (1)
├── *-research-*.sh              # 🔒 Deep-research hooks (6)
│   ├── pre-research-*.sh       # Planning and citations (2)
│   └── post-research-*.sh      # Quality and iteration (4)
└── MANIFEST.md                  # ✅ Distribution manifest
```


#### Commands
```
.claude/commands/
├── help.md                      # ✅ Public commands
├── status.md                    # ✅ Public commands
└── builder-*.md                 # ⚠️ Builder commands (normally private)
```

#### Documentation
```
├── CLAUDE.md                    # ✅ Public framework instructions
├── README.md                    # ✅ Public readme
└── MANIFEST.md                  # ✅ This file
```

### 🔒 DEVELOPMENT (Private) Contains:

#### Projects
```
projects/
├── claude-projects-development/
│   ├── mvp/                    # 🔒 MASTER COPY
│   │   ├── 00-pm/
│   │   │   └── 05-sprints/     # 🔒 All sprints
│   │   ├── 01-architecture/    # 🔒 Architecture decisions
│   │   ├── 02-operations/      # 🔒 Private operations
│   │   └── 99-research/        # 🔒 Private research
│   └── validation/             # 🔒 Private testing
```

#### Private Operations
```
ops/                            # 🔒 NEVER in framework
├── deploy/                     # 🔒 Infrastructure
├── security/                   # 🔒 Security configs
└── test/                       # 🔒 Private tests
```

#### Builder Directory
```
builder/                        # 🔒 Meta-architecture tools
├── generators/                 # 🔒 Code generators
├── templates/                  # 🔒 Private templates
└── scripts/                    # 🔒 Build scripts
```

#### Private Documentation
```
├── CLAUDE.md                   # 🔒 Extended with private features
├── DEV-GUIDE.md               # 🔒 Team documentation
└── SECURITY.md                # 🔒 Security documentation
```

## Synchronization Rules

### From Development → Framework
**What to sync**:
- Public domain examples (app-prototyping, deep-research)
- Public output-styles
- Public agents
- Basic hooks
- Basic commands
- CLAUDE.md (framework version only)

**What NOT to sync**:
- claude-projects-development/mvp (except working copy)
- ops/ directory
- builder/ directory  
- Private documentation (DEV-GUIDE.md, SECURITY.md)
- Sprint details
- Architecture decisions

### From Framework → Development
**What to sync**:
- Nothing (development is source of truth)

## Working Directory Strategy

### For Framework Development
**Primary**: `$HOME/GitHub/claude-projects-development/`
- Work in development repo
- Test in development repo
- Sync public components to framework when ready

### For Using Framework
**Primary**: `$HOME/GitHub/claude-projects/`
- Has working copies of everything needed
- Can modify locally without affecting development

## Distribution Summary

**Hook Distribution**:
- Framework hooks (13): Core functionality for all users
- Deep-research hooks (6): Research domain (private)
- Total: 19 hooks

**Agent Distribution**:
- Deep-research agents (9): Research domain
- Claude-projects agents (5): Builder/development domain
- Total: 14 agent files (+ 1 schema)

**Separation Status**:
- Framework: Public components clearly identified
- Development: Private methodologies protected
- Distribution: MANIFEST.md files define boundaries

## Maintenance Commands

```bash
# Check what's different between repos
diff -r claude-projects/.claude claude-projects-development/.claude

# Sync public components to framework
./sync-to-framework.sh  # TODO: Create this

# Update manifest after changes
./update-manifest.sh     # TODO: Create this
```

## Important Notes

1. **Development is source of truth** - All changes start in development
2. **Framework is distribution** - Only public, stable components
3. **Working copies are temporary** - Don't commit private content to framework
4. **Sprints stay private** - Never sync sprint details to framework
5. **Builder stays private** - The claude-projects-builder is internal tool

---
Distribution Version: 2.0 (Sprint 10)
Purpose: Define repository content distribution strategy for sync operations
Last Updated: 2025-09-16

## Key Insight

**Distribution != Development**
- We DEVELOP in one place (monorepo convenience)
- We DISTRIBUTE to multiple places (security & clarity)
- This MANIFEST is the bridge between development and distribution