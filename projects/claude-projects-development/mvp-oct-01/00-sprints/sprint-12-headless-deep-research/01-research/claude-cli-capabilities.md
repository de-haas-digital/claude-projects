# Claude CLI Capabilities Research

## Headless Execution Mode

Claude Code supports headless execution using the `-p` flag:

```bash
claude -p "prompt text"
```

### Key Features

1. **Non-Interactive Mode**
   - Executes prompt and returns result without entering interactive interface
   - Ideal for CI/CD, automation, and scripting

2. **Output Format Options**
   - `--output-format json` - Standard JSON output
   - `--output-format stream-json` - Streaming JSON for real-time processing
   - `--verbose` - Additional execution details

3. **Tool Restrictions**
   - `--allowedTools` - Limit which tools Claude can use
   - Example: `--allowedTools Edit Bash Read`

4. **Input/Output Redirection**
   - Supports piped input: `cat file.txt | claude -p "analyze this"`
   - Output redirection: `claude -p "prompt" > output.txt`

## Output-Style Integration

### Current Mechanism
- Interactive sessions: `/output-style` command to change behavior
- Config-based: `.claude/output-styles/` directory
- Auto-loading: Based on domain context

### Headless Challenges
1. **No Interactive Commands**: Cannot use `/output-style` in headless mode
2. **Context Loading**: How to specify which output-style to use?
3. **State Management**: No session persistence between calls

## Potential Approaches

### Approach 1: Environment Variable
```bash
CLAUDE_OUTPUT_STYLE=deep-research claude -p "research sustainable manufacturing"
```

### Approach 2: Configuration File
```bash
claude -p "research topic" --config .claude/settings.json
```

### Approach 3: Prompt Engineering
```bash
claude -p "Using the deep-research methodology, research sustainable manufacturing"
```

### Approach 4: Wrapper Script
```bash
#!/bin/bash
# deep-research.sh
cd /projects/deep-research
claude -p "$1" --output-format stream-json
```

## Key Observations

1. **Session Isolation**: Each headless call is independent - no state persistence
2. **Working Directory**: Claude respects current directory for context
3. **Tool Access**: Full tool access available in headless mode
4. **Performance**: Faster startup than interactive mode
5. **Automation-Friendly**: Perfect for scripting and CI/CD integration