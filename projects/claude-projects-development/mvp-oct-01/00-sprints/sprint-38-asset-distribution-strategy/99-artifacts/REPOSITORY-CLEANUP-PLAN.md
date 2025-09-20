# REPOSITORY CLEANUP PLAN
**Date**: 2025-09-19
**Status**: CRITICAL - All repos have duplicate content

## Current Situation
All three repositories (framework, builder, projects) contain the FULL claude-projects content.
This violates our distribution strategy from Sprint 38.

## Required Actions Per Repository

### 1. FRAMEWORK Repository (PUBLIC)
**Should contain ONLY**:
```
.obsidian/           # Obsidian config (except workspace.json)
.message-bus/        # System (except runtime dirs)
.mcp.json           # MCP config
.gitignore          # Git rules
CLAUDE.md           # Main config
README.md           # Public docs
MANIFEST.md         # Distribution rules
MCP-SETUP.md        # Setup guides
OBSIDIAN-SETUP.md   # Setup guides
citations.md        # Template
setup-claude-api-mcp.sh  # Install script
docs/               # Documentation
ops/                # Operational tools
.claude/
├── agents/         # Only framework agents
├── hooks/          # Only framework-* hooks
├── output-styles/  # Only framework styles
├── commands/       # Only framework commands
└── scripts/        # Renamed framework-* scripts
```

**MUST DELETE**:
- `/projects/` directory (belongs in PROJECTS repo)
- `/tmp/` directory
- `FRAMEWORK-AGENT-DISTRIBUTION.md` (belongs in BUILDER)
- All builder-* and domain-specific hooks
- All domain agents except installation-terminal-configurator.md

### 2. BUILDER Repository (PRIVATE)
**Should contain ONLY**:
```
.claude/
├── agents/         # Builder agents (claude-projects-*, framework-*)
├── hooks/          # Builder hooks (builder-*, universal-*)
├── output-styles/  # Builder styles (claude-projects-builder.md)
├── commands/       # Builder commands
└── scripts/        # Builder scripts (builder-*, distribution-*, manifest-*)
FRAMEWORK-AGENT-DISTRIBUTION.md  # Internal docs
```

**MUST DELETE**:
- Everything at root level (CLAUDE.md, README.md, etc.)
- `/projects/` directory
- `/docs/` directory
- `/ops/` directory
- `.obsidian/` directory
- `.message-bus/` directory
- All framework-* hooks
- All installation and domain-specific assets

### 3. PROJECTS Repository (PRIVATE)
**Should contain ONLY**:
```
projects/
├── claude-projects-development/
├── deep-research/
├── app-prototyping/
├── installation-system/
├── lean-canvas/
└── [other domains]/
```

**MUST DELETE**:
- Everything at root level except `/projects/`
- `.claude/` directory at root
- `.obsidian/` directory
- All framework infrastructure

## Execution Strategy

### Phase 1: Create Clean Branches
```bash
# For each repo
git checkout -b cleanup-distribution
```

### Phase 2: Delete Unwanted Files
Use git rm to remove files that shouldn't be in each repo

### Phase 3: Verify Against Distribution Table
Check each repo matches MASTER-DISTRIBUTION-TABLE.md

### Phase 4: Create PRs
Create pull requests for review before merging

## Validation Checklist

### FRAMEWORK Repo
- [ ] Contains ONLY framework assets
- [ ] No `/projects/` directory
- [ ] No builder-* scripts or hooks
- [ ] No domain-specific content
- [ ] Public-ready documentation

### BUILDER Repo
- [ ] Contains ONLY builder tools
- [ ] No root-level configs
- [ ] No framework documentation
- [ ] No project implementations
- [ ] Private development tools only

### PROJECTS Repo
- [ ] Contains ONLY `/projects/` directory
- [ ] No framework infrastructure
- [ ] No `.claude/` at root
- [ ] Each domain self-contained
- [ ] Private client work only

## Risk Mitigation
1. Work in branches, not main
2. Create comprehensive file lists before deletion
3. Verify each deletion against distribution table
4. Test framework functionality after cleanup
5. Keep backups of current state