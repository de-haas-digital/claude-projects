# Proof of Concept: TodoWrite-Based Ceremony Workflow

## Overview

This POC demonstrates how TodoWrite can enhance ceremony management by providing visibility, intelligent reminders, and workflow guidance while maintaining state file persistence.

## Implementation Example

### Scenario: Creating a New Domain Architecture

```javascript
// Sprint initialization with TodoWrite visibility
function initializeArchitectureSprint(domain, project) {
  // Create sprint structure
  const sprintPath = `projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-04-${domain}-architecture`;

  // Initialize TodoWrite with ceremony tasks and intelligent reminders
  TodoWrite({
    todos: [
      {
        content: "Sprint initialization: Create directory structure and state file",
        activeForm: "Creating sprint structure with .ceremony-state.json",
        status: "completed"
      },
      {
        content: "PHASE 0: Research domain practices (use WebSearch for multiple queries in parallel)",
        activeForm: "Researching domain practices with parallel web searches",
        status: "in_progress"
      },
      {
        content: "PHASE 1: Think through architecture planning (use sequential-thinking tool)",
        activeForm: "Planning architecture with sequential thinking",
        status: "pending"
      },
      {
        content: "PHASE 2: Design components (create 5 design documents)",
        activeForm: "Creating design documents for architecture",
        status: "pending"
      },
      {
        content: "APPROVAL GATE: Design review required (user will approve/revise/reject)",
        activeForm: "Awaiting user approval for design phase",
        status: "pending"
      },
      {
        content: "PHASE 3: Plan implementation in batches ((total_items + 4) / 5 = batches)",
        activeForm: "Planning implementation batches",
        status: "pending"
      },
      {
        content: "PHASE 4: Build components (use subagent-builder for agents, then validate ALL in parallel)",
        activeForm: "Building components with proper tools",
        status: "pending"
      },
      {
        content: "PHASE 5: Validate all components (send ALL validations in ONE message for parallel execution)",
        activeForm: "Running parallel validation for all components",
        status: "pending"
      },
      {
        content: "Sprint closedown: Archive deliverables and update documentation",
        activeForm: "Closing sprint and archiving deliverables",
        status: "pending"
      }
    ]
  });
}
```

## Hybrid State Management

### State File (Persistent)
```json
{
  "sprint": "04-domain-architecture",
  "status": "active",
  "phase": "research",
  "started": "2025-01-15",
  "ceremonies": {
    "init": {
      "completed": true,
      "timestamp": "2025-01-15T10:00:00Z"
    },
    "design_approval": {
      "completed": false,
      "required": true,
      "gate_type": "user_approval"
    },
    "validation": {
      "completed": false,
      "required": true,
      "parallel_tasks": 5
    },
    "close": {
      "completed": false,
      "automatic": true
    }
  }
}
```

### TodoWrite Tasks (Visible)
The TodoWrite tasks mirror the state file but add:
- User-visible progress tracking
- Intelligent reminders for tool usage
- Clear indication of approval gates
- Parallel execution hints

## Intelligent Reminder Examples

### 1. Research Phase Reminder
```javascript
{
  content: "Research domain practices (execute multiple WebSearch queries in parallel for comprehensive coverage)",
  activeForm: "Executing parallel web searches for domain research",
  // Reminder embedded in content guides parallel execution
}
```

### 2. Subagent Usage Reminder
```javascript
{
  content: "Create validator agent (use subagent-builder tool, follows RESEARCH→THINK→DESIGN→PLAN→BUILD process)",
  activeForm: "Running subagent-builder for validator creation",
  // Reminder indicates correct tool and its workflow
}
```

### 3. Validation Reminder
```javascript
{
  content: "Modified 3 components (MUST validate ALL with validation-specialist in ONE message)",
  activeForm: "Sending 3 parallel validation tasks",
  // Critical reminder for mandatory validation
}
```

### 4. Approval Gate Reminder
```javascript
{
  content: "APPROVAL GATE: Design phase complete (respond with: approve/revise/reject)",
  activeForm: "Awaiting user decision on design approval",
  // Clear format for user response
}
```

## Synchronization Logic

