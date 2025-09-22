# Repository Consolidation Migration Plan

## Executive Summary

This plan outlines the steps to consolidate the three-repository architecture (Framework, Builder, Projects) back into a single repository hosted in the builder location.

## Current State

### Three Repositories (Planned)
1. **Framework Repository** (public)
   - Core framework components
   - Framework agents and styles
   - Public documentation

2. **Builder Repository** (private)
   - Builder tools and infrastructure
   - Distribution engine
   - Development utilities

3. **Projects Repository** (private)
   - Domain implementations
   - Project-specific assets
   - Domain documentation

### Current Reality
- All assets currently in local development environment
- Distribution engine exists but not actively used
- MANIFEST files define theoretical distribution

## Target State

### Single Repository
- **Location**: Builder repository (claude-projects)
- **Structure**: Logical separation via directories
- **Distribution**: Deferred to future phase
- **Access**: Single repository for all development

## Migration Steps

### Step 1: Prepare Environment
```bash
# Create backup
cp -r ~/GitHub/claude-projects ~/GitHub/claude-projects.backup

# Ensure clean git state
cd ~/GitHub/claude-projects
git status
git add .
git commit -m "Pre-consolidation checkpoint"
```

### Step 2: Consolidate MANIFEST Files
1. Read MANIFEST_FRAMEWORK.md
2. Read MANIFEST_BUILDER.md
3. Read MANIFEST_PROJECTS.md
4. Create consolidated MANIFEST.md with sections:
   - Framework Assets
   - Builder Assets
   - Domain Assets
   - Distribution Rules (for future use)

### Step 3: Update Distribution Engine
1. Modify `builder-distribution-engine.sh`:
   - Add `--single-repo` mode flag
   - Skip cross-repository operations in single-repo mode
   - Maintain distribution logic for future activation

2. Update helper scripts:
   - `builder-manifest-processor.sh` - read consolidated manifest
   - `builder-distribute-agents.sh` - no-op in single-repo mode
   - Keep all scripts functional for future use

### Step 4: Update CLAUDE.md Files
1. Root CLAUDE.md:
   - Remove multi-repository references
   - Update to single-repository structure
   - Note future splitting capability

2. Domain CLAUDE.md files:
   - Update paths if needed
   - Maintain domain isolation

### Step 5: Documentation Updates
1. Create consolidated README.md
2. Update component documentation
3. Document single-repo workflow
4. Archive multi-repo documentation

### Step 6: Validation
1. Test all agents function correctly
2. Verify hooks execute properly
3. Ensure output styles load
4. Validate commands work
5. Run framework validation suite

## Rollback Plan

If issues arise:
1. Restore from backup
2. Document specific issues
3. Adjust migration plan
4. Re-attempt migration

## Timeline

- **Hour 1**: Backup and preparation
- **Hour 2**: MANIFEST consolidation
- **Hour 3**: Distribution engine updates
- **Hour 4**: Documentation updates
- **Hour 5**: Validation and testing
- **Hour 6**: Final verification

## Success Criteria

- [ ] All assets accessible in single repository
- [ ] No functionality lost
- [ ] Distribution engine updated but preserved
- [ ] Documentation reflects new structure
- [ ] Development workflow simplified
- [ ] Future splitting capability maintained

## Post-Migration Tasks

1. Update developer onboarding docs
2. Simplify CI/CD pipelines
3. Create single-repo workflow guide
4. Document when to consider splitting
5. Archive multi-repo artifacts

## Risk Management

### High Priority Risks
- **Asset Loss**: Mitigated by comprehensive backup
- **Broken References**: Fixed during validation phase
- **Git History**: Preserved in single repository

### Medium Priority Risks
- **Confusion**: Addressed with clear documentation
- **Future Splitting**: Distribution engine preserved

### Low Priority Risks
- **Performance**: Single repo still manageable size
- **Access Control**: Can use branch protection

## Notes for Future Splitting

When ready to split repositories:
1. Reactivate distribution engine
2. Use preserved MANIFEST structure
3. Run distribution in "split mode"
4. Set up repository remotes
5. Push to separate repositories

This consolidation is reversible using the preserved distribution infrastructure.