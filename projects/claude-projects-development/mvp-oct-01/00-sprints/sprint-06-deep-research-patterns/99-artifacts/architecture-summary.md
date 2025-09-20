# Architecture Summary: Deep-Research Pattern Evolution

## The Discovery
What started as a "bug" (question-refiner creating 7-sprint programs) revealed a fundamental need for two distinct research patterns sharing a unified knowledge base.

## Final Architecture

### Two Output-Styles, One Knowledge Base

```
deep-research-direct/
├── Purpose: Answer complex questions in 2-4 hours
├── Workflow: Linear, single sprint
├── State: Ephemeral (but contributes to knowledge)
└── Output: Direct answers

deep-research-progressive/
├── Purpose: Build domain mastery over days/weeks
├── Workflow: Multi-sprint with continuity
├── State: Persistent (research-program.json)
└── Output: Comprehensive knowledge

99-research/knowledge-graph/  [SHARED]
├── Accumulates from both styles
├── No redundant research
└── Enables style transitions
```

## The Elegant Solution

### 1. Style Transitions
- **Direct → Progressive**: "Your research created a foundation. Go deeper?"
- **Progressive → Direct**: "Pause progressive for urgent answer"
- **Mixed Mode**: Alternate as needed, knowledge accumulates

### 2. The Backlog Innovation
The "accidentally" created 7-sprint program in refined-questions.md becomes:
- A progressive research backlog
- Automatic conversion opportunity
- No wasted planning

### 3. Shared Knowledge Benefits
- Every sprint contributes
- No redundant searches
- Flexible workflow
- Natural evolution from quick to deep

## Implementation Priority

### Phase 1: Core Separation (Day 1)
✓ Create two output-styles
✓ Fix question-refiner agent
✓ Basic mode selection

### Phase 2: Knowledge Sharing (Day 2)
✓ Unified knowledge graph structure
✓ Conversion mechanisms
✓ Backlog management

### Phase 3: Progressive Features (Day 3)
✓ Program architect agent
✓ Sprint continuator
✓ Knowledge accumulator

## Key Insights

1. **Output-styles are coordinators** - Solves subagent isolation
2. **Shared knowledge base** - Enables continuity
3. **The bug is a feature** - 7-sprint program becomes backlog
4. **User flexibility** - Start fast, go deep, pause, resume

## Success Metrics

- Direct research: 2-4 hour completion ✓
- Progressive research: Multi-sprint continuity ✓
- Knowledge accumulation: Shared graph ✓
- Style transitions: Seamless ✓
- User clarity: Explicit choice ✓

## Result

Instead of fixing a "broken" agent, we discovered a more powerful architecture that serves both immediate and long-term research needs through shared knowledge infrastructure.