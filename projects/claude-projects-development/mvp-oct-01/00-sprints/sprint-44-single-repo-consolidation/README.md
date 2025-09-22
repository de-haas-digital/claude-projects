# Sprint 44: Single Repository Consolidation

**Sprint Goal**: Switch back to a one-repository strategy, using a single `claude-projects` repository to host all files, with the option to split repositories at a later time.

## Objectives

1. **Use single repository** named `claude-projects` for everything
2. **Simplify development workflow** by removing cross-repository complexity
3. **Maintain modularity** for future repository splitting if needed
4. **Update distribution engine** to work in single-repo mode

## Scope

### In Scope
- Merge framework assets into builder repository
- Merge project assets into builder repository
- Update MANIFEST files to reflect single-repo structure
- Modify distribution engine to support single-repo mode
- Update documentation to reflect new structure
- Create migration scripts if needed

### Out of Scope
- Removing the distribution engine (keep for future use)
- Changing the logical separation of framework/builder/projects
- Modifying the sprint-based development process

## Success Criteria

- [ ] All assets consolidated in builder repository
- [ ] Development workflow simplified and documented
- [ ] Distribution engine updated for single-repo mode
- [ ] Future repository splitting capability preserved
- [ ] No loss of functionality or assets during migration

## Technical Approach

1. **Repository Structure**:
   - Keep logical separation via directories
   - Maintain MANIFEST files for future splitting
   - Preserve component organization

2. **Migration Strategy**:
   - Inventory all assets across repositories
   - Create consolidated structure in builder repo
   - Update references and paths
   - Validate all components still function

3. **Distribution Engine Updates**:
   - Add single-repo mode flag
   - Bypass cross-repo operations when in single-repo mode
   - Keep distribution logic for future use

## Sprint Phases

1. **Architecture Phase**: Design consolidated structure
2. **Operations Phase**: Execute migration plan
3. **Validation Phase**: Verify all components work
4. **Documentation Phase**: Update all documentation

## Notes

This consolidation simplifies immediate development while preserving the ability to split into multiple repositories when the project matures and requires that level of separation.