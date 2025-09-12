# Deep Research: Optimal Agentic AI Web Search Solution

## Executive Summary

This document presents the optimal architecture for an agentic AI web search solution that leverages Claude Code's orchestrator-worker pattern with hierarchical Obsidian knowledge management. The solution addresses multi-dimensional research planning, parallel execution, progressive knowledge expansion, professional citation management, and systematic fact-checking.

## Architecture Overview

### Three-Layer Architecture

```
┌─────────────────────────────────────────────────┐
│  Layer 1: Orchestration (Output-Style)          │
│  deep-research orchestrator                     │
└────────────────┬────────────────────────────────┘
                 │
┌────────────────┴────────────────────────────────┐
│  Layer 2: Specialized Subagents                 │
│  ┌──────────────┐ ┌──────────────┐             │
│  │research-     │ │web-searcher  │             │
│  │planner       │ │(parallel x5) │             │
│  └──────────────┘ └──────────────┘             │
│  ┌──────────────┐ ┌──────────────┐             │
│  │fact-checker  │ │citation-     │             │
│  │              │ │manager       │             │
│  └──────────────┘ └──────────────┘             │
│  ┌──────────────┐ ┌──────────────┐             │
│  │knowledge-    │ │summary-      │             │
│  │manager       │ │synthesizer   │             │
│  └──────────────┘ └──────────────┘             │
└────────────────┬────────────────────────────────┘
                 │
┌────────────────┴────────────────────────────────┐
│  Layer 3: Persistent Knowledge (Obsidian)       │
│  Hierarchical linked knowledge base             │
└─────────────────────────────────────────────────┘
```

## Core Components

### 1. Deep-Research Output-Style (Orchestrator)

**File**: `.claude/output-styles/deep-research.md`

**Key Responsibilities:**
- Decompose research questions into multi-dimensional perspectives
- Spawn and coordinate specialized subagents in parallel batches
- Aggregate and synthesize results from subagents
- Maintain research workflow state across 5 phases
- Enforce quality gates between phases

**5-Phase Workflow:**
1. **ANALYZE**: Improve initial question, identify dimensions
2. **PLAN**: Create parallel search strategies per dimension
3. **SEARCH**: Execute parallel searches with citations
4. **VALIDATE**: Fact-check claims and verify sources
5. **SYNTHESIZE**: Build knowledge graph and summary

### 2. Specialized Subagents

#### 2.1 Research-Planner
- **Purpose**: Decompose questions into searchable dimensions
- **Input**: Original research question
- **Output**: Multi-dimensional research plan with specific queries
- **Tools**: mcp__sequential-thinking, Write

#### 2.2 Web-Searcher
- **Purpose**: Execute targeted searches with citation capture
- **Input**: Specific search dimension and query
- **Output**: Raw search results with full source attribution
- **Tools**: WebSearch, WebFetch, Write
- **Parallel Execution**: Up to 10 instances simultaneously

#### 2.3 Fact-Checker
- **Purpose**: Verify claims against multiple sources
- **Input**: Claims with initial citations
- **Output**: Confidence scores and contradiction flags
- **Tools**: WebSearch, WebFetch, Read

#### 2.4 Citation-Manager
- **Purpose**: Maintain bibliography and citation integrity
- **Input**: Raw search results and claims
- **Output**: Formatted citations with metadata
- **Format**: `[claim]^[source-id]` inline, full bibliography in sources.md

#### 2.5 Knowledge-Manager
- **Purpose**: Build and maintain knowledge graph
- **Input**: Validated claims and existing knowledge
- **Output**: Linked knowledge network with gap analysis
- **Features**: Progressive enrichment, cross-referencing

#### 2.6 Summary-Synthesizer
- **Purpose**: Generate coherent narrative from knowledge graph
- **Input**: Knowledge graph and key findings
- **Output**: Executive summary with citation trails
- **Tools**: Read, Write, mcp__obsidian__read_notes

### 3. Obsidian Knowledge Base Structure

```
projects/deep-research/{domain}/
├── 00-context/
│   ├── original-question.md      # Initial research question
│   ├── improved-question.md      # Enhanced question
│   └── dimensions.md             # Multi-dimensional breakdown
├── 01-plan/
│   ├── research-strategy.md      # Overall strategy
│   ├── dimension-1-plan.md       # Specific search plans
│   ├── dimension-2-plan.md
│   └── dimension-n-plan.md
├── 02-search/
│   ├── sources.md                # Central bibliography
│   ├── raw-results/
│   │   ├── search-1-results.md   # Raw search outputs
│   │   ├── search-2-results.md
│   │   └── search-n-results.md
│   └── citations.md              # Citation index
├── 03-validate/
│   ├── fact-checks.md            # Verification results
│   ├── confidence-scores.md      # Claim confidence
│   └── contradictions.md         # Flagged issues
├── 04-knowledge/
│   ├── knowledge-graph.md        # Main knowledge network
│   ├── concepts/                 # Individual concept pages
│   │   ├── concept-1.md
│   │   └── concept-n.md
│   ├── relationships.md          # Concept relationships
│   └── gaps.md                   # Identified knowledge gaps
└── 05-summary/
    ├── executive-summary.md       # Final narrative
    ├── key-findings.md           # Bullet-point findings
    └── further-research.md        # Suggested next steps
```

