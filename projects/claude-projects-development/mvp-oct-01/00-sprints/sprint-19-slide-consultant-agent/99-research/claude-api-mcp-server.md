# Claude API MCP Server Research

## The Solution: Claude_Desktop_API_USE_VIA_MCP

Repository: `github.com/mlobo2012/Claude_Desktop_API_USE_VIA_MCP`

### What It Does
- Provides MCP server that allows Claude Desktop/Code to invoke Claude API
- Enables one Claude instance to call another Claude instance
- Bypasses limitations by using direct API access
- Supports custom system prompts and conversation management

### How It Works
```
Claude Code (Slide Consultant Agent)
        ↓
    MCP Protocol
        ↓
Claude API MCP Server
        ↓
    Anthropic API
        ↓
Claude Instance (with file creation)
        ↓
PowerPoint/Obsidian Files
```

### Key Features
- Direct API calls to Claude
- System prompts support
- Conversation tracking
- Extended context windows
- No Professional Plan limitations

## Configuration

### Installation
```bash
# Clone the server
git clone https://github.com/mlobo2012/Claude_Desktop_API_USE_VIA_MCP.git

# Install dependencies
pip install -r requirements.txt

# Configure API key
echo "ANTHROPIC_API_KEY=your_key" > .env
```

### Claude Desktop Config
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

## Usage Pattern for Slide Consultant

### Agent Invokes Claude for PowerPoint
```python
# The Slide Consultant agent structures content
pyramid_content = structure_with_pyramid_principles(user_input)

# Then uses MCP to call Claude API
mcp_claude_api.invoke({
    "conversation_id": "slide-creation",
    "system_prompt": "You are an expert at creating PowerPoint presentations",
    "message": f"""
        Create a PowerPoint presentation with this structure:
        {pyramid_content}
        Template: {template_path}
        Delivery: {delivery_location}
    """
})

# Claude API instance creates the PowerPoint file
```

## Additional MCP Servers (Optional)

### For Template Access
- **Filesystem MCP**: Load local templates
- **Fetch MCP**: Download web templates

### Complete Architecture
```
User Request
    ↓
Slide Consultant Agent (Claude Code)
    ├── Structures content (pyramid principles)
    ├── Validates MECE compliance
    ├── [Optional] Loads template via Filesystem/Fetch MCP
    └── Invokes Claude API via MCP
            ↓
        Claude Instance
            ├── Receives structured content
            ├── Applies template
            ├── Creates PowerPoint
            └── Delivers to specified location
```

## Benefits
1. **Separation of Concerns**:
   - Agent handles structure/validation
   - Claude API handles file creation

2. **Leverages Strengths**:
   - Claude Code for logic/validation
   - Claude Web for native file creation

3. **Flexible Architecture**:
   - Can swap API providers
   - Can add more MCP servers as needed