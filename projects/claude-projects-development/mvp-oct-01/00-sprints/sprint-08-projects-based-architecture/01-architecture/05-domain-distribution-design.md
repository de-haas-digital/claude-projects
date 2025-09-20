# Domain-Specific .claude Distribution Design

## Current State Analysis

### Component Inventory
```
Total Components in .claude/:
├── output-styles/         3 files
├── agents/               14 files
├── hooks/                19 files
├── commands/             10+ files
└── settings files         2 files
```

### Domain Associations

#### Deep-Research Domain
- **Output Style**: `deep-research.md`
- **Agents** (9):
  - deep-research-citation-manager.md
  - deep-research-executor.md
  - deep-research-fact-checker.md
  - deep-research-knowledge-builder.md
  - deep-research-parallel-validator.md
  - deep-research-planner.md
  - deep-research-question-refiner.md
  - deep-research-sprint-planner.md
  - deep-research-synthesizer.md
- **Hooks** (6):
  - post-research-check-quality.sh
  - post-research-validate-knowledge.sh
  - pre-research-guard-citations.sh
  - (3 more research-specific hooks)
- **Commands**: `commands/deep-research/` subdirectory

#### Claude-Projects-Development Domain
- **Output Style**: `claude-projects-builder.md`
- **Agents** (5):
  - claude-projects-documentation-generator.md
  - claude-projects-hook-manager.md
  - claude-projects-subagent-builder.md
  - claude-projects-test-runner.md
  - claude-projects-validation-specialist.md
- **Hooks**: Uses framework hooks (see below)
- **Commands**: Development-specific commands

#### Framework/Core Components
- **Output Styles**: `documentation-writer.md` (general use)
- **Hooks** (13 framework hooks):
  - pre-framework-check-boundary.sh
  - pre-framework-enforce-initialization.sh
  - pre-framework-enforce-sprint-structure.sh
  - pre-framework-validate-structure.sh
  - post-framework-trigger-docs.sh
  - (8 more framework hooks)
- **Commands**: Top-level commands (workspace-init, auto-switch, etc.)
- **Settings**: settings.json (global configuration)

## Proposed Distribution Model

### Architecture Overview
```
claude-projects/
├── .claude/                          # MASTER repository (all components)
│   ├── output-styles/               # All output-styles
│   ├── agents/                      # All agents
│   ├── hooks/                       # All hooks
│   └── commands/                    # All commands
│
└── projects/
    ├── deep-research/
    │   └── .claude/                 # DOMAIN-SPECIFIC distribution
    │       ├── output-styles/       # Only deep-research.md
    │       ├── agents/              # Only deep-research-*.md
    │       ├── hooks/               # Framework + research hooks
    │       ├── commands/            # Framework + research commands
    │       └── settings.json        # Merged settings
    │
    └── claude-projects-development/
        └── .claude/                 # DOMAIN-SPECIFIC distribution
            ├── output-styles/       # Only claude-projects-builder.md
            ├── agents/              # Only claude-projects-*.md
            ├── hooks/               # Framework hooks only
            ├── commands/            # Framework + dev commands
            └── settings.json        # Merged settings
```

### Distribution Rules

#### Rule 1: Output-Style Distribution
Each domain gets ONLY its primary output-style:
- `deep-research/` → `deep-research.md`
- `claude-projects-development/` → `claude-projects-builder.md`

#### Rule 2: Agent Distribution
Agents distributed by prefix matching:
- `deep-research-*.md` → deep-research domain
- `claude-projects-*.md` → claude-projects-development domain

#### Rule 3: Hook Distribution
- **Framework hooks** (`*-framework-*`) → ALL domains (core functionality)
- **Domain hooks** → Only to their specific domain
  - `*-research-*` → deep-research domain
  - `*-builder-*` → claude-projects-development domain (if any)

#### Rule 4: Command Distribution
- **Top-level commands** → ALL domains (core functionality)
- **Domain subdirectories** → Only to their specific domain
  - `commands/deep-research/*` → deep-research domain

