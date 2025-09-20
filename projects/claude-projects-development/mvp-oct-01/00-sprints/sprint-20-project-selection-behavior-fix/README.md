# Sprint 20: Project Selection Behavior Fix

## Problem Statement
Claude Code output-styles automatically select project paths when multiple options are available, instead of prompting the user to choose. This leads to incorrect project selection and user frustration.

**Example**: When both `mvp/` and `mvp-oct-01/` exist, the system chooses one without asking the user.

## Goals
1. **Analyze** current project selection logic across output-styles
2. **Design** improved user prompt mechanism for ambiguous project paths
3. **Implement** fixes to ensure user choice when multiple projects exist
4. **Migrate** existing sprints from `mvp/` to `mvp-oct-01/`
5. **Remove** obsolete `mvp/` directory after migration
6. **Validate** behavioral changes work correctly

## Success Criteria
- [ ] User is prompted when multiple project paths are detected
- [ ] User selection is respected and used consistently
- [ ] No automatic assumptions about preferred project paths
- [ ] All sprints successfully migrated from `mvp/` to `mvp-oct-01/`
- [ ] Obsolete `mvp/` directory removed without data loss
- [ ] Backward compatibility maintained for single-project scenarios

## Deliverables
1. Analysis document of current behavior patterns
2. Design specification for user prompt mechanism
3. Sprint migration plan and execution
4. Updated output-style implementations
5. Test validation of new behavior

## Sprint Structure
```
01-architecture/    # Analysis and design phase
02-operations/      # Implementation phase
99-artifacts/       # Final deliverables and tests
```