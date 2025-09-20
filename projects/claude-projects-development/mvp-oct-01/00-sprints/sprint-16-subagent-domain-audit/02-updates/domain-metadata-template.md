# Domain Metadata Update Template

## Required Metadata for All Subagents

### Standard Frontmatter Addition

Each subagent needs these fields added to their YAML frontmatter:

```yaml
domain: [domain-name]           # claude-projects or deep-research
distribution: domain-specific   # all current agents are domain-specific
context: distributed           # operates in distributed .claude/ directory
version: 1.0                   # domain-aware version
```

## Update Batches

### Batch 1: Claude Projects Subagents (5 agents)
```yaml
domain: claude-projects
distribution: domain-specific
context: distributed
version: 1.0
```

Apply to:
1. claude-projects-documentation-generator.md
2. claude-projects-hook-manager.md
3. claude-projects-subagent-builder.md
4. claude-projects-test-runner.md
5. claude-projects-validation-specialist.md

### Batch 2: Deep Research Subagents (9 agents)
```yaml
domain: deep-research
distribution: domain-specific
context: distributed
version: 1.0
```

Apply to:
1. deep-research-citation-manager.md
2. deep-research-executor.md
3. deep-research-fact-checker.md
4. deep-research-knowledge-builder.md
5. deep-research-parallel-validator.md
6. deep-research-planner.md
7. deep-research-question-refiner.md
8. deep-research-sprint-planner.md
9. deep-research-synthesizer.md

## Implementation Notes

### Key Changes
1. **Add domain field**: Explicitly declares which domain owns this subagent
2. **Add distribution field**: Clarifies this agent is domain-specific (not universal)
3. **Add context field**: Indicates operation in distributed architecture
4. **Add version field**: Tracks domain-aware version

### Path Reference Updates
- All agents already use relative `.claude/` paths ✓
- No changes needed to path references
- Agents correctly assume local `.claude/` context

### Behavioral Implications
With domain metadata, subagents will:
- Know their operational domain context
- Understand they're in a distributed `.claude/` directory
- Be properly categorized for distribution
- Support future domain-aware features

## Validation Requirements
After updates, each subagent must:
1. Have complete domain metadata in frontmatter
2. Pass syntax validation (valid YAML)
3. Maintain existing functionality
4. Be validated by claude-projects-validation-specialist