#### Rule 5: Settings Merge
```json
// Domain .claude/settings.json =
// Master settings.json + Domain-specific overrides
{
  "hooks": {
    // Only hooks that exist in this domain's .claude/hooks/
  },
  "commands": {
    // Only commands that exist in this domain's .claude/commands/
  }
}
```

## Implementation Strategy

### Phase 1: Distribution Script
Create `ops/distribute-claude-assets.sh` that:
1. Reads domain from parameter
2. Creates domain `.claude/` structure
3. Copies appropriate components based on rules
4. Generates merged settings.json
5. Validates distribution completeness

### Phase 2: Remove Symlinks
1. Delete existing symlinks in each domain
2. Run distribution script for each domain
3. Verify Claude Code recognizes distributed components

### Phase 3: Update Architecture
1. Update CLAUDE.md with new model
2. Update terminal launcher (remove symlink logic)
3. Add distribution to sprint ceremony hooks

### Phase 4: Maintenance Model
1. **Development**: Work in master `.claude/`
2. **Distribution**: Run script after changes
3. **Validation**: Automated checks for consistency
4. **Git Strategy**:
   - Master `.claude/` in main repo
   - Domain `.claude/` in .gitignore (generated)
   - OR: Check in domain `.claude/` for reproducibility

## Benefits of This Approach

### 1. True Domain Isolation
- Each domain only sees its relevant components
- Reduced cognitive load when working in a domain
- Clear separation of concerns

### 2. Performance Optimization
- Smaller `.claude/` directories to scan
- Faster command/hook discovery
- Reduced memory footprint

### 3. Security & Boundaries
- Domain can't accidentally trigger other domain's hooks
- Clear visibility of what's available in context
- Enforced architectural boundaries

### 4. Flexibility
- Domains can have custom settings
- Easy to add new domains
- Simple to modify distribution rules

## Migration Path

### Step 1: Create Distribution Script
```bash
#!/bin/bash
# ops/distribute-claude-assets.sh

DOMAIN=$1
SOURCE_CLAUDE="$HOME/GitHub/claude-projects/.claude"
TARGET_CLAUDE="$HOME/GitHub/claude-projects/projects/$DOMAIN/.claude"

# Create structure
mkdir -p "$TARGET_CLAUDE"/{output-styles,agents,hooks,commands}

# Distribute based on rules...
```

### Step 2: Test Distribution
1. Run for deep-research domain
2. Verify Claude Code works with distributed assets
3. Check all functionality preserved

### Step 3: Full Rollout
1. Remove all symlinks
2. Distribute to all domains
3. Update documentation

## Validation Criteria

### Success Metrics
- [ ] Claude Code recognizes domain `.claude/` directories
- [ ] All domain-specific components accessible
- [ ] Framework hooks work in all domains
- [ ] No cross-domain contamination
- [ ] Performance improved or neutral
- [ ] Git workflow simplified

### Testing Plan
1. Unit tests for distribution script
2. Integration tests for Claude Code functionality
3. End-to-end tests for complete workflows
4. User acceptance testing

## Risks & Mitigations

### Risk 1: Synchronization Drift
**Mitigation**: Automated distribution in hooks/CI

### Risk 2: Breaking Changes
**Mitigation**: Phased rollout with rollback plan

### Risk 3: Git Complexity
**Mitigation**: Clear documentation, possible .gitignore strategy

## Decision Required

### Option A: Generated (Not in Git)
- Domain `.claude/` in .gitignore
- Generated on-demand or via hooks
- Single source of truth

### Option B: Committed (In Git)
- Domain `.claude/` checked into Git
- Version controlled
- Requires sync maintenance

### Recommendation: Option A
Start with generated approach for flexibility, can move to committed later if needed.

## Next Steps

1. **Immediate**: Create distribution script
2. **Today**: Test with one domain
3. **Tomorrow**: Full rollout if tests pass
4. **This Week**: Update all documentation
5. **Next Sprint**: Automation and optimization