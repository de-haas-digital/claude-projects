# MCP (Model Context Protocol) Capabilities Research

## Overview
MCP is an open standard from Anthropic enabling secure, two-way connections between AI assistants and data sources/tools.

## File System Capabilities

### Available MCP Tools
- **read_file**: Read file contents
- **read_multiple_files**: Process multiple files simultaneously
- **write_file**: Create new files or overwrite existing
- **edit_file**: Selective edits with pattern matching
- **create_directory**: Create directories with parent creation
- **list_directory**: Show directory contents with type prefixes

### Key Features
- **Sandboxed Operations**: Restricted to predefined directories
- **Permission-Driven**: Requires explicit configuration
- **Full Path Requirements**: Operations require complete file paths
- **Read-Only Mounts**: Support for sensitive locations

## Integration Requirements

### Setup
1. Node.js required for MCP servers
2. Configure `claude_desktop_config.json`
3. Specify accessible directories
4. Restart Claude Desktop to activate

### Security Model
- Directory-based sandboxing
- No unauthorized access outside configured paths
- Explicit permission grants in configuration
- Support for read-only and read-write mounts

## Slide Creation Applications

### Direct File Generation
- **PowerPoint**: Generate .pptx files via python-pptx integration
- **Obsidian Slides**: Create .md files with slide syntax
- **HTML Presentations**: Generate reveal.js or similar formats

### MCP Server Architecture
```
Claude Agent → MCP Client → MCP Server → File System
                          ↓
                    Sandboxed Operations
```

### Implementation Strategy
1. Use MCP write_file for initial creation
2. Use edit_file for iterative refinement
3. Support multiple output formats
4. Maintain version control compatibility

## Current Limitations
- Desktop-only (no remote hosts yet)
- Requires local MCP server setup
- Configuration per Claude Desktop instance
- No built-in PowerPoint libraries (need integration)

## Recommended Approach
1. Start with Markdown/Obsidian format (native support)
2. Add PowerPoint via python-pptx bridge
3. Use MCP for file operations
4. Implement format converters as needed