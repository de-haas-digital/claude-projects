# Critical Issues Found During Cleanup

## 1. Missing Builder Hooks (CRITICAL)

**Issue**: settings.json references 4 builder hooks that don't exist:
- `.claude/hooks/pre-builder-validate-subagent.sh`
- `.claude/hooks/pre-builder-guard-modification.sh`
- `.claude/hooks/pre-builder-enforce-sprint.sh`
- `.claude/hooks/post-builder-monitor-parallel.sh`

**Impact**: Hook execution will fail when these are triggered
**Resolution**: Either create the missing hooks or remove from settings.json

## 2. MANIFEST Discrepancies

**Actual Counts**:
- Agents: 14 total (5 claude-projects, 9 deep-research)
- Hooks: 19 total (13 framework, 0 builder, 6 research)

**MANIFEST Claims**:
- Hooks: 20 total (10 framework, 4 builder, 6 research)

**Issues**:
1. Builder hooks listed in MANIFEST but don't exist
2. Framework hook count wrong (13 actual vs 10 claimed)
3. Total hook count wrong (19 actual vs 20 claimed)

## 3. Agent Count Issues

**deep-research agents**:
- MANIFEST claims: 6 files
- Actual: 9 files (10 if including schema)

Files:
1. deep-research-citation-manager.md
2. deep-research-executor.md
3. deep-research-executor-schema.json (schema file)
4. deep-research-fact-checker.md
5. deep-research-knowledge-builder.md
6. deep-research-parallel-validator.md
7. deep-research-planner.md
8. deep-research-question-refiner.md
9. deep-research-sprint-planner.md
10. deep-research-synthesizer.md

## 4. Settings Configuration

**settings.json**: References non-existent hooks
**settings.local.json**: Purpose unclear, needs review

## Resolution Priority

1. **URGENT**: Fix settings.json - remove references to non-existent hooks
2. **HIGH**: Update MANIFEST.md with accurate counts
3. **MEDIUM**: Document settings.local.json purpose
4. **LOW**: Consider if builder hooks should be created