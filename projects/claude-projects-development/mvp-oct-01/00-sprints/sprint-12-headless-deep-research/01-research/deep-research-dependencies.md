# Deep-Research Output-Style Dependencies Analysis

## Current Implementation Analysis

### Core Dependencies

1. **File System Operations**
   - Heavy reliance on project structure creation
   - Sprint directory management
   - Result file coordination between agents
   - ✅ **Headless Compatible**: Full file system access available

2. **Task Tool (Agent Orchestration)**
   - Parallel execution of deep-research-executor agents
   - Coordination through specialized subagents
   - File-based communication between agents
   - ✅ **Headless Compatible**: Task tool works in headless mode

3. **State Management**
   - `.ceremony-state.json` for workflow tracking
   - Sprint-based execution model
   - Progressive knowledge building across sprints
   - ✅ **Headless Compatible**: File-based state works anywhere

4. **TodoWrite Tool**
   - Progress tracking and task management
   - ⚠️ **Session-Specific**: Todo state doesn't persist in headless

### Message Bus Dependencies

**Current deep-research has ZERO message bus dependencies!**

The output-style is already designed for:
- File-based coordination
- Parallel agent execution
- Sprint-based workflow
- No direct agent-to-agent communication

### Key Observations

1. **Already Headless-Ready**: The deep-research output-style doesn't use message bus at all
2. **File-Based Design**: All coordination happens through files
3. **Stateless Agents**: Each agent execution is independent
4. **Sprint Persistence**: Results persist in sprint directories

## Headless Execution Challenges

### Challenge 1: Multi-Phase Workflow
- **Issue**: 4-phase workflow (PLAN→SEARCH→VALIDATE→ITERATE) requires continuity
- **Solution**: Each phase could be a separate headless call with state file

### Challenge 2: Progress Visibility
- **Issue**: No interactive updates in headless mode
- **Solution**: Write progress to status files, use `--verbose` flag

### Challenge 3: User Approval Gates
- **Issue**: Some workflows have approval gates between phases
- **Solution**: Split into multiple headless calls or auto-approve mode

### Challenge 4: Todo List State
- **Issue**: TodoWrite doesn't persist between headless calls
- **Solution**: Use file-based task tracking instead

## Headless Adaptation Requirements

### Minimal Changes Needed

1. **Entry Point Script**
   ```bash
   #!/bin/bash
   # deep-research-headless.sh
   cd /projects/deep-research
   claude -p "Research: $1" --output-format stream-json
   ```

2. **Phase Separation**
   ```bash
   # Phase 1: Planning
   claude -p "Phase 1 PLAN: $QUERY"

   # Phase 2: Search (after planning completes)
   claude -p "Phase 2 SEARCH: Execute batch from sprint-XX/01-plan/search-batch.json"

   # Phase 3: Validate
   claude -p "Phase 3 VALIDATE: Process results in sprint-XX/02-search/"

   # Phase 4: Iterate
   claude -p "Phase 4 ITERATE: Synthesize findings from sprint-XX/"
   ```

3. **State Continuity**
   - Use `.ceremony-state.json` to track progress
   - Each phase reads state and continues from last point
   - File system maintains all context between calls

### Enhanced Headless Mode

1. **Single-Call Execution**
   ```bash
   claude -p "Complete deep research on: $TOPIC" \
     --allowedTools Task WebSearch Read Write MultiEdit Glob \
     --output-format stream-json \
     --timeout 3600
   ```

2. **Batch Processing**
   ```bash
   # Process multiple research requests
   for topic in "${topics[@]}"; do
     claude -p "Deep research: $topic" > "results/$topic.json"
   done
   ```

3. **Pipeline Integration**
   ```bash
   # CI/CD pipeline
   generate_questions | \
     claude -p "Refine research questions" | \
     claude -p "Execute parallel searches" | \
     claude -p "Validate and synthesize"
   ```

## Conclusion

**The deep-research output-style is already headless-compatible!**

No message bus dependencies exist. The file-based, sprint-oriented design works perfectly with headless execution. Only minor adaptations needed for optimal headless usage.