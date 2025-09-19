# MCP Server Configuration

This framework includes pre-configured MCP (Model Context Protocol) servers to enhance Claude Code capabilities.

## Included MCP Servers

1. **filesystem** - Enhanced file operations
2. **claude-api** - Integration with Claude Web for Office documents
3. **sequential-thinking** - Advanced reasoning capabilities
4. **web-search** - Internet search functionality

## Setup Instructions

### Step 1: API Key Configuration (Secure)

To use Excel/PowerPoint consultants, securely configure your Claude API key:

1. Get setup instructions in Claude Code:
   ```
   /secure-setup-guide
   ```

2. Then run the script in your LOCAL terminal:
   ```bash
   ./.claude/scripts/collect-secrets.sh
   ```

3. Enter your API key when prompted (format: `sk-ant-...`)

The key will be encrypted and stored securely, never exposed in the repository.

### Step 2: Restart Claude Code

After installation or configuration changes:

1. Exit Claude Code (Ctrl+D or type `exit`)
2. Navigate to your installation:
   ```bash
   cd ~/GitHub/claude-projects
   ```
3. Start Claude Code again:
   ```bash
   claude
   ```

The MCP servers will now be available!

## Verification

To verify MCP servers are working, ask Claude:

- "Can you search the web for...?" (tests web-search)
- "Use sequential thinking to..." (tests sequential-thinking)
- "Create an Excel file..." (tests claude-api, if configured)

## Troubleshooting

### MCP servers not loading?

1. Ensure Node.js is installed: `node --version`
2. Check the .mcp.json file exists in your installation directory
3. Restart Claude Code after any changes

### Excel/PowerPoint not working?

1. Verify Claude API key is configured: Run `/install-secrets`
2. Ensure the key is valid and has appropriate permissions
3. Restart Claude Code after configuration

### npx command not found?

Install Node.js from https://nodejs.org/ or via your package manager:
- macOS: `brew install node`
- Ubuntu: `sudo apt install nodejs npm`
- Windows: Download from nodejs.org

## Security Note

API keys are securely managed:

1. Keys are encrypted and stored in `~/.claude-projects/secrets/`
2. Never hardcode keys in `.mcp.json` files
3. Use templates with `{{CLAUDE_API_KEY}}` placeholders
4. Keys are injected at runtime only

To update or rotate keys, run `/install-secrets` again.

## MCP Server Documentation

For more details on each server:
- [MCP Filesystem](https://github.com/modelcontextprotocol/servers)
- [MCP Claude API](https://github.com/modelcontextprotocol/servers)
- [Sequential Thinking](https://github.com/modelcontextprotocol/servers)
- [Web Search](https://github.com/modelcontextprotocol/servers)