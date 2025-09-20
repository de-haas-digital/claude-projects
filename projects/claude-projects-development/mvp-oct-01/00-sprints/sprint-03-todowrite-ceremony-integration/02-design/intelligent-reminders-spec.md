# Intelligent Reminders Specification

## Overview

Intelligent reminders enhance TodoWrite tasks with contextual guidance, best practices, and tool usage hints. They reduce errors, improve workflow compliance, and serve as inline documentation.

## Reminder Architecture

### Core Components

```typescript
interface IntelligentTask {
  content: string;           // Task description with embedded reminder
  activeForm: string;        // Status message during execution
  status: TaskStatus;        // pending | in_progress | completed
  reminders?: Reminder[];    // Optional structured reminders
}

interface Reminder {
  type: ReminderType;        // tool | validation | parallel | methodology | domain
  trigger: TriggerContext;   // when to show
  message: string;           // reminder text
  priority: Priority;        // critical | high | normal | low
}
```

## Reminder Types

### 1. Tool Usage Reminders

**Purpose**: Guide proper tool selection and usage

**Examples**:
```javascript
// Agent Creation
{
  content: "Create deep-research validator agent (use subagent-builder tool)",
  activeForm: "Running subagent-builder to create validator agent",
  reminders: [{
    type: "tool",
    message: "Remember: subagent-builder follows 5-phase process"
  }]
}

// Hook Management
{
  content: "Create pre-write compliance hook (use claude-projects-hook-manager)",
  activeForm: "Using hook-manager to create compliance hook",
  reminders: [{
    type: "tool",
    message: "Hook-manager handles classification and registration automatically"
  }]
}
```

### 2. Validation Reminders

**Purpose**: Ensure quality gates are followed

**Examples**:
```javascript
// Post-modification validation
{
  content: "Update output-style (MUST validate with validation-specialist after)",
  activeForm: "Modifying output-style, validation required next",
  reminders: [{
    type: "validation",
    priority: "critical",
    message: "Validation is MANDATORY after modifications"
  }]
}

// Parallel validation
{
  content: "Validate 3 modified components (execute ALL validations in ONE message)",
  activeForm: "Sending parallel validation tasks",
  reminders: [{
    type: "parallel",
    message: "Use single message with multiple Task calls for parallel execution"
  }]
}
```

### 3. Parallel Execution Reminders

**Purpose**: Optimize performance through parallelization

**Examples**:
```javascript
// Multiple similar operations
{
  content: "Run tests for 5 components (execute in parallel)",
  activeForm: "Running 5 test-runner tasks in parallel",
  reminders: [{
    type: "parallel",
    priority: "high",
    message: "Send all 5 Task calls in ONE message for parallel execution"
  }]
}
```

### 4. Methodology Reminders

**Purpose**: Enforce architectural patterns and workflows

**Examples**:
```javascript
// 5-phase workflow
{
  content: "Design new architecture (follow 5-phase workflow)",
  activeForm: "Executing 5-phase workflow: RESEARCH phase",
  reminders: [{
    type: "methodology",
    message: "Phases: RESEARCH→THINK→DESIGN→PLAN→BUILD→VALIDATE"
  }]
}

// Sprint requirements
{
  content: "Start framework development (create sprint first)",
  activeForm: "Creating sprint in 00-sprints/",
  reminders: [{
    type: "methodology",
    priority: "critical",
    message: "MUST create sprint with .ceremony-state.json before starting"
  }]
}
```

### 5. Domain-Specific Reminders

**Purpose**: Provide domain-aware guidance

**Examples**:
```javascript
// Deep-research domain
{
  content: "Initialize deep-research project (use question-refiner first)",
  activeForm: "Running question-refiner for project initialization",
  reminders: [{
    type: "domain",
    message: "Question-refiner creates required 00-pm/ and 00-sprints/ structure"
  }]
}

// App-prototyping domain
{
  content: "Build React prototype (follow Analyze→Build→Validate)",
  activeForm: "Analyzing requirements phase",
  reminders: [{
    type: "domain",
    message: "App-prototyping uses 3-phase rapid methodology"
  }]
}
```

## Task Template System

### Template Structure

```javascript
const TASK_TEMPLATES = {
  "create-agent": {
    pattern: /create.*agent/i,
    template: {
      content: "Create {name} agent (use subagent-builder tool, then validate)",
      activeForm: "Creating {name} agent with subagent-builder",
      reminders: [
        {
          type: "tool",
          message: "subagent-builder follows RESEARCH→THINK→DESIGN→PLAN→BUILD"
        },
        {
          type: "validation",
          priority: "critical",
          message: "MUST validate with validation-specialist after creation"
        }
      ]
    }
  },

  "modify-style": {
    pattern: /modify|update|edit.*style/i,
    template: {
      content: "Modify {style} output-style (validate after changes)",
      activeForm: "Modifying {style} output-style",
      reminders: [
        {
          type: "validation",
          priority: "critical",
          message: "Validation required after ANY modifications"
        }
      ]
    }
  },

  "parallel-validation": {
    pattern: /validate.*(multiple|several|\d+)/i,
    template: {
      content: "Validate {count} components (send ALL in ONE message)",
      activeForm: "Executing {count} parallel validations",
      reminders: [
        {
          type: "parallel",
          priority: "high",
          message: "Single message with multiple Task calls for parallel execution"
        }
      ]
    }
  }
};
```

