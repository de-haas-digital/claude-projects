# Decision: Simplified TodoWrite Integration

## Simple Solution

### Keep What Works
- `.ceremony-state.json` files stay as-is (they work fine for persistence)
- Hooks continue checking state files (no changes needed)

### Add Two Simple Things

#### 1. Make Ceremonies Visible with TodoWrite
When hitting a ceremony checkpoint, just add a todo:
```
"APPROVAL GATE: Review designs (approve/revise/reject)"
```

#### 2. Add Simple Reminders to Tasks
Embed hints directly in task descriptions:
- "Create agent (use subagent-builder)"
- "Validate components (send all in one message)"
- "Start sprint (create .ceremony-state.json first)"

## Implementation (5 Lines of Guidance)

1. When creating tasks, add tool hints in parentheses
2. Mark approval gates clearly with "APPROVAL GATE:" prefix
3. For parallel operations, add "(send all in one message)"
4. Keep state files for persistence, todos for visibility
5. Don't sync between them - they serve different purposes

## Why This Works

- **No complex sync logic** - State files handle persistence, todos handle visibility
- **No new infrastructure** - Just better task descriptions
- **Immediate value** - Users see what's happening and get guidance
- **Zero breaking changes** - Everything existing continues working

## Example in Practice

Instead of:
```
"Create validator agent"
```

Write:
```
"Create validator agent (use subagent-builder, then validate)"
```

That's it. Simple, effective, no over-engineering.