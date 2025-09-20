# Context Detection Design

## Overview

Output-styles need to detect and manage project context when launched in domain workspaces. This document defines the detection patterns and decision logic.

## Context Hierarchy

```
$HOME/GitHub/claude-projects/
└── projects/
    └── {DOMAIN}/                    <- Claude Code launches here
        ├── .claude/                 <- Domain configuration
        └── {PROJECT-1}/             <- Target project
            ├── 00-pm/
            ├── 00-sprints/
            └── 99-research/
        └── {PROJECT-2}/             <- Alternative project
        └── {PROJECT-N}/             <- More projects
```

## Detection Algorithm

### Step 1: Identify Current Location

```bash
# Get current working directory
CURRENT_DIR=$(pwd)

# Extract domain from path
if [[ "$CURRENT_DIR" =~ projects/([^/]+) ]]; then
    DOMAIN="${BASH_REMATCH[1]}"
fi

# Check if we're in domain root or project
if [[ "$CURRENT_DIR" =~ projects/[^/]+/([^/]+) ]]; then
    PROJECT="${BASH_REMATCH[1]}"
else
    PROJECT=""  # In domain root
fi
```

### Step 2: Project Discovery

```bash
# If in domain root, discover projects
if [ -z "$PROJECT" ]; then
    # List all directories that look like projects
    PROJECTS=$(find . -maxdepth 1 -type d -name "[!.]*" |
               while read dir; do
                   # Verify it's a project (has 00-pm or 00-sprints)
                   if [ -d "$dir/00-pm" ] || [ -d "$dir/00-sprints" ]; then
                       basename "$dir"
                   fi
               done)
fi
```

### Step 3: Context Resolution

| Scenario | Detection | Action |
|----------|-----------|--------|
| In specific project | `pwd` contains project | Use current project |
| Domain root, 1 project | Single project found | Auto-select with confirmation |
| Domain root, N projects | Multiple projects found | Present selection menu |
| Domain root, 0 projects | No projects found | Guide project creation |

## Implementation Patterns

### Pattern 1: Early Detection (Recommended)

Output-styles detect context immediately upon activation:

```xml
<context_detection>
Working Directory: {pwd}
Domain: {detected_domain}
Available Projects: {list}
Selected Project: {chosen_project}
</context_detection>
```

### Pattern 2: Lazy Detection

Detect only when project context is needed:

```xml
<on_demand_detection>
# Triggered when user requests project operation
if project_needed:
    detect_and_select_project()
</on_demand_detection>
```

### Pattern 3: Hybrid Approach

Detect domain immediately, resolve project when needed:

```xml
<hybrid_detection>
# On activation
Domain: {auto_detect}

# On project operation
Project: {lazy_resolve}
</hybrid_detection>
```

## User Interaction Flows

### Flow 1: Auto-Selection

```
Output-style activated in projects/deep-research/
Found single project: kuka-sustainable-innovations
→ Using project: kuka-sustainable-innovations
```

### Flow 2: Manual Selection

```
Output-style activated in projects/deep-research/
Found multiple projects:
1. kuka-sustainable-innovations
2. climate-tech-analysis
3. renewable-energy-trends

Please select a project (1-3) or 'new' to create: _
```

### Flow 3: Project Creation

```
Output-style activated in projects/deep-research/
No projects found.

Would you like to create a new project? (yes/no): _
Project name: _
Creating project structure...
```

## Context Persistence

### Session Variables

Store selected project for session duration:

```bash
# Set in output-style
export CLAUDE_PROJECT_CONTEXT="deep-research/kuka-sustainable-innovations"

# Pass to subagents
Task(
    subagent_type="...",
    prompt="Work in project: $CLAUDE_PROJECT_CONTEXT ..."
)
```

### State File

For persistence across sessions:

```json
// .claude/session-state.json
{
  "last_project": "kuka-sustainable-innovations",
  "domain": "deep-research",
  "timestamp": "2025-01-16T10:00:00Z"
}
```

## Error Handling

### Invalid Project Structure

```
Warning: Directory 'old-notes' doesn't appear to be a valid project
(Missing required directories: 00-pm, 00-sprints)
```

### Permission Issues

```
Error: Cannot access project directory
Please check permissions for: {path}
```

### Ambiguous Context

```
Unable to determine project context.
Please navigate to a project directory or specify the target project.
```

## Performance Considerations

1. **Cache Results**: Don't re-scan on every operation
2. **Shallow Scanning**: Use `-maxdepth 1` for project discovery
3. **Early Exit**: Stop scanning once context is determined
4. **Async Detection**: For large workspaces, detect in background

## Migration Strategy

### Phase 1: Opt-In
- Add detection to new output-styles
- Existing styles continue without change

### Phase 2: Progressive Enhancement
- Add detection helpers to framework
- Encourage adoption in active styles

### Phase 3: Standard Practice
- All output-styles include detection
- Framework hooks assist with context

## Testing Requirements

1. **Unit Tests**: Detection algorithm correctness
2. **Integration Tests**: Full workflow validation
3. **Edge Cases**: Empty domains, nested projects, symlinks
4. **Performance Tests**: Large workspace handling

## Security Considerations

1. **Path Traversal**: Prevent navigation outside domain
2. **Injection**: Sanitize project names in commands
3. **Permissions**: Respect filesystem permissions
4. **Isolation**: Projects remain independent