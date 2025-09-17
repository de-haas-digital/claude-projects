#!/bin/bash

# Setup script for Claude API MCP Server in Claude Code

echo "🚀 Claude API MCP Server Setup for Claude Code"
echo "=============================================="
echo ""

# Check if API key is provided
if [ -z "$1" ]; then
    echo "⚠️  Please provide your Anthropic API key as an argument:"
    echo "   ./setup-claude-api-mcp.sh sk-ant-api03-..."
    echo ""
    echo "📝 To get an API key:"
    echo "   1. Go to https://console.anthropic.com/"
    echo "   2. Navigate to API Keys section"
    echo "   3. Create a new key"
    echo ""
    exit 1
fi

API_KEY=$1

# Update the .mcp.json with the actual API key
echo "📝 Updating .mcp.json configuration..."
cat > /Users/stephan/GitHub/claude-projects/.mcp.json << EOF
{
  "mcpServers": {
    "claude-api": {
      "command": "node",
      "args": ["/Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP/build/index.js"],
      "env": {
        "ANTHROPIC_API_KEY": "${API_KEY}"
      }
    }
  }
}
EOF

echo "✅ Configuration updated!"
echo ""
echo "🎯 MCP Server is now configured for Claude Code"
echo ""
echo "📋 Available MCP tools:"
echo "   - send-message: Send messages to Claude via API"
echo ""
echo "🔧 Usage in Claude Code:"
echo "   The MCP server will be available when you're in the claude-projects directory"
echo "   You can test it by using the mcp tool in any agent or directly"
echo ""
echo "💡 To test the connection:"
echo "   1. Restart Claude Code (if it's running)"
echo "   2. Navigate to /Users/stephan/GitHub/claude-projects"
echo "   3. The MCP tools should appear in the tools list"
echo ""
echo "⚠️  Security Note:"
echo "   Your API key is stored in .mcp.json"
echo "   Consider adding .mcp.json to .gitignore to avoid committing it"