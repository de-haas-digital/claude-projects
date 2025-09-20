# Deep-Research Agent Updates Design

## Update Strategy
Update all deep-research agents to work with sprint-based structure exclusively.

## Agent-Specific Changes

### 1. deep-research-question-refiner
**Current**: Creates refined questions at project level
**Updated**:
- Creates initial project structure with 00-pm/ and 00-sprints/
- Generates project charter in 00-pm/
- Creates first sprint with refined questions
- Path: `00-sprints/sprint-01-{topic}/01-plan/refined-questions.md`

### 2. deep-research-sprint-planner
**Current**: Plans sprints but doesn't create structure
**Updated**:
- Creates sprint directories with full structure
- Generates sprint README and .ceremony-state.json
- Creates all phase subdirectories (01-plan through 04-synthesize)
- Manages sprint numbering and naming

### 3. deep-research-planner
**Current**: Creates search batches at project level
**Updated**:
- Works within active sprint directory
- Input: `00-sprints/sprint-{N}/01-plan/refined-questions.md`
- Output: `00-sprints/sprint-{N}/01-plan/search-batch.json`
- Sprint context awareness

### 4. deep-research-executor
**Current**: Outputs to project-level 02-search/
**Updated**:
- Outputs to sprint-specific directory
- Path: `00-sprints/sprint-{N}/02-search/results/`
- Checks 99-research/ knowledge graph before searching
- Tags results with sprint metadata

### 5. deep-research-parallel-validator
**Current**: Reads from project-level directories
**Updated**:
- Works within sprint context
- Input: `00-sprints/sprint-{N}/03-validate/claims/`
- Output: `00-sprints/sprint-{N}/03-validate/fact-checks/`
- Sprint-scoped validation

### 6. deep-research-knowledge-builder
**Current**: Builds from project-level search results
**Updated**:
- Reads from sprint directories
- Input: `00-sprints/sprint-{N}/02-search/results/`
- Output: `99-research/knowledge-graph/`
- Incremental building across sprints
- Sprint tagging for all nodes

### 7. deep-research-synthesizer
**Current**: Generates to 04-sprints/ directory
**Updated**:
- Generates within sprint directory
- Output: `00-sprints/sprint-{N}/04-synthesize/`
- Creates executive-summary.md and synthesis.md
- Links to research questions and validation reports

## Common Updates Across All Agents

### Directory Creation
```python
# Each agent ensures proper structure
project_root = f"projects/deep-research/{project_name}"
sprint_dir = f"{project_root}/00-sprints/sprint-{sprint_id}"

# Create required directories
- {project_root}/00-pm/
- {project_root}/00-sprints/
- {sprint_dir}/01-plan/
- {sprint_dir}/02-search/results/
- {sprint_dir}/03-validate/{claims,fact-checks,citations}/
- {sprint_dir}/04-synthesize/
- {sprint_dir}/99-artifacts/
- {project_root}/99-research/knowledge-graph/
```

### Sprint Context Detection
```python
# Detect active sprint from path or parameter
if "00-sprints/sprint-" in current_path:
    sprint_id = extract_sprint_id(current_path)
else:
    sprint_id = get_latest_sprint() or create_new_sprint()
```

### Path Resolution
```python
# Old pattern (remove):
plan_dir = f"{project_root}/01-plan"

# New pattern (use):
plan_dir = f"{project_root}/00-sprints/{sprint_id}/01-plan"
```

## Update Priority

1. **Critical** (Sprint creators):
   - deep-research-question-refiner (creates project)
   - deep-research-sprint-planner (creates sprints)

2. **High** (Core workflow):
   - deep-research-planner
   - deep-research-executor
   - deep-research-synthesizer

3. **Medium** (Supporting):
   - deep-research-parallel-validator
   - deep-research-knowledge-builder

## Testing Requirements
- Verify directory creation
- Test sprint context detection
- Validate path resolution
- Ensure knowledge graph integration
- Check sprint metadata tagging