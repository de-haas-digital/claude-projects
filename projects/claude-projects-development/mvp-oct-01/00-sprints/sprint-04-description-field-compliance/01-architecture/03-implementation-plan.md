# Implementation Plan for Description Field Compliance

## Overview
Update 15 subagent descriptions across 3 batches with validation after each batch.

## Batch Structure
Following the (n+4)/5 formula: 15 agents = 3 batches of 5 agents each

## Batch 1: Proactive Agents
**Priority:** HIGH - These benefit most from proactive triggers

### Agents to Update:
1. **test-runner**
   - Add "Use PROACTIVELY" trigger
   - Reduce from 48 to 19 words

2. **validation-specialist** (claude-projects-validation-specialist)
   - Add "Use PROACTIVELY" trigger
   - Reduce from 74 to 18 words

3. **documentation-generator** (claude-projects-documentation-generator)
   - Add "Use PROACTIVELY" trigger
   - Reduce from 66 to 16 words

4. **deep-research-question-refiner**
   - Add "Use FIRST" trigger
   - Reduce from 58 to 19 words

5. **subagent-builder**
   - Add "Use PROACTIVELY" trigger
   - Reduce from 52 to 17 words

### Validation:
- Run validation-specialist on each updated agent
- Verify agents still function correctly

## Batch 2: Deep-Research Workflow
**Priority:** MEDIUM - Core research workflow

### Agents to Update:
1. **deep-research-sprint-planner**
   - Reduce from 67 to 18 words
   - Focus on WHEN to use

2. **deep-research-planner**
   - Reduce from 73 to 18 words
   - Clarify trigger conditions

3. **deep-research-executor**
   - Reduce from 57 to 17 words
   - Emphasize parallel execution

4. **deep-research-parallel-validator**
   - Reduce from 52 to 15 words
   - Highlight parallel capability

5. **deep-research-fact-checker**
   - Reduce from 52 to 17 words
   - Differentiate from parallel-validator

### Validation:
- Test deep-research workflow end-to-end
- Ensure descriptions maintain clarity

## Batch 3: Support Agents
**Priority:** LOW - Supporting functions

### Agents to Update:
1. **deep-research-citation-manager**
   - Reduce from 78 to 17 words
   - Focus on organization role

2. **deep-research-knowledge-builder**
   - Reduce from 68 to 19 words
   - Emphasize knowledge structure

3. **deep-research-synthesizer**
   - Reduce from 62 to 16 words
   - Highlight synthesis purpose

4. **claude-projects-hook-manager**
   - Reduce from 94 to 19 words
   - Remove sprint details

5. **hook-manager** (if different from above)
   - Check if duplicate
   - Update or remove

### Validation:
- Verify all agents load correctly
- Run comprehensive test suite

## Implementation Steps

### For Each Batch:
1. **Backup current descriptions**
   ```bash
   cp .claude/agents/{agent}.md .claude/agents/{agent}.md.backup
   ```

2. **Update description field**
   - Use Edit tool to replace description
   - Maintain exact YAML format

3. **Validate immediately**
   - Run validation-specialist
   - Check for syntax errors
   - Verify agent loads

4. **Test functionality**
   - Execute simple test case
   - Verify expected behavior

5. **Document changes**
   - Log old vs new description
   - Note any issues found

## Success Metrics
- All descriptions under 30 words
- Proactive triggers added where appropriate
- All agents pass validation
- Framework continues to function normally

## Rollback Plan
If issues occur:
1. Restore from backup files
2. Identify problem pattern
3. Adjust approach
4. Re-attempt with fixes

## Timeline
- Batch 1: 15 minutes
- Batch 2: 15 minutes
- Batch 3: 15 minutes
- Final validation: 10 minutes
- Total: ~1 hour