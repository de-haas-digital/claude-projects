# Deep Research Improvement Analysis

## Executive Summary

Based on Sprint 06's pattern analysis, we're implementing a focused simplification of the deep-research domain to address role confusion and improve research organization.

## Key Problems Identified

### 1. Agent Role Conflation
The `deep-research-question-refiner` is doing too much:
- **Current**: Creates elaborate multi-sprint programs
- **Intended**: Simply refine questions for searchability
- **Impact**: Users expecting quick answers get overwhelming programs

### 2. Research Organization Issues
- No clear separation between sprint-specific and project-wide research
- No dedicated location for final research deliverables
- Knowledge accumulation lacks clear structure

### 3. Missing Sprint Continuity
- Each sprint starts fresh without context
- No mechanism for progressive knowledge building
- Parent research folder doesn't connect to sprint research

## Proposed Solutions

### 1. Simplified Question Refiner
**Focus**: Pure question refinement
- Break complex questions into 5-10 searchable sub-questions
- Remove all sprint planning logic
- Clear, focused responsibility

### 2. Enhanced Sprint Structure
```
sprint-XX-{slug}/
├── 01-plan/            # Planning phase
├── 02-search/          # Search execution
├── 03-validate/        # Validation
├── 04-iterate/         # Iteration if needed
├── 05-reports/         # NEW: Final deliverables
└── 99-research/        # NEW: Sprint-specific knowledge
```

### 3. Parent-Sprint Research Linking
```
projects/{domain}/{project}/
├── 00-sprints/
│   └── sprint-01-initial/
│       └── 99-research/    # Sprint-specific knowledge
└── 99-research/
    └── index.md            # Links to sprint research folders
```

## Implementation Strategy

### Phase 1: Agent Simplification
1. Update `deep-research-question-refiner.md`
2. Ensure `deep-research-sprint-planner.md` handles all sprint logic
3. Clear separation of concerns

### Phase 2: Structure Enhancement
1. Update sprint creation to include `05-reports/` and `99-research/`
2. Implement parent research linking mechanism
3. Create migration guide for existing projects

### Phase 3: Documentation & Validation
1. Update workflow documentation
2. Test with sample projects
3. Ensure smooth transition path

## Benefits

### For Users
- Clearer expectations: refinement vs planning
- Better organized research outputs
- Easier navigation of research materials

### For Framework
- Single Responsibility Principle honored
- More maintainable agent structure
- Clearer architectural boundaries

## Backward Compatibility

- Existing projects continue to work
- Optional migration to new structure
- No breaking changes to core workflows

## Success Metrics

1. Question refiner under 150 lines (from current 200+)
2. Clear separation between refinement and planning
3. Sprint research properly isolated
4. Parent research effectively indexes sprint research
5. Final reports have dedicated location