```javascript
class CeremonySync {
  constructor(sprintPath) {
    this.statePath = `${sprintPath}/.ceremony-state.json`;
    this.todos = [];
  }

  // Read state file and create corresponding todos
  syncStateToTodos() {
    const state = this.readStateFile();
    const todos = [];

    // Map ceremonies to tasks
    for (const [ceremony, data] of Object.entries(state.ceremonies)) {
      if (!data.completed) {
        todos.push(this.ceremonyToTask(ceremony, data));
      }
    }

    // Add intelligent reminders based on current phase
    this.addPhaseReminders(todos, state.phase);

    return TodoWrite({ todos });
  }

  ceremonyToTask(ceremony, data) {
    const templates = {
      design_approval: {
        content: "APPROVAL GATE: Review designs (approve/revise/reject)",
        activeForm: "Awaiting design approval from user",
        status: "in_progress"
      },
      validation: {
        content: `Validate ${data.parallel_tasks} components (execute ALL in ONE message for parallel processing)`,
        activeForm: `Running ${data.parallel_tasks} parallel validations`,
        status: "pending"
      },
      close: {
        content: "Sprint closedown: Archive and document (automatic after validation)",
        activeForm: "Executing automatic sprint closedown",
        status: "pending"
      }
    };

    return templates[ceremony] || {
      content: `Complete ${ceremony} ceremony`,
      activeForm: `Executing ${ceremony}`,
      status: "pending"
    };
  }

  addPhaseReminders(todos, phase) {
    const phaseReminders = {
      research: "Remember: Use parallel WebSearch for comprehensive coverage",
      think: "Use sequential-thinking tool for systematic analysis",
      design: "Create all 5 design documents before approval gate",
      plan: "Calculate batches: (total_items + 4) / 5",
      build: "Use appropriate subagents for each component type",
      validate: "Send ALL validations in ONE message for parallel execution"
    };

    if (phaseReminders[phase]) {
      // Insert reminder at appropriate position
      const reminderTask = {
        content: `Current phase reminder: ${phaseReminders[phase]}`,
        activeForm: `Following ${phase} phase best practices`,
        status: "in_progress"
      };
      todos.unshift(reminderTask);
    }
  }

  // Update state file when todos change
  syncTodosToState(completedTask) {
    const state = this.readStateFile();

    // Map completed tasks back to ceremonies
    if (completedTask.content.includes("APPROVAL GATE")) {
      state.ceremonies.design_approval.completed = true;
      state.phase = "plan";
    } else if (completedTask.content.includes("Validate")) {
      state.ceremonies.validation.completed = true;
      state.phase = "close";
    }

    this.writeStateFile(state);
  }
}
```

## User Interaction Flow

### 1. Sprint Start
```
User: "Create architecture for app-prototyping domain"

Claude Code:
1. Creates sprint directory with .ceremony-state.json
2. Initializes TodoWrite with full workflow tasks
3. Shows: "Starting Phase 0: Research (using parallel WebSearch)"
```

### 2. Design Approval Gate
```
TodoWrite shows:
[in_progress] APPROVAL GATE: Review designs (approve/revise/reject)

User: "approve"

Claude Code:
1. Updates .ceremony-state.json
2. Marks approval task complete
3. Starts next phase tasks
```

### 3. Parallel Validation
```
TodoWrite shows:
[pending] Validate 5 components (execute ALL in ONE message for parallel processing)

Claude Code executes:
Task(validation-specialist, component-1)
Task(validation-specialist, component-2)
Task(validation-specialist, component-3)
Task(validation-specialist, component-4)
Task(validation-specialist, component-5)
// All in ONE message for parallel execution
```

## Benefits Demonstrated

### 1. **Visibility**
- Users see exactly what phase we're in
- Clear progress indication
- Approval gates are obvious

### 2. **Guidance**
- Intelligent reminders prevent errors
- Tool usage hints improve efficiency
- Parallel execution reminders boost performance

### 3. **Persistence**
- State files maintain cross-conversation state
- Hooks can still check ceremony status
- No breaking changes to existing system

### 4. **Flexibility**
- Can add/remove tasks dynamically
- Reminders adapt to context
- Works with existing infrastructure

## Migration Strategy

### Phase 1: Add TodoWrite Visibility (Non-breaking)
```javascript
// In existing hooks, add TodoWrite updates
if (ceremonyCheck === "design_approval") {
  TodoWrite({
    todos: [{
      content: "APPROVAL GATE: Design review required (approve/revise/reject)",
      activeForm: "Awaiting user approval",
      status: "in_progress"
    }]
  });
}
```

### Phase 2: Intelligent Reminders (Enhancement)
```javascript
// Enhance tasks with contextual reminders
function enhanceTaskWithReminder(task) {
  if (task.includes("agent")) {
    task += " (use subagent-builder tool)";
  }
  if (task.includes("validate")) {
    task += " (use validation-specialist, parallel if multiple)";
  }
  return task;
}
```

### Phase 3: Full Integration (Future)
- Bidirectional sync between todos and state
- Template library for common workflows
- Context-aware reminder generation

## Conclusion

This POC demonstrates that TodoWrite can significantly enhance ceremony management by:
1. Making workflows visible and transparent
2. Providing intelligent, contextual guidance
3. Maintaining compatibility with existing state files
4. Enabling gradual, non-breaking adoption

The hybrid approach leverages the best of both systems while avoiding their individual limitations.