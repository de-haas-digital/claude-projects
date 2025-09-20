# Final Decision: Keep Both, Keep It Simple

## The Reality

- **TodoWrite**: Session-only persistence (clears on restart)
- **State files**: Cross-session persistence (survives restarts)

## The Simple Solution

### 1. State Files Stay
Keep `.ceremony-state.json` for persistence - they're our "memory" across sessions.

### 2. TodoWrite for Visibility
When a session starts, read state file and create todos for current phase:
```
"APPROVAL GATE: Design review (approve/revise/reject)"
"Create validator agent (use subagent-builder)"
"Validate 3 components (send all in one message)"
```

### 3. Intelligent Reminders
Just add hints in parentheses - no complex template system:
- Tool hints: "(use subagent-builder)"
- Parallel hints: "(send all in one message)"
- Gate hints: "(approve/revise/reject)"

## Why This Works

- Each tool does what it's designed for
- No complex syncing required
- Users get visibility and guidance
- System maintains state across sessions
- Zero breaking changes

## Implementation: 3 Simple Steps

1. On session start: Read state file, create matching todos
2. In todos: Add parenthetical reminders for tools/patterns
3. On completion: Update state file for next session

That's it. No over-engineering.