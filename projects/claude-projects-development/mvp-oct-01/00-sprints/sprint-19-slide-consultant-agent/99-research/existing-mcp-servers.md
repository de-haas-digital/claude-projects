# Existing MCP Servers Research

## Key Finding
Claude Web/Desktop already has **native PowerPoint creation capabilities** (September 2025 release). The sub-agent doesn't need an MCP server to create PowerPoint files - Claude can do this natively when properly prompted.

## Available MCP Servers (Optional Enhancements)

### 1. Filesystem MCP Server
- **Purpose**: Access templates from local filesystem
- **Installation**: `npx -y @modelcontextprotocol/server-filesystem /path/to/templates`
- **Use Case**: Load PowerPoint templates from user's local drive

### 2. Fetch MCP Server
- **Purpose**: Retrieve templates or content from web
- **Installation**: `npx -y @modelcontextprotocol/server-fetch`
- **Use Case**: Download templates from URLs or fetch data for slides

### 3. Claude-Code-MCP Server
- **Purpose**: Invoke Claude Code commands locally
- **Repository**: github.com/KunihiroS/claude-code-mcp
- **Use Case**: Could potentially invoke headless Claude for batch processing

## Architecture Clarification

### What We DON'T Need:
- Custom MCP server to "bridge" to Claude
- SlideSpeak or other third-party presentation APIs
- Complex MCP-to-Claude communication layers

### What We DO Need:
- Sub-agent that structures content using pyramid principles
- Proper prompting for Claude's native file creation
- Optional: MCP servers for template access (filesystem/fetch)

## Recommended Approach

1. **Primary Method**: Use Claude's native PowerPoint creation
   - Agent structures content in pyramid format
   - Agent generates prompt for Claude to create PowerPoint
   - Claude creates and delivers the file natively

2. **Optional MCP Enhancement**: Template access
   - If user has local templates: Use Filesystem MCP
   - If templates are online: Use Fetch MCP
   - Pass template to Claude for styling

## Configuration Example

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem",
               "~/Documents/Templates", "~/Documents/Presentations"]
    },
    "fetch": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
```

## Key Insight
The Slide Consultant sub-agent's main value is in:
1. Enforcing McKinsey pyramid structure
2. Validating MECE principles
3. Structuring content properly
4. Crafting the right prompts for Claude's native capabilities

NOT in creating a complex MCP integration layer.