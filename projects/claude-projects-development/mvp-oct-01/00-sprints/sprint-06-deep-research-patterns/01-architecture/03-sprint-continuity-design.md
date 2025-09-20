# Sprint Continuity Design

## Core Challenge
Progressive research requires sprints to build on each other, but current architecture treats each sprint as isolated.

## State Management Solution

### 1. Research Program State File
**Location**: `00-pm/research-program.json`

```json
{
  "metadata": {
    "created": "2025-01-15T00:00:00Z",
    "last_updated": "2025-01-15T18:00:00Z",
    "mode": "progressive",
    "domain": "kuka-sustainability-innovations",
    "original_question": "..."
  },
  "program": {
    "total_sprints": 7,
    "current_sprint": 1,
    "status": "in_progress",
    "estimated_completion": "2025-01-29T00:00:00Z"
  },
  "sprints": {
    "sprint-01": {
      "number": 1,
      "slug": "strategic-foundation",
      "focus": "KUKA's strategic position and market context",
      "status": "completed",
      "started": "2025-01-15T00:00:00Z",
      "completed": "2025-01-15T18:00:00Z",
      "artifacts": {
        "searches": 15,
        "validations": 8,
        "synthesis": "01-plan/synthesis.md"
      },
      "key_findings": [
        "KUKA's 'Making Automation Easier' strategy",
        "2050 carbon-neutral commitment",
        "Market position behind ABB/Fanuc"
      ],
      "knowledge_nodes_added": 127
    },
    "sprint-02": {
      "number": 2,
      "slug": "technical-innovation",
      "focus": "Technical capabilities and innovation landscape",
      "status": "pending",
      "dependencies": ["sprint-01"],
      "planned_searches": 15,
      "knowledge_gaps_to_address": [
        "R&D pipeline details",
        "Patent portfolio analysis",
        "Digital twin capabilities"
      ]
    },
    "sprint-03": {
      "number": 3,
      "slug": "sustainability-framework",
      "focus": "Environmental impact and circular economy",
      "status": "not_started",
      "dependencies": ["sprint-01", "sprint-02"]
    }
  },
  "knowledge_accumulation": {
    "total_nodes": 127,
    "validated_claims": 64,
    "confidence_scores": {
      "strategic": 0.85,
      "technical": 0.40,
      "sustainability": 0.60,
      "economic": 0.55,
      "implementation": 0.30
    },
    "graph_location": "99-research/knowledge-graph/",
    "citation_count": 47
  },
  "continuity_instructions": {
    "next_sprint": "sprint-02",
    "build_on": [
      "KUKA's digital transformation focus",
      "Identified sustainability commitments",
      "Market position insights"
    ],
    "avoid_redundancy": [
      "Corporate strategy (already covered)",
      "Basic market position (established)",
      "Published sustainability goals (documented)"
    ]
  }
}
```

### 2. Sprint Transition Mechanism

**At Sprint Completion:**
```python
# Pseudo-code for sprint completion
def complete_sprint(sprint_number):
    # Update research-program.json
    program = load_research_program()
    program.sprints[sprint_number].status = "completed"
    program.current_sprint += 1

    # Accumulate knowledge
    knowledge = extract_sprint_knowledge()
    program.knowledge_accumulation.update(knowledge)

    # Prepare continuity instructions
    program.continuity_instructions = {
        "next_sprint": f"sprint-{program.current_sprint:02d}",
        "build_on": identify_key_findings(),
        "avoid_redundancy": list_covered_topics()
    }

    save_research_program(program)
```

**At Sprint Initiation:**
```python
# Pseudo-code for sprint continuation
def continue_research():
    # Check for existing program
    if exists("00-pm/research-program.json"):
        program = load_research_program()

        if program.status == "in_progress":
            next_sprint = program.continuity_instructions.next_sprint
            context = {
                "previous_findings": program.accumulated_knowledge,
                "build_on": program.continuity_instructions.build_on,
                "avoid": program.continuity_instructions.avoid_redundancy
            }

            initialize_sprint(next_sprint, context)
    else:
        # No program exists, start fresh
        prompt_for_research_mode()
```

### 3. Knowledge Reference System

**Cross-Sprint Knowledge References:**
```yaml
reference_structure:
  sprint_01_findings:
    location: "00-sprints/sprint-01/99-artifacts/synthesis.md"
    key_nodes: ["strategy", "market_position", "sustainability_commitment"]

  sprint_02_findings:
    location: "00-sprints/sprint-02/99-artifacts/synthesis.md"
    key_nodes: ["technical_capabilities", "innovation_pipeline"]
    references_sprint_01: ["builds_on_strategy", "extends_market_analysis"]

  accumulated_knowledge:
    graph: "99-research/knowledge-graph/nodes.json"
    validations: "99-research/validations/claims.json"
    citations: "99-research/citations/bibliography.json"
```

### 4. Output-Style Integration

**Modified deep-research output-style:**
```markdown
## Research Mode Detection

<check_for_existing_program>
if exists("00-pm/research-program.json"):
    program = load_program()
    if program.mode == "progressive" and program.status == "in_progress":
        show_continuation_prompt()
    else:
        show_mode_selection()
else:
    show_mode_selection()
</check_for_existing_program>

## Continuation Prompt
"I found an in-progress progressive research program:
- Current: Sprint {current}/{total} - {focus}
- Previous sprint completed: {date}
- Knowledge accumulated: {nodes} nodes, {claims} validated claims

Would you like to:
[1] Continue with Sprint {next} - {next_focus}
[2] Review progress and accumulated knowledge
[3] Start a different research task"

## Mode Selection (if no program)
"How would you like me to approach this research?

[1] DIRECT RESEARCH - Get comprehensive answers today (2-4 hours)
    Best for: Specific questions needing immediate answers

[2] PROGRESSIVE RESEARCH - Build systematic knowledge (days/weeks)
    Best for: Domain exploration, comprehensive understanding"
```

### 5. Sprint Boundary Enforcement

**Prevent Scope Creep:**
```yaml
enforcement_rules:
  - Each sprint has defined focus area
  - Searches must align with sprint focus
  - Out-of-scope findings → noted for future sprints
  - Maximum 20 searches per sprint
  - Sprint completion triggers accumulation

boundary_checks:
  at_search_planning:
    - Verify alignment with sprint focus
    - Check for redundancy with previous sprints

  at_validation:
    - Prioritize sprint-relevant claims
    - Defer tangential validations

  at_synthesis:
    - Focus on sprint objectives
    - Note future research directions
```

## Implementation Steps

### Phase 1: State Infrastructure
1. Create research-program.json schema
2. Add program detection to output-style
3. Implement basic continuation prompt

### Phase 2: Continuity Logic
4. Build sprint-continuator agent
5. Add knowledge accumulation mechanism
6. Implement reference system

### Phase 3: Enhanced Features
7. Add progress visualization
8. Implement scope enforcement
9. Create recovery mechanisms

## Success Metrics

- Sprint 2 successfully continues from Sprint 1
- No redundant searches across sprints
- Knowledge properly accumulates
- Clear progress tracking
- Scope boundaries maintained