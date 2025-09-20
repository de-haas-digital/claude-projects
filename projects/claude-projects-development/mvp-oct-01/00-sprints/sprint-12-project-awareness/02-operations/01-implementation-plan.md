# Implementation Plan

## Overview

Step-by-step plan for implementing project awareness across output-styles.

## Implementation Stages

### Stage 1: Core Utilities (Day 1)

#### 1.1 Create Project Detection Module

```bash
# Location: .claude/utils/project-awareness.sh

#!/bin/bash
detect_project() {
    local current_dir=$(pwd)
    local domain=""
    local project=""

    # Extract domain and project from path
    if [[ "$current_dir" =~ projects/([^/]+)/([^/]+) ]]; then
        domain="${BASH_REMATCH[1]}"
        project="${BASH_REMATCH[2]}"
    elif [[ "$current_dir" =~ projects/([^/]+) ]]; then
        domain="${BASH_REMATCH[1]}"
    fi

    echo "{\"domain\": \"$domain\", \"project\": \"$project\"}"
}

list_projects() {
    find . -maxdepth 1 -type d \( -name "00-pm" -o -name "00-sprints" \) \
        -exec dirname {} \; | sort -u
}
```

#### 1.2 Create Selection Interface

```python
# Location: .claude/utils/project_selection.py

def select_project(projects):
    """Interactive project selection"""
    if len(projects) == 0:
        return create_project_prompt()
    elif len(projects) == 1:
        return auto_select_with_confirmation(projects[0])
    else:
        return multi_project_menu(projects)
```

### Stage 2: Pilot Implementation (Day 2)

#### 2.1 Update Deep-Research Output-Style

```markdown
# In .claude/output-styles/deep-research.md

## Project Awareness

<project_detection>
When I activate in the deep-research domain:
1. Detect current working directory
2. List available projects
3. Select or create project
4. Set PROJECT_CONTEXT for session
</project_detection>

## Updated Workflow

<research_workflow>
# First, ensure project context
project = detect_or_select_project()

# Then proceed with research
with project_context(project):
    - Plan research in {project}/01-plan/
    - Execute searches in {project}/02-search/
    - Validate in {project}/03-validate/
    - Iterate in {project}/04-iterate/
</research_workflow>
```

#### 2.2 Test Pilot Implementation

```python
# Test scenarios
def test_project_awareness():
    scenarios = [
        "no_projects",
        "single_project",
        "multiple_projects",
        "in_project_directory",
        "in_domain_root"
    ]

    for scenario in scenarios:
        setup_scenario(scenario)
        test_detection()
        test_selection()
        test_operations()
        verify_results()
```

### Stage 3: Critical Styles Update (Days 3-4)

#### 3.1 Update Priority Output-Styles

| Priority | Output-Style | Complexity | Timeline |
|----------|--------------|------------|----------|
| 1 | deep-research | High | Day 3 AM |
| 2 | claude-projects-builder | High | Day 3 PM |
| 3 | app-prototyping-rapid | Medium | Day 4 AM |

#### 3.2 Update Templates

Each output-style gets:
1. Project detection section
2. Context management rules
3. File operation updates
4. Subagent communication patterns

### Stage 4: Full Rollout (Days 5-7)

#### 4.1 Remaining Styles

- documentation-writer
- Custom user styles
- Experimental styles

#### 4.2 Framework Integration

Update framework components:
- CLAUDE.md with project awareness rules
- Hooks for project validation
- Commands for project management

## Code Changes

### Output-Style Template

```markdown
## Project Context Management

I maintain awareness of the current project context:

<context_initialization>
On activation:
1. Detect working directory structure
2. Identify domain from path
3. Discover available projects
4. Select or prompt for project
5. Set PROJECT_CONTEXT environment variable
</context_initialization>

<file_operations>
All file operations use project-relative paths:
- Read: projects/{DOMAIN}/{PROJECT}/path/to/file
- Write: projects/{DOMAIN}/{PROJECT}/path/to/file
- Glob: projects/{DOMAIN}/{PROJECT}/**/pattern
</file_operations>
```

### Subagent Integration

