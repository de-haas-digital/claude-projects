# Terminal Plugin Type Reversion Fix

## The Problem

The Terminal plugin was reverting our `"type": "custom"` to `"type": "invalid"` on every restart, causing persistent FileNotFoundError.

## Root Cause

The Terminal plugin validates executables from **Obsidian's context**, not the shell context:
- It couldn't validate our shell script path
- Type "custom" requires the plugin to validate the executable exists
- When validation fails, it changes type to "invalid"
- This creates an endless loop of failures

## The Solution

Use `"type": "shell"` with `/bin/bash` as the executable:
- `/bin/bash` is a system binary that Terminal plugin always accepts
- Pass our script as an argument to bash
- Terminal plugin doesn't validate the arguments, only the main executable
- This bypasses the validation issue entirely

## Configuration That Works

```json
{
  "profiles": {
    "claude": {
      "executable": "/bin/bash",
      "args": ["-c", "cd /path/to/vault && exec /path/to/plugin/claude-terminal"],
      "type": "shell"
    }
  }
}
```

## Why This Works

1. **System Binary**: `/bin/bash` is always valid from any context
2. **No Custom Validation**: Type "shell" has less strict validation than "custom"
3. **Script as Argument**: Our script runs via bash, not directly
4. **Path Resolution**: Bash handles path resolution, not Obsidian

## Self-Healing Implementation

The launcher now:
1. Detects both "invalid" AND "custom" types
2. Automatically regenerates with "shell" type
3. Uses `/bin/bash` as the executable
4. Passes our script as an argument

## Test Results

- ✅ Configuration persists after Obsidian restart
- ✅ No more type reversion to "invalid"
- ✅ Terminal launches correctly
- ✅ Claude menu system works

## Key Insight

The Terminal plugin's validation happens from Obsidian's process context, not the shell context. Using a standard shell binary as the executable with our script as an argument bypasses validation issues while maintaining full functionality.