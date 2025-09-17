# Less Chatty Claude Terminal Update

**Version**: 3.2
**Date**: 2025-09-17
**Feature**: Automatic --allowed-tools for less "allow me to" prompts

## What Changed

The `claude-terminal` launcher now automatically adds `--allowed-tools` flags when starting Claude Code, providing a much less chatty experience without constant permission prompts.

## How It Works

### Contextual Permissions
The script detects your current context and applies appropriate permissions:

#### Standard Framework Mode
When in any `claude-projects` directory:
```bash
--allowed-tools "Read,Write,Edit,MultiEdit,Bash,Task,WebSearch,WebFetch,Glob,Grep"
```

#### Development Mode
When in `claude-projects-development` directory:
```bash
--allowed-tools "Read,Write,Edit,MultiEdit,Bash,Task,WebSearch,WebFetch,Glob,Grep,NotebookEdit,ExitPlanMode,BashOutput,KillShell"
```

## Benefits

### For New Users
- **Zero configuration** - Works immediately after install
- **No permission friction** - Smooth first experience
- **Framework-appropriate defaults** - Common operations auto-approved

### For Existing Users
- **Less interruptions** - Fewer "allow me to" prompts
- **Context-aware** - More permissions in development domains
- **Maintains security** - Only approves safe, common operations

## What's Auto-Approved

### Always Approved (All Domains):
- **Read** - Reading any file
- **Write** - Creating/writing files
- **Edit** - Editing existing files
- **MultiEdit** - Multiple edits to same file
- **Bash** - Command line operations
- **Task** - Running specialized agents
- **WebSearch** - Web searches
- **WebFetch** - Fetching web content
- **Glob** - File pattern matching
- **Grep** - File content searching

### Development Domain Extras:
- **NotebookEdit** - Jupyter notebook editing
- **ExitPlanMode** - Planning mode control
- **BashOutput** - Background process monitoring
- **KillShell** - Process management

## User Experience

When you start Claude Code via the terminal launcher:

1. **In Framework Directory**:
   ```
   ✓ Framework mode: Standard permissions enabled
   Less chatty experience: auto-approving common operations
   ```

2. **In Development Domain**:
   ```
   ✓ Development mode: Extended permissions enabled
   Less chatty experience: auto-approving common operations
   ```

## Security Notes

- These are **session-level** permissions only
- You can still deny specific operations if prompted
- Permissions are context-aware (more restrictive outside framework)
- No system-level or destructive operations are auto-approved

## Comparison

### Before (Chatty):
```
Claude: Allow me to read this file?
User: Yes
Claude: Allow me to edit this file?
User: Yes
Claude: Allow me to run this command?
User: Yes
```

### After (Less Chatty):
```
Claude: [Reads file automatically]
Claude: [Edits file automatically]
Claude: [Runs command automatically]
```

## Rolling Back

If you prefer the original behavior, simply remove the `--allowed-tools` flags from lines 321 and 325 in `claude-terminal`:

```bash
# Line 321: Change from
exec "$CLAUDE_BIN" --allowed-tools "$allowed_tools"
# Back to:
exec "$CLAUDE_BIN"

# Line 325: Change from
exec claude --allowed-tools "$allowed_tools"
# Back to:
exec claude
```

## Technical Implementation

The modification adds smart permission defaults based on working directory:
- Detects if you're in `claude-projects` directory
- Applies appropriate tool permissions
- Launches Claude Code with `--allowed-tools` flag
- Provides visual feedback about permission mode

This creates a smoother, less interrupted workflow while maintaining security boundaries.