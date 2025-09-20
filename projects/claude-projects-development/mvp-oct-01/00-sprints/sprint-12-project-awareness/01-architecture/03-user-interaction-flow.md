# User Interaction Flow Design

## Overview

Defines how output-styles interact with users when project context is ambiguous or requires selection.

## Interaction Principles

1. **Minimal Disruption**: Don't interrupt unless necessary
2. **Smart Defaults**: Make intelligent assumptions when safe
3. **Clear Communication**: Always show current context
4. **Graceful Recovery**: Handle errors without confusion
5. **Progressive Disclosure**: Show details only when needed

## Flow Scenarios

### Scenario 1: Clear Context

```
User: "Research sustainable innovations"
System: Working in project: kuka-sustainable-innovations
        Starting research workflow...
```

**No interaction needed** - Context is clear from working directory

### Scenario 2: Single Project Available

```
User: "Start new research sprint"
System: Found project: climate-tech-analysis
        → Using project: climate-tech-analysis

        Creating sprint in climate-tech-analysis/00-sprints/
        Sprint initialized successfully.
```

**Implicit confirmation** - Show selection but proceed

### Scenario 3: Multiple Projects

```
User: "Analyze search results"
System: Multiple projects found in deep-research:

        1. kuka-sustainable-innovations (last used: today)
        2. climate-tech-analysis (last used: 2 days ago)
        3. renewable-energy-trends (last used: 1 week ago)

        Select project (1-3) or 'list' for details: _
```

**Explicit selection required** - User must choose

### Scenario 4: No Projects

```
User: "Begin research on quantum computing"
System: No projects found in deep-research domain.

        Would you like to:
        1. Create new project "quantum-computing"
        2. Choose a different name
        3. Cancel operation

        Selection (1-3): _
```

**Guided creation** - Help user establish context

## Context Display Patterns

### Pattern 1: Status Line

Always visible context indicator:

```
[deep-research::kuka-sustainable-innovations] Research phase active
```

### Pattern 2: Contextual Headers

In responses and outputs:

```markdown
## Research Results
**Domain**: deep-research
**Project**: kuka-sustainable-innovations
**Phase**: 02-search

[Results content...]
```

### Pattern 3: Inline Mentions

Natural language integration:

```
I'm now searching for information about sustainable innovations
in the kuka-sustainable-innovations project. The results will
be saved to the project's search phase directory.
```

## Selection Interfaces

### Quick Select

For experienced users:

```
Projects: [1] kuka-sustainable ⭐ | [2] climate-tech | [3] renewable
Select: 1
```

### Detailed Select

For complex decisions:

```
Available Projects:

1. kuka-sustainable-innovations
   Status: Active (current sprint: 03)
   Last modified: 2 hours ago
   Size: 125 files, 2.3 MB
   Description: Research on KUKA's sustainability initiatives

2. climate-tech-analysis
   Status: Validation phase
   Last modified: 2 days ago
   Size: 89 files, 1.8 MB
   Description: Analysis of climate technology trends

Select project or 'info <number>' for more details: _
```

### Smart Suggestions

Based on context:

```
Based on your request "continue validation", these projects have
pending validation:

1. climate-tech-analysis (3 items to validate)
2. renewable-energy (1 item to validate)

Select project: _
```

## Input Parsing

### Natural Language Detection

```python
def parse_project_intent(user_input):
    patterns = [
        r"in (?:project )?([^\s]+)",           # "in project X"
        r"for the ([^\s]+) project",           # "for the X project"
        r"switch to ([^\s]+)",                 # "switch to X"
        r"using ([^\s]+)",                     # "using X"
    ]

    for pattern in patterns:
        match = re.search(pattern, user_input)
        if match:
            return match.group(1)

    return None
```

### Command Shortcuts

```
# Quick project commands
:p list          # List all projects
:p switch <name> # Switch to project
:p create <name> # Create new project
:p info          # Show current project details
```

## Error Messaging

### Clear Problem Statement

```
❌ Cannot proceed: No project selected

You're currently in the deep-research domain but haven't selected
a specific project. Please choose from the available projects or
create a new one.
```

