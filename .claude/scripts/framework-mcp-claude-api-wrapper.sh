#!/bin/bash

# MCP Claude API Wrapper
# Loads environment variables before starting the MCP server

# Load the API key from .env
if [[ -f "$HOME/.claude-projects/.env" ]]; then
    source "$HOME/.claude-projects/.env"
fi

# Check if key is loaded
if [[ -z "$CLAUDE_API_KEY" ]]; then
    echo "Error: CLAUDE_API_KEY not found in ~/.claude-projects/.env" >&2
    exit 1
fi

# Export for the MCP server (this custom server expects ANTHROPIC_API_KEY)
export ANTHROPIC_API_KEY="$CLAUDE_API_KEY"
export CLAUDE_API_KEY

# Start the actual MCP server with all arguments
# Using the custom Claude Desktop API MCP server
exec node /Users/stephan/GitHub/Claude_Desktop_API_USE_VIA_MCP/build/index.js "$@"