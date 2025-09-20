# MCP Configuration Strategy

## Critical Constraint

MCP (Model Context Protocol) servers MUST be configured in `.mcp.json` BEFORE Claude Code starts. They cannot be added dynamically during a session.

## Installation Approach

### 1. Ship Pre-configured .mcp.json

The framework repository includes a ready-to-use `.mcp.json` with essential MCP servers:

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "~/GitHub/claude-projects"]
    },
    "claude-api": {
      "command": "npx",
      "args": ["-y", "mcp-server-claude-api"],
      "env": {
        "CLAUDE_API_KEY": ""  // User must add their key
      }
    },
    "sequential-thinking": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
    },
    "web-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-websearch"]
    }
  }
}
```

### 2. Installation Process

When Claude installs the framework:

1. **Copy .mcp.json** to `~/GitHub/claude-projects/`
2. **Update paths** to use absolute paths for the user's system
3. **Notify user** about API key configuration needed
4. **User must restart Claude Code** for MCP servers to load

### 3. Configuration Instructions

Claude provides clear instructions:

```
✅ Framework installed with MCP servers configured

⚠️ IMPORTANT: To use consultant frameworks:
1. Add your Claude API key to .mcp.json:
   "CLAUDE_API_KEY": "your-key-here"

2. Restart Claude Code for MCP servers to load:
   - Exit Claude Code (Ctrl+D or 'exit')
   - Navigate to ~/GitHub/claude-projects
   - Run 'claude' again

The MCP servers will then be available for:
- Excel consultant (via claude-api)
- PowerPoint consultant (via claude-api)
- Sequential thinking workflows
- Web search capabilities
```

## MCP Servers Included

### Essential Servers (Framework)

| Server | Purpose | Required For |
|--------|---------|--------------|
| filesystem | File operations | Core framework |
| claude-api | Claude Web integration | Excel/Slide consultants |
| sequential-thinking | Complex reasoning | Deep research |
| web-search | Internet access | Research tasks |

### Optional Servers (Can be added later)

| Server | Purpose | When Needed |
|--------|---------|-------------|
| github | GitHub integration | PR creation |
| obsidian | Note operations | Vault management |
| postgres | Database access | Data projects |

## User Experience Flow

### First Installation

1. User: "Install claude-projects"
2. Claude: Installs framework with .mcp.json
3. Claude: "Installation complete! Please restart Claude Code for MCP servers"
4. User: Exits and restarts Claude Code
5. MCP servers are now available

### Using Consultants

1. User: "Create an Excel report"
2. Claude: Checks if `mcp__claude-api__send-message` is available
3. If not available: "Please add your API key to .mcp.json and restart"
4. If available: Proceeds with Excel generation

## Dynamic Path Handling

Claude must update paths in .mcp.json during installation:

```javascript
// Claude generates this logic
const homePath = process.env.HOME || process.env.USERPROFILE;
const claudeProjectsPath = path.join(homePath, 'GitHub', 'claude-projects');

// Update filesystem server path
mcpConfig.mcpServers.filesystem.args[2] = claudeProjectsPath;
```

## Environment Variables

The .mcp.json can reference environment variables:

```json
{
  "env": {
    "CLAUDE_API_KEY": "${CLAUDE_API_KEY}",
    "OPENAI_API_KEY": "${OPENAI_API_KEY}"
  }
}
```

Users can then set these in their shell profile:
```bash
export CLAUDE_API_KEY="sk-ant-..."
```

## Fallback Strategy

If MCP servers aren't available:

1. **Core framework**: Still works (output-styles, agents, hooks)
2. **Consultants**: Gracefully degrade with helpful message
3. **Web search**: Falls back to asking user to search
4. **Sequential thinking**: Uses built-in reasoning

## Installation Verification

Claude checks MCP availability:

```typescript
// Claude performs this check
const hasMcpClaudeApi = typeof mcp__claude_api__send_message !== 'undefined';
const hasMcpWebSearch = typeof mcp__websearch__search !== 'undefined';

if (!hasMcpClaudeApi && userWantsConsultant) {
  console.log("Excel/Slide consultants require MCP Claude API.");
  console.log("Please configure .mcp.json and restart Claude Code.");
}
```

## Key Decisions

1. **Ship with .mcp.json**: Include pre-configured MCP setup
2. **Use npx with -y**: Auto-install MCP packages on first use
3. **Require restart**: Clear user expectation about restart
4. **Graceful degradation**: Framework works without MCPs
5. **Clear instructions**: Guide users through setup

## Benefits

- **Zero npm install**: Using `npx -y` auto-installs packages
- **Pre-configured**: Users don't need to understand MCP
- **Optional enhancement**: Framework works without MCPs
- **Progressive setup**: Add servers as needed

## Limitations

- **Cannot add dynamically**: Must restart Claude Code
- **API keys needed**: User must provide credentials
- **Platform paths**: Must handle Windows/Mac/Linux differences
- **Node.js required**: For npx to work