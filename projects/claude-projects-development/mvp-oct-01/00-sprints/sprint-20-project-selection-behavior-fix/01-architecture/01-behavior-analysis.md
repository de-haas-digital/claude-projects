# Current Project Selection Behavior Analysis

## Problem Identified

The automatic project selection behavior is **hard-coded** in the output-styles, specifically in the `claude-projects-builder.md` output-style.

## Root Cause Locations

### 1. claude-projects-builder.md:58
**Hard-coded path reference:**
```
1. IMMEDIATELY create a sprint in `/projects/claude-projects-development/mvp/00-sprints/`
```

### 2. claude-projects-builder.md:238
**Hard-coded path reference:**
```
- Framework development? → Create sprint in `projects/claude-projects-development/mvp/00-sprints/`
```

## Secondary Issues

### documentation-writer.md
Multiple hard-coded `mvp/` references:
- Line 51: `- Check `/mvp/01-architecture/` for technical details`
- Line 52: `- Check `/mvp/00-pm/` for project context`
- Line 74-76: Multiple `mvp/01-architecture/` references
- Line 93: `- mvp/01-architecture/[feature]-architecture.md`
- Line 148: `Action: Read mvp/01-architecture/repository-separation-architecture.md`
- Line 263-264: Multiple `mvp/01-architecture/` references

## Impact Analysis

1. **User Experience**: No choice when multiple project structures exist
2. **Incorrect Assumptions**: System assumes `mvp/` is always the correct path
3. **Data Inconsistency**: New sprints created in wrong location
4. **Migration Issues**: Creates confusion when `mvp-oct-01/` is the intended location

## Current State Assessment

- **Primary Issue**: Hard-coded paths in `claude-projects-builder.md`
- **Secondary Issue**: Hard-coded paths in `documentation-writer.md`
- **Scope**: Framework development workflow specifically affected
- **User Impact**: HIGH - Users get incorrect behavior without choice

## Required Changes

1. **Replace hard-coded paths** with dynamic detection logic
2. **Add user prompt mechanism** when multiple project directories detected
3. **Update path references** to use correct location (`mvp-oct-01/`)
4. **Implement fallback logic** for backward compatibility

## Migration Requirements

Current `mvp/00-sprints/` contains:
- sprint-12-headless-deep-research
- sprint-12-message-bus-refinement
- sprint-12-slide-consultant-integration
- sprint-19-slide-consultant-agent
- sprint-20-project-selection-behavior-fix (created in wrong location)

All need migration to `mvp-oct-01/00-sprints/`