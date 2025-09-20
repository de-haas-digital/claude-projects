# Documentation Path Configuration Fix

## Issue
Communication domain components may create documentation in DOCUMENTATION/ instead of docs/

## Resolution

### Standard Convention
All Claude Projects domains should use the `/docs` directory for documentation:
- Main documentation: `projects/{domain}/docs/`
- Sprint artifacts: `projects/{domain}/00-sprints/sprint-*/99-artifacts/`
- Architecture docs: `projects/{domain}/00-sprints/sprint-*/01-architecture/`

### Configuration Updates Required

1. **Output Style**: Already uses generic "documentation" references
2. **Agents**: Use project-relative paths, no hardcoded DOCUMENTATION
3. **Hooks**: Need to verify they don't create DOCUMENTATION paths
4. **Commands**: Should reference /docs for output

### Implementation
The communication domain correctly has a `/docs` directory. Components should:
- Write user documentation to `/docs`
- Write technical artifacts to `/99-artifacts`
- Write architecture designs to `/01-architecture`

No code changes needed - this is a usage guideline.