### Actionable Solutions

```
⚠️ Project "old-research" appears corrupted

The project structure is missing required directories.
Would you like to:
1. Repair project structure (recommended)
2. Archive and recreate project
3. Select different project

Choice: _
```

### Helpful Context

```
ℹ️ Project "quantum-computing" doesn't exist yet

This would be your 4th project in the deep-research domain.
Project name follows pattern: topic-descriptor
(e.g., quantum-computing, fusion-energy, biotech-innovations)

Confirm creation? (yes/no): _
```

## Confirmation Patterns

### Implicit Confirmation

Low-risk operations proceed with notification:

```
→ Auto-selected project: kuka-sustainable-innovations
  (Use ':p switch' to change)
```

### Explicit Confirmation

High-impact operations require confirmation:

```
⚠️ This will archive project "old-research" (230 files)

Archive location: archives/deep-research/old-research-2025-01-16/
This action cannot be undone.

Proceed? (yes/no): _
```

### Smart Confirmation

Based on user history:

```python
def needs_confirmation(operation, user_history):
    if operation.risk_level == "low":
        return False

    if user_history.has_done(operation, times=5):
        return False  # Experienced user

    if operation.reversible:
        return False

    return True
```

## Response Formatting

### Success Messages

Clear and concise:

```
✓ Project selected: climate-tech-analysis
✓ Sprint created: sprint-04-validation
✓ Research plan initialized
```

### Progress Indicators

For long operations:

```
Scanning projects in deep-research domain...
[1/3] Checking kuka-sustainable-innovations... ✓
[2/3] Checking climate-tech-analysis... ✓
[3/3] Checking renewable-energy... ✓

3 active projects found.
```

### Status Summaries

After operations:

```
Project Status Update:
- Domain: deep-research
- Project: kuka-sustainable-innovations
- Current Phase: 02-search
- Active Sprints: 2
- Pending Tasks: 5
- Last Activity: Just now
```

## Workflow Integration

### TodoWrite Integration

```python
# Todos show project context
TodoWrite([{
    "content": "Validate search results",
    "project": "kuka-sustainable-innovations",  # Visible in todo
    "location": "02-search/validation/"
}])

# Display format
📋 Todo List (kuka-sustainable-innovations):
□ Validate search results [02-search/validation/]
```

### Subagent Communication

```python
# Pass context clearly to subagents
Task(
    subagent_type="validator",
    prompt=f"""
    Context Information:
    - Domain: {DOMAIN}
    - Project: {PROJECT}
    - Working Directory: projects/{DOMAIN}/{PROJECT}/

    Please validate...
    """
)
```

## Accessibility

### Verbose Mode

For users needing more detail:

```
VERBOSE: Entering project selection routine
VERBOSE: Found domain configuration at .claude/
VERBOSE: Scanning for projects in current directory
VERBOSE: Found 3 directories, checking for project structure
VERBOSE: Validated 3 projects successfully
VERBOSE: Presenting selection menu to user
```

### Quiet Mode

For experienced users:

```
[kuka] >  # Just show project prefix
```

### Help Integration

Context-sensitive help:

```
Need help? Try:
- ':p help' for project commands
- ':p info' for current project details
- ':p list' for all available projects
```

## State Persistence

### Remember Selections

```json
// .claude/user-preferences.json
{
  "last_project_by_domain": {
    "deep-research": "kuka-sustainable-innovations",
    "app-prototyping": "dashboard-v2"
  },
  "auto_select_single": true,
  "show_confirmations": true
}
```

### Session Continuity

```
Welcome back! Resuming work in:
Domain: deep-research
Project: kuka-sustainable-innovations
Last activity: Research plan creation (15 minutes ago)

Continue where you left off? (yes/no): _
```

## Testing Considerations

### User Flow Tests

1. Test each scenario with different project counts
2. Verify selection persistence
3. Test error recovery paths
4. Validate help text accuracy
5. Test command shortcuts

### Edge Cases

- Empty domain (no projects)
- Single project
- Many projects (>10)
- Corrupted project structure
- Missing permissions
- Long project names
- Special characters in names