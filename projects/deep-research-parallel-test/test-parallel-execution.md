# Deep Research Parallel Execution Test

## Purpose
Test and demonstrate correct parallel execution of deep-research-executor agents

## Test Scenario
Create a small batch of 3 test searches to verify parallel execution

## Test Data Setup

### 1. Create Test Project Structure
```bash
mkdir -p projects/deep-research-parallel-test/{00-pm,01-plan,02-search/results,99-research}
```

### 2. Create Test Batch File
Create `projects/deep-research-parallel-test/01-plan/search-batch.json`:
```json
{
  "batch_id": "test-parallel-001",
  "tasks": [
    {
      "task_id": "001",
      "query": "sustainable energy innovations 2024",
      "priority": "high",
      "expected_sources": 5
    },
    {
      "task_id": "002",
      "query": "carbon capture technology breakthroughs",
      "priority": "high",
      "expected_sources": 5
    },
    {
      "task_id": "003",
      "query": "renewable energy storage solutions",
      "priority": "high",
      "expected_sources": 5
    }
  ]
}
```

## Correct Parallel Execution Pattern

### STEP 1: Send ALL Task calls in ONE message

```
# This is the CORRECT way - all tasks in a single message:

Task(
  subagent_type="deep-research-executor",
  prompt="Execute search task with task_id='001' from batch file at projects/deep-research-parallel-test/01-plan/search-batch.json"
)

Task(
  subagent_type="deep-research-executor",
  prompt="Execute search task with task_id='002' from batch file at projects/deep-research-parallel-test/01-plan/search-batch.json"
)

Task(
  subagent_type="deep-research-executor",
  prompt="Execute search task with task_id='003' from batch file at projects/deep-research-parallel-test/01-plan/search-batch.json"
)
```

### Expected Behavior
- All 3 agents start simultaneously
- Each processes its assigned task independently
- Results appear in parallel as each completes
- Total execution time ≈ time of slowest task (not sum of all tasks)

### Verification
Check that all 3 result files are created:
- `projects/deep-research-parallel-test/02-search/results/search-001.json`
- `projects/deep-research-parallel-test/02-search/results/search-002.json`
- `projects/deep-research-parallel-test/02-search/results/search-003.json`

## Common Mistakes to Avoid

### WRONG: Sequential Execution
```python
# This creates sequential execution - DO NOT DO THIS:
for task_id in ["001", "002", "003"]:
    Task(
        subagent_type="deep-research-executor",
        prompt=f"Execute search task {task_id}..."
    )
    # Each task waits for previous to complete
```

### WRONG: Separate Messages
```
# Sending tasks in separate messages - DO NOT DO THIS:
Message 1: Task(subagent_type="deep-research-executor", prompt="Execute 001...")
[Wait for response]
Message 2: Task(subagent_type="deep-research-executor", prompt="Execute 002...")
[Wait for response]
Message 3: Task(subagent_type="deep-research-executor", prompt="Execute 003...")
```

## Performance Comparison

| Execution Method | Time Complexity | Example (3 tasks @ 10s each) |
|-----------------|-----------------|------------------------------|
| Parallel (Correct) | O(max(t₁, t₂, ..., tₙ)) | ~10 seconds |
| Sequential (Wrong) | O(t₁ + t₂ + ... + tₙ) | ~30 seconds |

## Implementation Notes

1. **Batching**: For larger sets, batch into groups of 5 for stability
2. **Error Handling**: Each executor handles its own errors independently
3. **Result Aggregation**: Collect results after all executors complete
4. **Status Tracking**: Update project status after each batch

## Testing Instructions

To test parallel execution:

1. Create the test project structure and batch file as shown above
2. Execute the three Task calls in a SINGLE message
3. Observe that all three agents start simultaneously
4. Verify all result files are created
5. Check execution timing to confirm parallel processing

## Success Criteria

✅ All Task calls sent in ONE message
✅ Agents execute simultaneously
✅ Each agent processes exactly ONE task
✅ Results generated independently
✅ Total time ≈ slowest task (not sum)