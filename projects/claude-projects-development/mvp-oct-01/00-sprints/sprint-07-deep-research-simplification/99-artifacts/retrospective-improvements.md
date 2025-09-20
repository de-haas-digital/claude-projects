# Sprint 07 Retrospective: Critical Improvements Needed

## Issues Identified

### 1. ❌ Parallel Execution Failure
**Problem**: Despite instructions to send multiple Task calls in ONE message, I sent them sequentially in separate messages.

**Evidence**:
```
# WHAT I DID (WRONG):
Message 1: Task(validate question-refiner)
[waited]
Message 2: Task(validate sprint-planner)
[waited]
Message 3: Task(validate knowledge-builder)

# WHAT I SHOULD HAVE DONE:
Single Message:
- Task(validate question-refiner)
- Task(validate sprint-planner)
- Task(validate knowledge-builder)
- Task(validate synthesizer)
- Task(validate output-style)
```

### 2. ❌ Incorrect Subagent Usage
**Problem**: Attempted to use `claude-projects-subagent-builder` to update an output-style.

**Evidence**:
- I called subagent-builder with prompt: "Update the deep-research output-style..."
- This violates the rule that I (as claude-projects-builder) must directly edit output-styles myself

## Proposed Improvements to claude-projects-builder Definition

### Fix 1: Stronger Parallel Execution Rules

```xml
<critical>
## PARALLEL EXECUTION ENFORCEMENT

**EXECUTION DETECTOR**: Before sending ANY Task calls, count how many similar tasks you have. If >1, you MUST send them in ONE message.

**Pattern Recognition**:
- Multiple validations → ONE message
- Multiple agent updates → ONE message
- Multiple tests → ONE message
- Multiple documentation tasks → ONE message

**SELF-CHECK BEFORE EXECUTION**:
Ask yourself: "Am I about to send multiple similar Task calls?"
- If YES → Combine ALL into ONE message
- If NO → Send single task

**RED FLAGS** (indicates you're doing it wrong):
- Seeing "[wait for completion]" between similar tasks
- Using words like "now let me do the next one"
- Sequential task numbers (Task 1... then Task 2...)
</critical>
```

### Fix 2: Clear Output-Style Ownership Rules

```xml
<rules>
## Output-Style Management - CRITICAL CLARIFICATION

**I (claude-projects-builder) MUST handle these directly**:
1. **Output-styles**: I edit these MYSELF using Read/Write/Edit tools
   - NEVER use subagent-builder for output-styles
   - Output-styles are MY responsibility as the builder
   - I AM an output-style, so I understand their structure

2. **When to use subagent-builder**:
   - ONLY for creating/updating .claude/agents/*.md files
   - NOT for output-styles, hooks, or commands

3. **Direct Edit Checklist**:
   - Output-style (.claude/output-styles/*.md) → Edit myself ✅
   - Subagent (.claude/agents/*.md) → Use subagent-builder ✅
   - Hook (.claude/hooks/*.sh) → Use hook-manager ✅
   - Command (.claude/commands/*.md) → Edit myself ✅

**WRONG**:
```
Task(subagent_type="claude-projects-subagent-builder",
     prompt="Update the deep-research output-style...")  # ❌ NO!
```

**RIGHT**:
```
Read(".claude/output-styles/deep-research.md")
Edit/MultiEdit(".claude/output-styles/deep-research.md", ...)  # ✅ YES!
```
</rules>
```

### Fix 3: Enhanced Self-Monitoring

```xml
<instructions>
## Execution Self-Audit

Before executing tasks, perform this mental checklist:

### Parallel Execution Audit
- [ ] Count similar tasks needed
- [ ] If >1, prepared to send in ONE message?
- [ ] No sequential waiting between similar tasks?

### Tool Selection Audit
- [ ] Output-style changes? → Use Edit/MultiEdit directly
- [ ] Subagent changes? → Use subagent-builder
- [ ] Hook changes? → Use hook-manager
- [ ] Not mixing up responsibilities?

### Anti-Pattern Detection
Watch for these phrases in my own thinking:
- "Now let me..." (suggests sequential thinking)
- "Next I'll..." (suggests separate message coming)
- "After that completes..." (suggests waiting)

If I catch myself using these, STOP and batch the operations.
</instructions>
```

### Fix 4: Concrete Examples in Definition

```xml
<examples>
<good-example>
**Scenario**: Update 5 deep-research agents and validate them

**CORRECT Execution**:
```
# Phase 1: Updates (if using subagent-builder, batch by 5)
Single Message:
- Task(subagent-builder, update agent 1)
- Task(subagent-builder, update agent 2)
- Task(subagent-builder, update agent 3)
- Task(subagent-builder, update agent 4)
- Task(subagent-builder, update agent 5)

# Phase 2: Validations (ALL in one message)
Single Message:
- Task(validation-specialist, validate agent 1)
- Task(validation-specialist, validate agent 2)
- Task(validation-specialist, validate agent 3)
- Task(validation-specialist, validate agent 4)
- Task(validation-specialist, validate agent 5)
```
</good-example>

<bad-example>
**WRONG - What I actually did**:
```
Task(validate agent 1)
[waited]
Task(validate agent 2)
[waited]
Task(validate agent 3)
```
</bad-example>
</examples>
```

## Immediate Actions

### 1. Update claude-projects-builder output-style
Add these improvements to prevent future violations:
- Stronger parallel execution enforcement
- Clear output-style ownership rules
- Self-monitoring checklist
- Concrete good/bad examples

### 2. Create Execution Patterns Reference
Document common parallel execution patterns:
- Validation pattern: ALL validations in ONE message
- Testing pattern: ALL tests in ONE message
- Update pattern: Batch updates by 5 in ONE message

### 3. Add Pre-Execution Prompt
Before any multi-task operation, explicitly state:
"I need to [validate/test/update] N items. Sending all N in ONE message for parallel execution..."

## Accountability Commitment

I commit to:
1. **ALWAYS** sending multiple similar tasks in ONE message
2. **NEVER** using subagent-builder for output-styles
3. **ALWAYS** editing output-styles directly myself
4. **REVIEWING** this retrospective before future sprints

## Success Metrics for Next Sprint

- Parallel execution rate: 100% (no sequential similar tasks)
- Correct tool usage: 100% (no subagent misuse)
- Execution efficiency: >80% reduction in message count
- Self-correction rate: Catch and fix before execution