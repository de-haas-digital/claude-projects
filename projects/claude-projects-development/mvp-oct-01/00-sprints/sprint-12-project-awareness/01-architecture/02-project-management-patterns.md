# Project Management Patterns

## Overview

Standard patterns for output-styles to manage projects within their domain workspace.

## Core Patterns

### Pattern 1: Project Guard

Ensure all operations target a valid project:

```xml
<project_guard>
Before any project operation:
1. Check if PROJECT_CONTEXT is set
2. Validate project exists and is accessible
3. Verify project structure is valid
4. Proceed or prompt for project selection
</project_guard>
```

### Pattern 2: Project Router

Route operations to correct project subdirectory:

```xml
<project_router>
# Instead of:
Write("01-plan/questions.md")

# Use:
Write("$PROJECT_CONTEXT/01-plan/questions.md")

# Or with validation:
if project_exists("$PROJECT_CONTEXT"):
    Write("$PROJECT_CONTEXT/01-plan/questions.md")
else:
    prompt_project_creation()
</project_router>
```

### Pattern 3: Project Creator

Standardized project initialization:

```xml
<project_creator>
def create_project(name, domain):
    # Create standard structure
    mkdir -p {name}/{00-pm,00-sprints,99-research}

    # Initialize project charter
    Write("{name}/00-pm/02-charter.md", template)

    # Set as current context
    PROJECT_CONTEXT = name
</project_creator>
```

## TodoWrite Integration

### Project-Aware Todos

Todos should include project context:

```python
TodoWrite([{
    "content": f"Research {topic} for project {PROJECT}",
    "status": "pending",
    "activeForm": f"Researching {topic} in {PROJECT}",
    "project": PROJECT_CONTEXT  # Extended field
}])
```

### Cross-Project Todo Management

```xml
<multi_project_todos>
# List todos across all projects
for project in projects:
    todos = load_todos(project)
    display_with_context(todos, project)

# Filter by current project
current_todos = filter(todos, project=PROJECT_CONTEXT)
</multi_project_todos>
```

## Subagent Communication

### Passing Project Context

```python
# Standard pattern for subagent invocation
Task(
    subagent_type="deep-research-executor",
    prompt=f"""
    Working in domain: {DOMAIN}
    Target project: {PROJECT_CONTEXT}

    Task: Execute searches for {topic}
    Output to: {PROJECT_CONTEXT}/02-search/results/
    """
)
```

### Context Inheritance

```xml
<context_inheritance>
Parent output-style sets:
- DOMAIN_CONTEXT
- PROJECT_CONTEXT

Subagents inherit and use:
- Read from: $PROJECT_CONTEXT/...
- Write to: $PROJECT_CONTEXT/...
- Never escape project boundary
</context_inheritance>
```

## File Operations

### Safe Path Construction

```python
# Always use path joining, not string concatenation
import os

def project_path(relative_path):
    """Construct safe project-relative path"""
    if not PROJECT_CONTEXT:
        raise ValueError("No project context set")

    # Prevent path traversal
    if ".." in relative_path:
        raise ValueError("Path traversal not allowed")

    return os.path.join(
        "projects",
        DOMAIN,
        PROJECT_CONTEXT,
        relative_path
    )

# Usage
file_path = project_path("01-plan/research.md")
Write(file_path, content)
```

### Bulk Operations

```python
# Operating on multiple files within project
def process_project_files(pattern):
    base_path = f"projects/{DOMAIN}/{PROJECT_CONTEXT}"
    files = Glob(f"{base_path}/{pattern}")

    for file in files:
        # Process each file
        process(file)
```

## State Management

### Project State File

Each project maintains state:

```json
// projects/{DOMAIN}/{PROJECT}/.project-state.json
{
  "name": "kuka-sustainable-innovations",
  "domain": "deep-research",
  "created": "2025-01-10",
  "last_accessed": "2025-01-16",
  "status": "active",
  "current_phase": "02-search",
  "metadata": {
    "owner": "user",
    "tags": ["sustainability", "innovation"],
    "methodology": "deep-research-v2"
  }
}
```

