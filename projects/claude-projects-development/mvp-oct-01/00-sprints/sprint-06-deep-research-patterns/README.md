# Sprint 06: Deep-Research Pattern Architecture Fix

## Problem Statement
The deep-research system conflates two distinct research patterns (direct vs progressive), causing architectural confusion and lack of sprint continuity for multi-sprint research programs.

## Sprint Goals
1. Separate direct research (single sprint) from progressive research (multi-sprint)
2. Implement sprint continuity mechanism for progressive research
3. Fix agent responsibilities and create new specialized agents
4. Enable proper knowledge accumulation across sprints

## Discovered Issues
- `deep-research-question-refiner` creates 7-sprint programs instead of refining questions
- No mechanism for Sprint N+1 to continue from Sprint N
- No state management for progressive research programs
- Knowledge doesn't accumulate properly across sprints

## Deliverables
- Architectural analysis and pattern separation design
- Agent modification specifications
- Sprint continuity implementation
- Research program state management system
- Updated deep-research output-style with mode selection

## Success Criteria
- Users can choose between direct (hours) and progressive (days/weeks) research
- Progressive research maintains state across sprints
- Each sprint builds on previous knowledge
- Clear architectural separation between patterns