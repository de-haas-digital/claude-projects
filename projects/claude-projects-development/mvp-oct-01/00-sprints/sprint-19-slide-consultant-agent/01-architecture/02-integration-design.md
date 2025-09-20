# Integration Design

## Architecture Overview

### System Components
```
User Request → Slide Consultant Agent (Claude Code)
                    ↓
            [Structure & Validate]
                    ↓
            Claude API MCP Server
                    ↓
            Claude Instance (via API)
                    ↓
            PowerPoint/Obsidian Files

Optional Template Access:
[Filesystem MCP] or [Fetch MCP] → Templates → Agent
```

## Integration Approach

### Primary Method: Claude API via MCP
The Slide Consultant agent (running in Claude Code) communicates with a Claude instance via the Claude API MCP Server to leverage file creation capabilities:

1. **Agent (Claude Code)** structures content using pyramid principles
2. **Agent** validates MECE compliance
3. **Agent** invokes Claude API via MCP server
4. **Claude Instance** (via API) creates PowerPoint natively

### Optional MCP Servers (For Enhanced Functionality)

#### 1. Filesystem MCP Server
```yaml
name: @modelcontextprotocol/server-filesystem
purpose: Access local templates and existing presentations
configuration:
  allowed_paths:
    - ~/Documents/Templates
    - ~/Documents/Presentations
tools_provided:
  - read_file: Load template files
  - list_directory: Browse available templates
  - write_file: Save structured content (optional)
```

#### 2. Fetch MCP Server
```yaml
name: @modelcontextprotocol/server-fetch
purpose: Retrieve templates or data from web
tools_provided:
  - fetch: Download templates from URLs
  - fetch_markdown: Get web content for slides
use_cases:
  - Download corporate templates
  - Fetch data for evidence slides
  - Import web-based content
```

### 3. Claude API MCP Server
```yaml
name: Claude_Desktop_API_USE_VIA_MCP
source: github.com/mlobo2012/Claude_Desktop_API_USE_VIA_MCP
purpose: Enable Claude Code to invoke Claude API
configuration:
  api_key: ANTHROPIC_API_KEY
  endpoint: Claude API
tools_provided:
  - invoke_claude: Send structured prompts to Claude
  - manage_conversation: Track conversation state
  - system_prompts: Custom prompts for specific tasks
```

## Content Format for Claude

### Structured Content Package
```yaml
slide_request:
  metadata:
    title: Presentation title
    author: Creator name
    template: Template reference (if any)
    delivery: Target location

  structure:
    main_message: Core conclusion/recommendation
    supporting_points:
      - point_1:
          title: Point title
          evidence: Supporting data
      - point_2:
          title: Point title
          evidence: Supporting data
      - point_3:
          title: Point title
          evidence: Supporting data

  formatting:
    style: professional|creative|minimal
    color_scheme: User preference
    include_notes: true|false
```

### Claude Invocation Format
```text
"Create a PowerPoint presentation with the following structure:

Main Message: [Pyramid top]

Supporting Points:
1. [MECE Point 1] - Evidence: [Data]
2. [MECE Point 2] - Evidence: [Data]
3. [MECE Point 3] - Evidence: [Data]

Use template from: [path] (if provided)
Deliver to: [location]"
```

## MCP Configuration

### Required: Claude API Server
```json
{
  "mcpServers": {
    "claude-api": {
      "command": "python",
      "args": ["path/to/claude_api_server.py"],
      "env": {
        "ANTHROPIC_API_KEY": "your-api-key"
      }
    }
  }
}
```

### Optional: Template Access
```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "~/Documents/Templates"
      ]
    },
    "fetch": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
```

### When to Use MCP Servers
- **Filesystem**: User has local template library
- **Fetch**: Templates hosted online
- **Neither**: Using Claude's default templates or creating from scratch

## Error Recovery Strategies

### MCP Connection Failures
1. Check MCP server status
2. Validate configuration
3. Provide fallback instructions
4. Output to clipboard as backup

### File System Issues
1. Check directory permissions
2. Verify path existence
3. Create missing directories
4. Use alternative locations

### Format Conversion Failures
1. Fallback to Markdown output
2. Provide conversion instructions
3. Suggest alternative formats
4. Log detailed errors

## Performance Optimization

### Caching Strategy
- Template caching in memory
- Recent project caching
- Asset reference caching
- MCP connection pooling

### Batch Operations
- Multiple slide writes in transaction
- Bulk asset copying
- Parallel format generation
- Deferred exports

## Security Considerations

### Sandboxing
- Restrict to designated directories
- No system file access
- Validate all paths
- Sanitize user inputs

### Data Protection
- No sensitive data in slides
- Secure temporary files
- Clean up after generation
- Audit file access

## Testing Requirements

### MCP Integration Tests
- Connection establishment
- File creation/reading
- Directory operations
- Error handling

### Format Generation Tests
- Obsidian slide syntax
- HTML structure validation
- PowerPoint compatibility
- Asset embedding

### Performance Tests
- Large presentation handling
- Concurrent generations
- Template loading speed
- MCP throughput