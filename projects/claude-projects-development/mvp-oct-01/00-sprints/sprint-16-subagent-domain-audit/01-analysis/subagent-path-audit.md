# Subagent Path Reference Audit

## Current State Analysis

### Path References Found

All subagents currently reference `.claude/` paths, which is correct for the distributed model. However, they need to be aware that:

1. They operate within domain-specific `.claude/` directories
2. They should not reference parent paths like `claude-projects/.claude/`
3. They need domain awareness metadata

### Subagents by Domain

#### Claude Projects Domain (Builder)
1. **claude-projects-subagent-builder.md**
   - Purpose: Creates and maintains subagents
   - Path references: Uses `.claude/agents/` correctly
   - Domain awareness: Needs metadata addition

2. **claude-projects-validation-specialist.md**
   - Purpose: Validates architectures and components
   - Path references: References `.claude/` paths
   - Domain awareness: Needs metadata addition

3. **claude-projects-test-runner.md**
   - Path references: `.claude/agents/*.md`, `.claude/output-styles/*.md`
   - Domain awareness: Needs metadata addition

4. **claude-projects-documentation-generator.md**
   - Purpose: Generates comprehensive documentation
   - Path references: Uses relative `.claude/` paths
   - Domain awareness: Needs metadata addition

5. **claude-projects-hook-manager.md**
   - Path references: Heavy use of `.claude/hooks/`, `.claude/settings.json`
   - Domain awareness: Needs metadata addition
   - Special consideration: Updates MANIFEST files

#### Deep Research Domain
1. **deep-research-question-refiner.md**
   - Purpose: Refines research questions
   - Domain awareness: Needs metadata addition

2. **deep-research-sprint-planner.md**
   - Purpose: Plans research sprints
   - Domain awareness: Needs metadata addition

3. **deep-research-planner.md**
   - Purpose: Designs search strategies
   - Domain awareness: Needs metadata addition

4. **deep-research-executor.md**
   - Purpose: Executes web searches
   - Domain awareness: Needs metadata addition

5. **deep-research-fact-checker.md**
   - Purpose: Deep fact-checking
   - Domain awareness: Needs metadata addition

6. **deep-research-parallel-validator.md**
   - Purpose: Validates claims in parallel
   - Domain awareness: Needs metadata addition

7. **deep-research-citation-manager.md**
   - Purpose: Manages research citations
   - Domain awareness: Needs metadata addition

8. **deep-research-synthesizer.md**
   - Purpose: Synthesizes research into insights
   - Domain awareness: Needs metadata addition

9. **deep-research-knowledge-builder.md**
   - Purpose: Builds knowledge graphs
   - Domain awareness: Needs metadata addition

## Required Updates

### 1. Add Domain Metadata
Each subagent needs a domain field in its frontmatter:
```yaml
domain: claude-projects  # or deep-research
distribution: domain-specific  # or universal
```

### 2. Path Reference Guidelines
Ensure all subagents:
- Use relative `.claude/` paths (already correct)
- Never reference parent `../` paths
- Understand they operate within distributed contexts

### 3. MANIFEST Alignment
Verify each subagent is correctly listed in:
- `/MANIFEST.md` - Overall distribution strategy
- `.claude/agents/MANIFEST.md` - If created

### 4. Universal vs Domain-Specific
Identify which subagents should be:
- **Domain-specific**: Only distributed to their domain
- **Universal**: Distributed to all domains (none currently identified)

## Next Steps

1. Create update templates for each domain
2. Apply updates in parallel batches
3. Validate each subagent post-update
4. Update distribution manifests