```python
# Pass project context to all subagents
Task(
    subagent_type="research-executor",
    prompt=f"""
    PROJECT_CONTEXT: {project}
    DOMAIN: {domain}
    WORKING_DIR: projects/{domain}/{project}/

    Execute task...
    """
)
```

### TodoWrite Enhancement

```python
# Add project field to todos
TodoWrite([{
    "content": "Task description",
    "status": "pending",
    "activeForm": "Performing task",
    "project": PROJECT_CONTEXT,  # NEW FIELD
    "path": f"projects/{DOMAIN}/{PROJECT}/"  # NEW FIELD
}])
```

## Testing Protocol

### Unit Tests

```python
# Test each component independently
def test_detection():
    assert detect_project("/projects/research/test") == "test"

def test_selection():
    projects = ["project1", "project2"]
    selected = select_project(projects)
    assert selected in projects

def test_path_construction():
    path = project_path("01-plan/file.md")
    assert "projects/" in path
    assert PROJECT in path
```

### Integration Tests

```python
# Test full workflows
def test_research_workflow():
    # Setup
    create_test_domain("deep-research")
    create_test_project("test-project")

    # Execute
    activate_output_style("deep-research")
    execute_research("test topic")

    # Verify
    assert_files_created_in_project()
    assert_todos_have_project_context()
    assert_subagents_received_context()
```

### User Acceptance Tests

```markdown
## Test Scenarios

1. **New User Experience**
   - Start with no projects
   - Guided through creation
   - Successfully completes task

2. **Existing User Migration**
   - Has existing projects
   - Prompted for selection
   - Work continues seamlessly

3. **Power User Workflow**
   - Multiple projects
   - Quick switching
   - Batch operations
```

## Deployment Steps

### Day 1: Foundation
```bash
1. Create utility modules
2. Test utilities independently
3. Document utility usage
4. Prepare pilot style
```

### Day 2: Pilot
```bash
1. Update deep-research style
2. Test all scenarios
3. Collect feedback
4. Fix issues
```

### Days 3-4: Critical Styles
```bash
1. Update high-priority styles
2. Run integration tests
3. Monitor for issues
4. Document patterns
```

### Days 5-7: Full Rollout
```bash
1. Update remaining styles
2. Update framework docs
3. Communication to users
4. Monitor and support
```

## Rollback Procedures

### Quick Rollback

```bash
# If issues detected
git stash               # Save current work
git checkout main       # Return to stable
git checkout -b hotfix  # Create fix branch
# Apply minimal fixes
git cherry-pick <fix>   # Apply specific fixes
```

### Feature Toggle

```python
# In each output-style
PROJECT_AWARENESS_ENABLED = True  # Toggle off if needed

if PROJECT_AWARENESS_ENABLED:
    use_project_context()
else:
    use_legacy_behavior()
```

## Success Criteria

### Technical Metrics
- [ ] All output-styles updated
- [ ] Tests passing (>95%)
- [ ] No performance regression
- [ ] Error rate <1%

### User Metrics
- [ ] Project selection time <5 seconds
- [ ] No increase in support tickets
- [ ] Positive feedback >80%
- [ ] Adoption rate >60% in week 1

### Quality Gates
- [ ] Code review completed
- [ ] Documentation updated
- [ ] Tests comprehensive
- [ ] Rollback tested

## Communication

### Internal Communication

```markdown
Subject: Project Awareness Implementation Starting

Team,

We're implementing project awareness across all output-styles.
This will improve user workflow and project organization.

Timeline: 7 days
Impact: All output-styles
Risk: Low (backward compatible)

Please test your workflows and report issues.
```

### User Communication

```markdown
## Enhancement: Project Awareness

Your output-styles now understand project context!

**Benefits:**
- Automatic project detection
- Smart file organization
- Better multi-project support

**What to expect:**
- May be prompted to select project
- Clearer project boundaries
- Improved workflow

No action required - fully backward compatible.
```

## Post-Implementation

### Week 1: Monitor
- Track error rates
- Collect feedback
- Quick fixes
- Documentation updates

### Week 2: Optimize
- Performance tuning
- UX improvements
- Additional features
- Training materials

### Week 3: Extend
- Project templates
- Cross-project features
- Advanced workflows
- Analytics