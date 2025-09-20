# MCP Server Configuration Guide

## What are MCP Servers?

MCP (Model Context Protocol) servers extend Claude Code's capabilities by providing additional tools. They appear in Claude Code's interface as available tools that can be used during conversations.

## Claude API MCP Server

The `mcp-server-claude-api` is a special MCP server that provides the `mcp__claude-api__send-message` tool, allowing agents to programmatically send messages to Claude's API.

### Who Needs This?

You need the Claude API MCP server if you want to use:
- Deep-research agents (for AI-powered analysis)
- Framework-slide-consultant (for presentation generation)
- Framework-excel-consultant (for spreadsheet analysis)
- Any agent that uses `mcp__claude-api__send-message`

### Setup Instructions

1. **Check if it's configured:**
   ```bash
   cat .mcp.json | grep "mcp-server-claude-api"
   ```

2. **Get your Anthropic API key:**
   - Go to https://console.anthropic.com/
   - Navigate to API Keys section
   - Create a new key or copy existing one

3. **Set the API key (choose one method):**

   **Option A - Environment Variable (Recommended):**
   ```bash
   # Add to your shell configuration (~/.zshrc or ~/.bashrc)
   export CLAUDE_API_KEY="sk-ant-api..."

   # Reload your shell
   source ~/.zshrc  # or ~/.bashrc
   ```

   **Option B - In .mcp.json (Less Secure):**
   ```json
   {
     "mcpServers": {
       "mcp-server-claude-api": {
         "command": "npx",
         "args": ["-y", "@mizchi/mcp-server-claude-api"],
         "env": {
           "CLAUDE_API_KEY": "sk-ant-api..."
         }
       }
     }
   }
   ```
   ⚠️ **Warning**: Never commit .mcp.json with API keys!

4. **Restart Claude Code** to load the MCP server

5. **Verify it's working:**
   - Run `/validate-installation`
   - Look for: "CLAUDE_API_KEY found - MCP server operational"

### Troubleshooting

**Issue: "Claude API MCP server missing API key"**
- Solution: Ensure CLAUDE_API_KEY is set in your environment
- Check: `echo $CLAUDE_API_KEY` (should show your key)

**Issue: Tool not available in Claude Code**
- Solution: Restart Claude Code after setting API key
- The tool `mcp__claude-api__send-message` should appear in available tools

**Issue: Agent fails with "tool not available"**
- This means the MCP server isn't running
- Check your API key is set correctly
- Ensure .mcp.json has the claude-api server configured

### Security Best Practices

1. **Never commit API keys** to version control
2. **Use environment variables** instead of hardcoding in files
3. **Add .mcp.json to .gitignore** if storing keys there
4. **Rotate keys regularly** through the Anthropic console

### What Happens Without It?

If the Claude API MCP server isn't configured:
- Agents requiring `mcp__claude-api__send-message` will fail
- You'll see errors like "tool not found" or "MCP server not available"
- Deep-research and AI-powered features won't work
- Basic framework features will still function normally

### Other MCP Servers

The framework also includes:
- **web-search**: For web searching capabilities
- **sequential-thinking**: For complex reasoning tasks
- **obsidian**: For Obsidian integration (if configured)

These are configured similarly in .mcp.json but don't require API keys.