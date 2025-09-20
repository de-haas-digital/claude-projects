# Cleanup Actions Plan

## Phase 1: Immediate Actions

### 1. Settings Files
- [x] Remove `settings.json.backup-sprint56`
- [ ] Verify `settings.json` structure (190 lines - appears properly formatted)
- [ ] Review `settings.local.json` purpose

### 2. Remove System Files
- [ ] Remove `.DS_Store` files
- [ ] Add `.DS_Store` to `.gitignore`

### 3. File Organization Issues
- [ ] Move or document `deep-research-executor-schema.json` location

## Phase 2: Component Organization

### Agents Directory
**Status:** Well-organized with domain prefixes
- 5 claude-projects-* agents
- 10 deep-research-* agents
- Schema file that may need relocation

### Hooks Directory
**Status:** Well-organized with clear naming
- 13 framework hooks (pre/post/prompt/stop)
- 6 research domain hooks
- MANIFEST.md present

### Output-Styles Directory
**Status:** Clean with 3 styles
- claude-projects-builder.md
- deep-research.md
- documentation-writer.md

### Commands Directory
**Status:** Organized
- 8 top-level commands
- 1 subdirectory (deep-research)

### Scripts Directory
**Status:** Minimal
- 2 utility scripts

## Phase 3: MANIFEST Updates

### Required MANIFEST Files
1. `/MANIFEST.md` - Main distribution manifest (exists, needs review)
2. `.claude/hooks/MANIFEST.md` - Hook distribution (exists)
3. `.claude/agents/MANIFEST.md` - Agent distribution (create if needed)
4. `.claude/output-styles/MANIFEST.md` - Style distribution (create if needed)

## Phase 4: Validation

### Validation Tasks
1. Run validation-specialist on all modified components
2. Test distribution to domain projects
3. Verify settings.json hook configurations
4. Check that all paths are correct

## Summary of Changes

### Files Removed
- settings.json.backup-sprint56

### Files to Add
- .gitignore entry for .DS_Store
- Possibly agents/MANIFEST.md
- Possibly output-styles/MANIFEST.md

### Files to Review
- settings.json (verify structure)
- settings.local.json (determine purpose)
- deep-research-executor-schema.json (location?)

### No Changes Needed
- Agents directory (well organized)
- Hooks directory (well organized)
- Output-styles directory (clean)
- Commands directory (organized)
- Scripts directory (minimal)