### Template Application Logic

```javascript
function applyTemplate(taskDescription) {
  for (const [key, template] of Object.entries(TASK_TEMPLATES)) {
    if (template.pattern.test(taskDescription)) {
      return injectTemplate(taskDescription, template);
    }
  }
  return createBasicTask(taskDescription);
}

function injectTemplate(description, template) {
  // Extract variables from description
  const variables = extractVariables(description);

  // Replace placeholders in template
  let content = template.template.content;
  let activeForm = template.template.activeForm;

  for (const [key, value] of Object.entries(variables)) {
    content = content.replace(`{${key}}`, value);
    activeForm = activeForm.replace(`{${key}}`, value);
  }

  return {
    content,
    activeForm,
    status: "pending",
    reminders: template.template.reminders
  };
}
```

## Context-Aware Reminder Injection

### Context Detection

```javascript
class ReminderContext {
  constructor() {
    this.currentDomain = null;
    this.recentTools = [];
    this.pendingValidations = [];
    this.workflowPhase = null;
  }

  analyze(task) {
    const context = {
      needsSubagent: this.detectSubagentNeed(task),
      needsValidation: this.detectValidationNeed(task),
      canParallelize: this.detectParallelOpportunity(task),
      domain: this.detectDomain(task),
      workflow: this.detectWorkflow(task)
    };

    return this.generateReminders(context);
  }

  detectSubagentNeed(task) {
    const subagentTriggers = [
      /create.*agent/i,
      /build.*hook/i,
      /generate.*documentation/i,
      /validate.*component/i
    ];

    return subagentTriggers.some(trigger => trigger.test(task));
  }

  detectValidationNeed(task) {
    const validationTriggers = [
      /modify|update|edit|change/i,
      /create.*agent/i,
      /build.*hook/i
    ];

    return validationTriggers.some(trigger => trigger.test(task));
  }
}
```

### Dynamic Reminder Generation

```javascript
function generateSmartTask(description, context) {
  const task = {
    content: description,
    activeForm: generateActiveForm(description),
    status: "pending"
  };

  // Add reminders based on context
  const reminders = [];

  if (context.needsSubagent) {
    reminders.push({
      type: "tool",
      message: selectSubagentReminder(description)
    });
  }

  if (context.needsValidation) {
    reminders.push({
      type: "validation",
      priority: "critical",
      message: "Validate with validation-specialist after modifications"
    });
  }

  if (context.canParallelize) {
    reminders.push({
      type: "parallel",
      priority: "high",
      message: "Execute similar tasks in parallel using single message"
    });
  }

  if (reminders.length > 0) {
    task.content += ` (${reminders[0].message})`;
    task.reminders = reminders;
  }

  return task;
}
```

## Integration with TodoWrite

### Enhanced TodoWrite Usage

```javascript
// Before (standard TodoWrite)
TodoWrite({
  todos: [
    {
      content: "Create validator agent",
      activeForm: "Creating validator agent",
      status: "pending"
    }
  ]
});

// After (with intelligent reminders)
TodoWrite({
  todos: [
    {
      content: "Create validator agent (use subagent-builder, then validate)",
      activeForm: "Running subagent-builder to create validator",
      status: "pending",
      // Reminders embedded in content for visibility
    }
  ]
});
```

### Ceremony Integration Example

```javascript
// Design approval gate with reminder
TodoWrite({
  todos: [
    {
      content: "APPROVAL GATE: Review designs (respond with approve/revise/reject)",
      activeForm: "Awaiting user approval for design phase",
      status: "in_progress"
    }
  ]
});

// Parallel validation with reminder
TodoWrite({
  todos: [
    {
      content: "Validate 3 modified agents (send ALL validations in ONE message)",
      activeForm: "Executing parallel validation for 3 agents",
      status: "pending"
    }
  ]
});
```

## Implementation Priority

### Phase 1: Core Reminders (Immediate)
- Tool usage reminders for subagents
- Critical validation reminders
- Basic parallel execution hints

### Phase 2: Templates (Near-term)
- Common task templates
- Domain-specific templates
- Template management system

### Phase 3: Intelligence (Long-term)
- Context-aware generation
- Learning from patterns
- Adaptive reminder optimization

## Success Metrics

- **Error Reduction**: Fewer missed validations
- **Performance**: More parallel execution
- **Compliance**: Better methodology adherence
- **User Satisfaction**: Clearer guidance
- **Learning Curve**: Faster onboarding