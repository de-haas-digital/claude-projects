# Subagent Description Audit Report

## Summary
Total subagents audited: 15
Compliance status: **NEEDS IMPROVEMENT**

## Key Findings

### Missing Best Practices
1. **No proactive trigger phrases** - None of the descriptions include "use proactively" or "MUST BE USED"
2. **Too verbose** - Most descriptions are 3-4 lines long, making them hard to scan
3. **Technical focus over action** - Descriptions focus on technical details rather than when to use
4. **Missing expertise context** - Don't clearly state the domain expertise

### Current Descriptions Analysis

#### deep-research Domain (8 agents)
All descriptions follow similar pattern:
- Start with technical capability
- List requirements in detail
- Describe process steps
- End with deliverables

**Issues:**
- Too long (50-80 words each)
- Focus on HOW rather than WHEN
- No proactive triggers
- Technical jargon heavy

#### claude-projects Domain (3 agents)
- claude-projects-hook-manager
- validation-specialist
- documentation-generator

**Issues:**
- Extremely verbose (hook-manager is 90+ words)
- Buried trigger conditions
- No clear action orientation

#### Other Agents (4 agents)
- test-runner
- subagent-builder
- hook-manager (duplicate?)

**Issues:**
- Inconsistent format
- Missing proactive language
- Unclear specialization

## Specific Problems by Agent

### 1. deep-research-citation-manager
**Current:** "Sprint-aware citation management with incremental building..."
**Problems:**
- 78 words long
- Technical implementation details
- No trigger phrase
- Unclear when to invoke

### 2. deep-research-fact-checker
**Current:** "Validate claims through cross-reference..."
**Problems:**
- Process-focused not action-focused
- Missing proactive trigger
- 52 words

### 3. deep-research-planner
**Current:** "Create sprint-aware multi-dimensional search strategies..."
**Problems:**
- Jargon-heavy
- No clear invocation trigger
- 73 words

### 4. test-runner
**Current:** "Executes comprehensive testing for claude-projects workflows..."
**Problems:**
- Should have "use proactively"
- Too detailed on methodology
- 48 words

### 5. claude-projects-hook-manager
**Current:** "Creates and maintains methodology enforcement hooks..."
**Problems:**
- Longest description (94 words!)
- Sprint details unnecessary
- No proactive language

## Recommendations

### Format Template
```
[ACTION] [EXPERTISE]. Use [TRIGGER] for [SCENARIOS]. [UNIQUE VALUE].
```

### Length Guidelines
- **Target:** 15-25 words
- **Maximum:** 30 words
- **Structure:** 2-3 sentences max

### Required Elements
1. Clear action verb to start
2. Domain expertise statement
3. Proactive trigger phrase (where applicable)
4. Specific use scenarios
5. Unique value proposition

### Priority Updates
1. **High Priority** (use proactively needed):
   - test-runner
   - validation-specialist
   - documentation-generator

2. **Medium Priority** (clarity needed):
   - All deep-research agents
   - subagent-builder

3. **Low Priority** (minor improvements):
   - hook-manager variants

## Next Steps
1. Design new descriptions following template
2. Group by similar patterns for batch updates
3. Implement in 3 batches (5 agents per batch)
4. Validate each batch before proceeding