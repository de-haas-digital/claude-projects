# Sprint 03: TodoWrite Tool for Ceremony Management & Intelligent Reminders

## Sprint Goals

1. **Evaluate TodoWrite as Ceremony Infrastructure**
   - Replace custom `.ceremony-state.json` files with TodoWrite tasks
   - Use TodoWrite's built-in states (pending, in_progress, completed) for workflow tracking
   - Leverage TodoWrite for approval gates and phase transitions

2. **Implement Intelligent Task Reminders**
   - Add contextual reminders to TodoWrite tasks (e.g., "use your subagents for this")
   - Create smart hints based on task type and domain
   - Ensure reminders guide proper tool usage

## Key Questions to Explore

### 1. TodoWrite vs Custom State Files

**Current Approach:**
- Custom `.ceremony-state.json` files in each sprint
- Hooks check these files for state transitions
- Manual state management

**TodoWrite Alternative:**
- Use TodoWrite tasks for ceremony steps
- Approval gates become tasks: "Awaiting design approval (approve/revise/reject)"
- State transitions handled by task status updates
- No custom state files needed

### 2. Intelligent Reminders Architecture

**Reminder Types:**
- Tool usage hints: "Use subagent-builder for creating agents"
- Validation reminders: "Run validation-specialist after modifications"
- Parallel execution hints: "Execute these validations in parallel"
- Domain-specific guidance: "Follow 5-phase workflow for architecture"

**Implementation Options:**
- Embed reminders in task `content` field
- Use `activeForm` for contextual hints during execution
- Create task templates with built-in guidance

## Sprint Deliverables

1. **Analysis Document** (`01-analysis/todowrite-evaluation.md`)
   - Pros/cons of TodoWrite for ceremony management
   - Comparison with current state file approach
   - Integration requirements

2. **Design Specification** (`02-design/intelligent-reminders-spec.md`)
   - Reminder taxonomy and patterns
   - Task template system
   - Integration with existing workflows

3. **Proof of Concept** (`03-implementation/poc-todowrite-ceremony.md`)
   - Example TodoWrite ceremony workflow
   - Sample tasks with intelligent reminders
   - Migration strategy from state files

4. **Decision Document** (`04-decision/recommendation.md`)
   - Final recommendation on TodoWrite adoption
   - Implementation roadmap if approved
   - Impact on existing hooks and workflows

## Success Criteria

- [ ] Clear evaluation of TodoWrite capabilities for ceremony management
- [ ] Defined pattern for intelligent task reminders
- [ ] Working proof of concept demonstrating both features
- [ ] Decision on whether to migrate from state files to TodoWrite
- [ ] If approved, clear migration path and timeline

## Sprint Timeline

- **Phase 1**: Analysis (Day 1)
- **Phase 2**: Design (Day 1-2)
- **Phase 3**: POC Development (Day 2-3)
- **Phase 4**: Decision & Documentation (Day 3)

## Technical Considerations

### TodoWrite Advantages
- Native Claude Code integration
- Built-in progress tracking
- Visible to users (transparency)
- No custom state management
- Automatic task persistence

### TodoWrite Limitations
- Tasks cleared between conversations
- No cross-conversation state
- Limited to 3 states (pending, in_progress, completed)
- No custom metadata fields
- Potential hook integration complexity

### Intelligent Reminder Benefits
- Reduces errors and forgotten steps
- Guides proper tool usage
- Enforces best practices
- Context-aware assistance
- Learning aid for new users

## Next Steps

1. Analyze current ceremony state management
2. Evaluate TodoWrite capabilities and limitations
3. Design intelligent reminder system
4. Build proof of concept
5. Make go/no-go decision