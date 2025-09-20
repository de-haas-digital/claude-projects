# Root .claude Cleanup Plan

## Objective
Remove domain-specific components from root `.claude/` that have already been distributed to domain directories, keeping only universal framework components.

## Components to REMOVE from Root

### 1. Domain-Specific Agents (14 files)
**Remove all** - these are already in domain directories:
```bash
# Claude-projects domain agents (already in development domain)
claude-projects-documentation-generator.md
claude-projects-hook-manager.md
claude-projects-subagent-builder.md
claude-projects-test-runner.md
claude-projects-validation-specialist.md

# Deep-research domain agents (already in deep-research domain)
deep-research-citation-manager.md
deep-research-executor.md
deep-research-fact-checker.md
deep-research-knowledge-builder.md
deep-research-parallel-validator.md
deep-research-planner.md
deep-research-question-refiner.md
deep-research-sprint-planner.md
deep-research-synthesizer.md

# Schema file
deep-research-executor-schema.json
```

### 2. Domain-Specific Output Styles (2 files)
**Remove**:
- `claude-projects-builder.md` (in development domain)
- `deep-research.md` (in deep-research domain)

**Keep**:
- `documentation-writer.md` (universal style)

### 3. Domain-Specific Hooks (6 files)
**Remove research hooks**:
- `pre-research-validate-plan.sh`
- `pre-research-guard-citations.sh`
- `post-research-check-transition.sh`
- `post-research-validate-knowledge.sh`
- `post-research-check-quality.sh`
- `post-research-validate-iteration.sh`

**Keep framework hooks** (13 files) - these are universal

## Components to KEEP in Root

### 1. Framework Components
- **All framework hooks** (13 files) - universal enforcement
- **MANIFEST files** - distribution documentation
- **README.md** - explains the distribution model
- **settings.json** - but needs updating
- **scripts/** - utility scripts

### 2. Universal Components
- **documentation-writer.md** output style
- **Universal commands** in commands/

## Post-Cleanup Root Structure

```
/Users/stephan/GitHub/claude-projects/.claude/
├── README.md                    # Explains distribution model
├── hooks/                       # Only framework hooks (13)
│   ├── *-framework-*.sh        # Universal framework hooks
│   └── MANIFEST.md             # Hook distribution guide
├── output-styles/
│   └── documentation-writer.md  # Universal style only
├── commands/                    # Universal commands
├── scripts/                     # Utility scripts
└── settings.json               # Updated for framework only
```

## Execution Steps

1. **Backup current state** (just in case)
2. **Remove domain agents** from root
3. **Remove domain output-styles** from root
4. **Remove domain hooks** from root
5. **Update root settings.json** to remove domain-specific hooks
6. **Update MANIFEST files** to reflect new structure
7. **Test** that domain directories still work

## Validation

After cleanup:
- Root has 0 agents (all distributed)
- Root has 13 hooks (framework only)
- Root has 1 output-style (universal only)
- Each domain .claude/ is self-contained