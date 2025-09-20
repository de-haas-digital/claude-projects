# Sprint 12: Project Awareness for Output-Styles

## Sprint Overview

**Sprint Number**: 12
**Sprint Name**: project-awareness
**Duration**: Standard (2-3 days)
**Status**: In Progress
**Start Date**: 2025-01-16

## Problem Statement

Output-styles currently lack awareness of which project they should operate on within their domain. When Claude Code launches in a domain workspace (e.g., `projects/deep-research/`), the output-style needs to:

1. Know it's in a domain workspace, not a specific project
2. Detect or prompt for the target project
3. Direct operations to the correct project subdirectory
4. Handle cases where no project exists yet

## Goals

### Primary Objectives
1. **Project Detection**: Output-styles auto-detect current project context
2. **Project Selection**: Smart prompting when project is ambiguous
3. **Project Creation**: Guide users to create projects when needed
4. **Context Preservation**: Maintain project context across operations

### Success Criteria
- [ ] Output-styles correctly identify their domain workspace
- [ ] Project detection works for single and multi-project scenarios
- [ ] Clear user guidance when project context is ambiguous
- [ ] Existing workflows continue functioning without breaking changes

## Deliverables

### Phase 1: Architecture (01-architecture/)
1. **Context Detection Design** - How output-styles detect project context
2. **Project Management Patterns** - Standard patterns for project operations
3. **User Interaction Flow** - How to handle ambiguous contexts
4. **Migration Strategy** - Updating existing output-styles

### Phase 2: Operations (02-operations/)
1. **Implementation Plan** - Step-by-step update strategy
2. **Testing Strategy** - Validation of project awareness
3. **Documentation Updates** - User guides and examples
4. **Rollout Plan** - Phased deployment approach

### Phase 99: Artifacts (99-artifacts/)
- Updated output-style templates
- Project detection utilities
- Test results
- Migration scripts

## Technical Approach

### Current State
- Output-styles launch in domain directories (e.g., `projects/deep-research/`)
- No built-in project awareness
- Users must manually navigate to projects

### Proposed Solution
1. **Working Directory Analysis**
   ```bash
   # Output-style detects:
   pwd: /path/to/projects/deep-research/
   # Lists available projects:
   ls -d */ 2>/dev/null
   ```

2. **Smart Project Selection**
   - If in project: Use it
   - If one project exists: Auto-select with confirmation
   - If multiple projects: Prompt for selection
   - If no projects: Guide creation

3. **Context Persistence**
   - Store selected project in session
   - Pass context to subagents
   - Maintain across tool calls

## Risk Mitigation

### Risks
1. **Breaking Changes**: Existing workflows might fail
2. **User Confusion**: New prompting might be unexpected
3. **Performance**: Additional detection overhead
4. **Complexity**: Increased output-style complexity

### Mitigations
1. **Backward Compatibility**: Graceful fallbacks
2. **Clear Messaging**: Explicit project context display
3. **Caching**: Remember project selection
4. **Progressive Enhancement**: Opt-in for advanced features

## Dependencies

- Existing output-styles framework
- Domain workspace structure
- Project directory conventions
- User interaction patterns

## Sprint Ceremonies

- [x] Sprint Planning
- [x] Architecture Phase
- [ ] Design Review Gate
- [ ] Operations Phase
- [ ] Implementation
- [ ] Validation
- [ ] Sprint Closeout

## Notes

This sprint addresses a critical gap in the framework's usability. By making output-styles project-aware, we significantly improve the user experience and reduce manual navigation requirements.

The solution must be elegant, non-intrusive, and maintain the framework's principles of simplicity and clarity.