## Implementation Details

### Parallel Execution Strategy

```python
# Orchestrator spawns parallel searches - up to 10 concurrent
MAX_PARALLEL = 10  # Claude Code's maximum parallel Task execution limit

# For ≤10 dimensions: single batch execution
if len(dimensions) <= MAX_PARALLEL:
    parallel_tasks = [
        Task(subagent="web-searcher", 
             prompt=f"Search {dim} perspective on {question}",
             dimension=dim)
        for dim in dimensions
    ]
    results = await execute_parallel(parallel_tasks)
    
# For >10 dimensions: automatic queuing (most efficient)
else:
    # Don't specify parallelism level - let Claude Code manage queue
    # Maintains 10 concurrent tasks, starts new ones as slots free
    all_tasks = [
        Task(subagent="web-searcher",
             prompt=f"Search {dim} perspective on {question}", 
             dimension=dim)
        for dim in dimensions
    ]
    results = await execute_with_auto_queue(all_tasks)
```

### Citation Management Protocol

**Citation Format:**
```markdown
The system achieves 58% accuracy on benchmarks^[parallel-2025], 
outperforming competing solutions^[anthropic-2025].

## Sources
[parallel-2025]: Parallel.ai, "Enterprise Deep Research API", 2025, 
                 https://parallel.ai, confidence: 0.9
[anthropic-2025]: Anthropic, "Multi-Agent Research System", 2025,
                  https://anthropic.com/research, confidence: 0.95
```

### Fact-Checking Workflow

1. **Extract Claims**: Parse search results for factual statements
2. **Source Verification**: Check claim appears in original source
3. **Cross-Reference**: Search for corroborating/contradicting sources
4. **Confidence Scoring**: 
   - 1.0 = Multiple authoritative sources agree
   - 0.7-0.9 = Single authoritative source
   - 0.4-0.6 = Mixed or unclear sources
   - <0.4 = Contradictory or unreliable

### Progressive Knowledge Expansion

```markdown
## Session 1: Initial Research
- Created: [[KUKA Robotics]] concept
- Established: sustainability initiatives baseline

## Session 2: Expansion (loads Session 1)
- Enhanced: [[KUKA Robotics#Sustainability]]
- Added: [[Smart Factory Integration]]
- Linked: KUKA → Smart Factory relationship

## Session 3: Deep Dive (builds on 1+2)
- Detailed: [[KUKA LBR iiwa]] collaborative robot
- Connected: LBR iiwa → sustainability metrics
- Identified gap: Environmental impact data
```

## Quality Assurance

### Validation Gates

**Phase Transitions require:**
- ANALYZE → PLAN: Improved question approved
- PLAN → SEARCH: All dimensions have search strategies
- SEARCH → VALIDATE: All searches have citations
- VALIDATE → SYNTHESIZE: Confidence scores assigned
- SYNTHESIZE → COMPLETE: Knowledge graph validated

### Anti-Hallucination Measures

1. **Mandatory Citations**: No claim without source
2. **Confidence Scoring**: Transparent uncertainty
3. **Contradiction Flagging**: Highlight conflicts
4. **Source Verification**: Direct quote extraction
5. **Human Review Points**: Critical decisions flagged

## Performance Optimization

### Batching Strategy
- Maximum 10 parallel subagents (Claude Code limit)
- For ≤10 dimensions: Single parallel batch
- For >10 dimensions: Automatic queuing (10 concurrent, continuous replacement)
- Aggregation occurs as results complete

### Context Management
- Each subagent has isolated context (no pollution)
- Orchestrator maintains minimal state
- Knowledge base provides persistent memory

### Token Efficiency
- Subagents use focused prompts
- Results summarized before aggregation
- Knowledge graph uses references, not duplication

## Integration with Claude Code

### Hook Integration
```bash
# .claude/hooks/pre-search-validate.sh
if [[ "$DOMAIN" == "deep-research" ]]; then
    validate_research_plan
    check_citation_format
fi
```

### Command Support
```markdown
# .claude/commands/research.md
---
name: research
description: Initiate deep research on a topic
---
/research "Impact of quantum computing on cryptography"
```

## Success Metrics

- **Accuracy**: >50% factual accuracy (validated against benchmarks)
- **Coverage**: 3-5 dimensions per research question
- **Speed**: <10 minutes for standard research (vs 45 min single-agent)
- **Citations**: 100% of claims have sources
- **Confidence**: Average confidence >0.7

## Conclusion

This architecture provides a comprehensive solution for agentic AI web search that:
- Leverages Claude Code's orchestrator-worker pattern effectively
- Maintains strict citation and fact-checking standards
- Builds progressive, persistent knowledge in Obsidian
- Executes efficient parallel searches
- Provides transparent confidence and uncertainty metrics

The solution is immediately implementable within the Claude Code framework and addresses all specified requirements while respecting architectural constraints.