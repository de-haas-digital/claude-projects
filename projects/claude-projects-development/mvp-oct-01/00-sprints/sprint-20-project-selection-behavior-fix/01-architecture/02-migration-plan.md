# Sprint Migration Plan: mvp → mvp-oct-01

## Migration Overview

**Source**: `/projects/claude-projects-development/mvp/00-sprints/`
**Target**: `/projects/claude-projects-development/mvp-oct-01/00-sprints/`

## Pre-Migration Assessment

### Current mvp/00-sprints/ Contents:
1. `sprint-12-headless-deep-research/`
2. `sprint-12-message-bus-refinement/`
3. `sprint-12-slide-consultant-integration/`
4. `sprint-19-slide-consultant-agent/`
5. `sprint-20-project-selection-behavior-fix/` (created incorrectly in mvp)

### Current mvp-oct-01/00-sprints/ Contents:
1. `sprint-20-project-selection-behavior-fix/` (correct location)

## Migration Strategy

### Phase 1: Safety Checks
1. **Verify target directory structure** exists and is correct
2. **Check for naming conflicts** between source and target
3. **Backup current state** before migration

### Phase 2: Sprint Migration
1. **Copy sprints** from mvp to mvp-oct-01 (except duplicate sprint-20)
2. **Verify integrity** of migrated sprints
3. **Update any internal references** if needed

### Phase 3: Cleanup
1. **Remove duplicate sprint-20** from mvp directory
2. **Remove entire mvp directory** after successful migration
3. **Verify no broken references** remain

## Conflict Resolution

### sprint-20-project-selection-behavior-fix
- **Source**: `mvp/00-sprints/sprint-20-project-selection-behavior-fix/` (empty/incorrect)
- **Target**: `mvp-oct-01/00-sprints/sprint-20-project-selection-behavior-fix/` (current work)
- **Resolution**: Delete source version, keep target version

## Migration Commands

```bash
# Phase 1: Safety checks
ls -la mvp/00-sprints/
ls -la mvp-oct-01/00-sprints/

# Phase 2: Migration (excluding duplicate sprint-20)
for sprint in mvp/00-sprints/sprint-*; do
  sprint_name=$(basename "$sprint")
  if [ "$sprint_name" != "sprint-20-project-selection-behavior-fix" ]; then
    cp -r "$sprint" "mvp-oct-01/00-sprints/"
    echo "Migrated: $sprint_name"
  fi
done

# Phase 3: Verification and cleanup
ls -la mvp-oct-01/00-sprints/
rm -rf mvp/
```

## Success Criteria

- [ ] All unique sprints migrated from mvp to mvp-oct-01
- [ ] No data loss during migration
- [ ] No naming conflicts or duplicates
- [ ] mvp directory completely removed
- [ ] All references updated to point to correct location

## Risk Mitigation

1. **Backup Strategy**: Current git status provides safety net
2. **Verification Steps**: Manual inspection after each phase
3. **Rollback Plan**: Git reset if issues occur
4. **Testing**: Verify functionality after migration

## Post-Migration Tasks

1. Update output-style references to use mvp-oct-01
2. Test sprint creation functionality
3. Verify no broken workflows