### Session State

Output-style session tracking:

```json
// .claude/session-state.json
{
  "domain": "deep-research",
  "project": "kuka-sustainable-innovations",
  "started": "2025-01-16T10:00:00Z",
  "operations": [
    {
      "timestamp": "2025-01-16T10:01:00Z",
      "action": "research_plan_created",
      "files": ["01-plan/batch-1.json"]
    }
  ]
}
```

## Project Switching

### Explicit Switching

```python
def switch_project(new_project):
    # Save current project state
    save_state(PROJECT_CONTEXT)

    # Validate new project
    if not validate_project(new_project):
        return error("Invalid project")

    # Update context
    PROJECT_CONTEXT = new_project

    # Load new project state
    load_state(PROJECT_CONTEXT)

    # Notify user
    print(f"Switched to project: {new_project}")
```

### Implicit Detection

```python
def detect_project_from_command(user_input):
    # Check for project mentions
    if "in project" in user_input:
        project = extract_project_name(user_input)
        if project != PROJECT_CONTEXT:
            prompt_switch(project)
```

## Project Boundaries

### Enforcement Rules

1. **No Cross-Project Writes**: Never write to another project
2. **Explicit Cross-Project Reads**: Must be explicitly requested
3. **Project Isolation**: Each project is independent
4. **Shared Resources**: Only through 99-research consolidation

### Boundary Violations

```python
def check_boundary(operation, path):
    if operation == "write":
        if not path.startswith(f"projects/{DOMAIN}/{PROJECT_CONTEXT}"):
            raise BoundaryError("Cannot write outside project")

    if operation == "read":
        if path.startswith("projects/") and PROJECT_CONTEXT not in path:
            warn("Reading from different project")
```

## Project Lifecycle

### Creation Flow

```
1. User requests new project
2. Validate project name
3. Create directory structure
4. Initialize project state
5. Create charter template
6. Set as current context
7. Begin methodology workflow
```

### Archive Flow

```
1. User requests archive
2. Save final state
3. Create archive summary
4. Move to archives/
5. Clear from active projects
6. Update domain index
```

### Deletion Flow

```
1. User confirms deletion
2. Create backup
3. Remove project directory
4. Clear from indices
5. Update session state
```

## Error Recovery

### Missing Project

```python
def handle_missing_project():
    print(f"Project '{PROJECT_CONTEXT}' not found")

    options = [
        "1. Create this project",
        "2. Select different project",
        "3. Work without project context"
    ]

    choice = prompt_user(options)
    handle_choice(choice)
```

### Corrupted State

```python
def recover_project_state(project):
    if not validate_state(project):
        print("Project state corrupted, rebuilding...")

        # Rebuild from directory structure
        state = infer_state_from_structure(project)

        # Save recovered state
        save_state(state)

        print("State recovered")
```

## Performance Optimization

### Caching Strategy

```python
PROJECT_CACHE = {}

def get_project_info(project):
    if project not in PROJECT_CACHE:
        PROJECT_CACHE[project] = load_project(project)

    # Refresh if stale (> 5 minutes)
    if is_stale(PROJECT_CACHE[project]):
        PROJECT_CACHE[project] = load_project(project)

    return PROJECT_CACHE[project]
```

### Lazy Loading

```python
def project_operation():
    # Don't load everything upfront
    # Load only what's needed

    if needs_structure():
        load_structure()

    if needs_state():
        load_state()

    if needs_history():
        load_history()
```

## Testing Patterns

### Mock Projects

```python
def create_test_project():
    return {
        "name": "test-project",
        "structure": create_mock_structure(),
        "state": create_mock_state()
    }
```

### Validation Tests

```python
def test_project_operations():
    # Test creation
    project = create_project("test")
    assert exists(project)

    # Test switching
    switch_project("test")
    assert PROJECT_CONTEXT == "test"

    # Test boundaries
    try:
        write_outside_project()
        assert False, "Should have failed"
    except BoundaryError:
        pass
```