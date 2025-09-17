# Claude API MCP Server Setup for Claude Code

## Overview
This MCP server enables Claude Code to invoke Claude's API, allowing the Slide Consultant agent to generate PowerPoint presentations.

## Installation Complete ✅

The Claude API MCP server has been:
1. **Cloned** to `/Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP`
2. **Built** with TypeScript compilation
3. **Configured** for Claude Code (not Claude Desktop)

## Setup Your API Key

### Option 1: Use the Setup Script (Recommended)
```bash
cd /Users/stephan/GitHub/claude-projects
./setup-claude-api-mcp.sh YOUR_ANTHROPIC_API_KEY
```

### Option 2: Manual Configuration
Edit `.mcp.json` and replace `YOUR_API_KEY_HERE` with your actual Anthropic API key:
```json
{
  "mcpServers": {
    "claude-api": {
      "command": "node",
      "args": ["/Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP/build/index.js"],
      "env": {
        "ANTHROPIC_API_KEY": "sk-ant-api03-..."
      }
    }
  }
}
```

## Getting an Anthropic API Key

1. Go to [Anthropic Console](https://console.anthropic.com/)
2. Sign in or create an account
3. Navigate to API Keys section
4. Create a new API key
5. Copy the key (starts with `sk-ant-api03-`)

## Testing the MCP Server

1. **Restart Claude Code** (if running)
2. **Navigate to this directory**: `/Users/stephan/GitHub/claude-projects`
3. **Check MCP tools are available**:
   - Look for the hammer icon in Claude Code
   - The `send-message` tool should be available

## Using with Slide Consultant

Once configured, the Slide Consultant agent can use the MCP server:

```python
# The agent will use the MCP tool automatically
Task(subagent_type="framework-slide-consultant",
     prompt="Create a presentation about Q3 results")
```

## MCP Server Details

- **Tool Name**: `send-message`
- **Purpose**: Send messages to Claude API
- **Model**: Claude 3 Opus
- **Location**: `/Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP`

## Security Notes

- ⚠️ **API Key Protection**: Your key is stored in `.mcp.json`
- ✅ **Already Protected**: `.mcp.json` added to `.gitignore`
- 💰 **Usage Costs**: API calls will use your Anthropic credits

## Troubleshooting

### MCP Tools Not Showing
- Ensure you're in `/Users/stephan/GitHub/claude-projects` directory
- Check that `.mcp.json` exists and has valid JSON
- Restart Claude Code

### API Errors
- Verify your API key is valid
- Check you have available credits
- Ensure internet connection

### Server Not Starting
- Check Node.js is installed: `node --version`
- Rebuild if needed: `cd /Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP && npm run build`

## Next Steps

1. **Add your API key** using the setup script
2. **Test the connection**
3. **Use the Slide Consultant agent** to create presentations

The MCP server enables the framework-slide-consultant agent to invoke Claude API for PowerPoint generation, completing the architecture:

```
Claude Code → MCP Server → Claude API → PowerPoint
```