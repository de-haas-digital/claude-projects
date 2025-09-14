# Repository Content Manifest

## Overview
This manifest tracks what content belongs in which repository to maintain clear separation and prevent confusion during synchronization.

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
├── deep-research-*.md           # ✅ Public domain agents (6 files)
├── general-purpose-*.md         # ✅ Public utility agents
├── subagent-builder.md          # ⚠️ Builder agent (normally private)
├── validation-specialist.md     # ⚠️ Builder agent (normally private)
├── documentation-generator.md   # ⚠️ Builder agent (normally private)
└── hook-manager.md              # ⚠️ Builder agent (normally private)
```

#### Hooks (17 total - Sprint 56 optimized)
```
.claude/hooks/
├── *-framework-*.sh             # ✅ Core framework hooks (7)
│   ├── pre-framework-structure-validate.sh
│   ├── post-framework-validation-trigger.sh
│   ├── post-framework-docs-sync.sh
│   └── stop-framework-quality-gate.sh
├── auto-switch-injector.sh      # ✅ Domain switching (framework)
├── *-domain-boundary-*.sh       # ✅ Domain enforcement (framework)
├── *-cpb-*.sh                   # 🔒 Claude-projects-builder hooks (4)
├── *-builder-*.sh               # 🔒 Builder validation (private)
├── *-research-*.sh              # 🔒 Deep-research hooks (6)
├── *-plan-*.sh                  # 🔒 Deep-research planning (private)
├── *-search-*.sh                # 🔒 Deep-research search (private)
├── *-knowledge-*.sh             # 🔒 Deep-research knowledge (private)
└── MANIFEST.md                  # ✅ Distribution manifest
```

**Note**: App-prototyping domain removed in Sprint 56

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

## Current Status (Sprint 56)

✅ **OPTIMIZED**: Hooks system refactored with clear distribution:
- Framework hooks (7): Core functionality for all users
- Private hooks (10): CPB (4) + Deep-research (6)
- App-prototyping domain: Removed (obsolete)
- Total hooks: Reduced from 28 to 17 (39% reduction)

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
Last Updated: Sprint 56
Status: Hooks optimization complete - clear repository boundaries established