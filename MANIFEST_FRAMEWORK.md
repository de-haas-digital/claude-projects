# Repository Distribution Manifest v4.0

## Sprint 38 Three-Repository Architecture

**Last Updated**: 2025-09-20
**Distribution Strategy**: Framework | Builder | Projects

This MANIFEST defines the distribution of assets across our three-repository structure as defined in Sprint 38.

## Repository Structure

### 1. FRAMEWORK Repository (PUBLIC)
**GitHub**: `claude-projects/framework`
**Purpose**: Core framework that users install
**Content**: Public infrastructure, documentation, core tools

### 2. BUILDER Repository (PRIVATE)
**GitHub**: `claude-projects/builder`
**Purpose**: Meta-development and framework building tools
**Content**: Builder agents, distribution scripts, internal tools

### 3. PROJECTS Repository (PRIVATE)
**GitHub**: `claude-projects/projects`
**Purpose**: Client implementations and domain projects
**Content**: All `/projects/` directory contents

## Distribution Rules

### FRAMEWORK Repository Contents

#### Root Level
```
.obsidian/                    # ✅ IDE configuration (except workspace.json)
.message-bus/                 # ✅ Communication system
.mcp.json                    # ✅ MCP server configuration
.gitignore                   # ✅ Git rules
CLAUDE.md                    # ✅ Main configuration
README.md                    # ✅ Public documentation
MANIFEST.md                  # ✅ This file
MCP-SETUP.md                 # ✅ MCP setup guide
OBSIDIAN-SETUP.md           # ✅ Obsidian setup guide
citations.md                 # ✅ Citation template
setup-claude-api-mcp.sh     # ✅ Installation script
docs/                        # ✅ Documentation directory
ops/                         # ✅ Operational tools
projects/
└── installation-system/     # ✅ Installation system domain (Sprints 33-36)
    ├── .claude/            # Installation-specific components
    │   ├── agents/         # Installation agents
    │   ├── commands/       # /install, /install-headless
    │   └── output-styles/  # Installation workflows
    └── CLAUDE.md           # Proactive installation guidance
```

#### Framework .claude Directory
```
.claude/
├── agents/
│   └── installation-terminal-configurator.md  # ✅ Terminal setup
├── hooks/
│   ├── post-framework-*.sh (5 hooks)         # ✅ Framework hooks
│   ├── pre-framework-*.sh (7 hooks)          # ✅ Framework hooks
│   ├── prompt-framework-*.sh (1 hook)        # ✅ Framework hooks
│   └── stop-framework-*.sh (1 hook)          # ✅ Framework hooks
├── scripts/
│   ├── framework-asset-validator.sh          # ✅ Framework scripts
│   ├── framework-claude-install.sh           # ✅ Framework scripts
│   ├── framework-commit-remotes.sh           # ✅ Framework scripts
│   ├── framework-create-domain-symlinks*.sh  # ✅ Framework scripts
│   ├── framework-detect-screen-size.sh       # ✅ Framework scripts
│   ├── framework-font-sync-manager.sh        # ✅ Framework scripts
│   ├── framework-mcp-claude-api-wrapper.sh   # ✅ Framework scripts
│   └── framework-preflight-check.sh          # ✅ Framework scripts
├── output-styles/
│   └── framework.md                          # ✅ Framework style
└── commands/
    └── push-to-remotes.md                    # ✅ Git operations
```

### BUILDER Repository Contents

```
FRAMEWORK-AGENT-DISTRIBUTION.md               # ✅ Internal documentation
README.md                                      # ✅ Repository readme
.claude/
├── agents/
│   ├── claude-projects-builder.md            # ✅ Builder agents
│   ├── claude-projects-deployment-coordinator.md
│   ├── claude-projects-documentation-generator.md
│   ├── claude-projects-hook-manager.md
│   ├── claude-projects-subagent-builder.md
│   ├── claude-projects-test-runner.md
│   └── claude-projects-validation-specialist.md
├── hooks/
│   └── builder-auto-distribute.sh            # ✅ Builder hook
├── scripts/
│   ├── builder-collect-secrets.sh            # ✅ Builder scripts
│   ├── builder-distribute-agents.sh
│   ├── builder-distribution-engine.sh
│   ├── builder-distribution-registry.sh
│   ├── builder-init-domain-style.sh
│   └── builder-manifest-processor.sh
└── output-styles/
    └── claude-projects-builder.md            # ✅ Builder style
```

### PROJECTS Repository Contents

```
projects/
├── claude-projects-development/              # ✅ Framework development
│   ├── mvp-oct-01/                          # Current MVP
│   ├── .claude/                             # Domain-specific assets
│   └── CLAUDE.md                            # Domain config
├── deep-research/                           # ✅ Research domain
│   ├── .claude/                             # Domain-specific assets
│   └── [research projects]
├── lean-canvas/                             # ✅ Business canvas domain
│   ├── .claude/                             # Domain-specific assets
│   └── [canvas projects]
├── app-prototyping/                         # ✅ Prototyping domain
│   ├── .claude/                             # Domain-specific assets
│   └── [prototype projects]
├── installation-system/                     # ✅ Installation domain
│   ├── .claude/                             # Domain-specific assets
│   └── [installation assets]
└── communication/                           # ✅ Documentation domain
    ├── .claude/                             # Domain-specific assets
    └── [communication projects]
```

## Asset Naming Conventions

### Scripts
- `framework-*.sh` → FRAMEWORK repository
- `builder-*.sh` → BUILDER repository
- Domain-specific scripts → Stay in domain

### Hooks
- `*-framework-*.sh` → FRAMEWORK repository
- `builder-*.sh` → BUILDER repository
- `*-{domain}-*.sh` → Stay in domain

### Agents
- `installation-*.md` → FRAMEWORK repository
- `claude-projects-*.md` → BUILDER repository
- `{domain}-*.md` → Stay in domain

### Output Styles
- `framework.md` → FRAMEWORK repository
- `claude-projects-builder.md` → BUILDER repository
- `{domain}.md` → Stay in domain

## Distribution Validation

Run the following to verify distribution:
```bash
# Check framework assets
ls .claude/scripts/framework-*.sh | wc -l  # Should be 10
ls .claude/hooks/*framework*.sh | wc -l     # Should be 14

# Check builder assets
ls .claude/scripts/builder-*.sh | wc -l     # Should be 6
ls .claude/hooks/builder-*.sh | wc -l       # Should be 1

# Check for misplaced assets
find . -name "*.backup*" -o -name "*archive*"  # Should be empty
```

## Sync Operations

### Push to Framework (PUBLIC)
```bash
# Only framework-* assets and core infrastructure
git push framework main
```

### Push to Builder (PRIVATE)
```bash
# Only builder-* and claude-projects-* assets
git push builder main
```

### Push to Projects (PRIVATE)
```bash
# Only /projects/ directory
git push projects main
```

## Important Notes

1. **NEVER distribute**:
   - workspace.json files
   - .DS_Store files
   - Backup directories
   - Archive directories
   - tmp/ contents
   - Personal settings.local.json

2. **ALWAYS verify**:
   - Asset prefixes match repository
   - No private data in public repos
   - Domain assets stay in domains

3. **Sprint 38 Changes**:
   - Renamed scripts with proper prefixes
   - Separated builder tools from framework
   - Isolated client projects

This manifest ensures clean separation between public framework, private builder tools, and client implementations.