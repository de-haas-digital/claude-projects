# Final Root Cause Analysis

## The Missing Link: Headless Claude Code

### Design vs Reality

**Sprint 19 Design** (receiver-implementation.md):
- Specified `claude-terminal --headless` mode
- Described spawning headless Claude Code to process requests
- Complete architecture for autonomous execution

**Current Reality**:
- `claude-terminal` has NO `--headless` option
- Hook has `TODO` placeholder where execution should happen
- No mechanism to spawn Claude Code programmatically

### The Execution Gap

```
Message Created → Hook Detects → [MISSING: Spawn Claude] → Nothing Happens
                                          ↑
                                    THIS WAS NEVER BUILT
```

### Why It "Works" in Lean Canvas

The lean canvas output style:
1. Creates message bus request (for tracking)
2. **Directly calls the agent** (bypassing message bus)
3. Shows success because agent ran directly

This creates the illusion that message bus works, but it's actually unused.

## Critical Finding

**The headless execution capability was designed but never implemented.**

The entire message bus architecture depends on:
1. `claude-terminal --headless` (doesn't exist)
2. Programmatic Claude Code spawning (not possible)
3. Hook-to-agent execution bridge (only has TODO)

## Implementation Requirements

To make message bus actually work, we need ONE of:

### Option A: Implement Headless Mode
Add to claude-terminal:
```bash
--headless       Run without interactive prompts
--prompt <text>  Initial prompt to execute
--request-id     Message bus request ID
--output-style   Force specific output style
```

### Option B: Alternative Execution
Since we can't spawn Claude Code:
1. Create execution queue file
2. User manually processes queue
3. Or use existing Claude session

### Option C: Command Bridge
Create `/request-service execute` command:
- User runs this command
- It reads the request
- Executes in current Claude session
- Writes response back

## Sprint 12 Priority

**MUST FIX**: Either implement headless mode OR create alternative execution path.

Without this, the message bus is a **write-only system** - requests go in but never execute.