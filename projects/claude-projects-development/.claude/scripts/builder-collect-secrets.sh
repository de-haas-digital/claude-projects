#!/bin/bash

# Claude Projects API Key Setup Script
# Uses standard .env file approach

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
ENV_FILE="$HOME/.claude-projects/.env"
ENV_DIR="$HOME/.claude-projects"

echo -e "${BLUE}🔐 Claude API Key Setup${NC}"
echo "========================"
echo ""
echo -e "${YELLOW}⚠️  IMPORTANT: About the Claude API Key${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo -e "The Claude API key is ${YELLOW}OPTIONAL${NC} and ${YELLOW}SEPARATE${NC} from your Claude Code subscription."
echo ""
echo -e "📝 ${BLUE}What it enables:${NC}"
echo "   • Creating PowerPoint presentations (PPTX files)"
echo "   • Creating Excel spreadsheets (XLSX files)"
echo "   • Advanced document generation features"
echo ""
echo -e "💰 ${YELLOW}Cost Information:${NC}"
echo -e "   • This is a ${RED}PAID API${NC} with per-token charges"
echo "   • Requires purchasing credits at https://console.anthropic.com/settings/keys"
echo -e "   • ${RED}NOT included${NC} in your Claude Code subscription"
echo "   • Typical costs: ~\$3-15 per 1M input tokens"
echo ""
echo -e "✅ ${GREEN}You can skip this if you don't need these features!${NC}"
echo "   The framework works fine without it for most tasks."
echo ""

# Check for existing .env
check_existing() {
    if [[ -f "$ENV_FILE" ]]; then
        echo -e "${YELLOW}📄 Found existing .env file${NC}"

        # Check if it has a Claude API key
        if grep -q "CLAUDE_API_KEY=" "$ENV_FILE" 2>/dev/null; then
            echo "   Contains: CLAUDE_API_KEY"
            echo ""
            echo "Options:"
            echo "  1) Update the existing key"
            echo "  2) Keep the existing key and exit"
            echo ""
            read -p "Choice (1/2): " choice

            case $choice in
                1)
                    echo -e "${BLUE}Updating existing key...${NC}"
                    # Backup existing file
                    cp "$ENV_FILE" "$ENV_FILE.backup.$(date +%Y%m%d%H%M%S)"
                    ;;
                2)
                    echo -e "${GREEN}Keeping existing key. Done!${NC}"
                    exit 0
                    ;;
                *)
                    echo -e "${RED}Invalid choice. Exiting.${NC}"
                    exit 1
                    ;;
            esac
        fi
    fi
}

# Ask if user wants to proceed
confirm_setup() {
    echo -e "${YELLOW}Do you want to set up the Claude API key?${NC}"
    echo ""
    echo "Options:"
    echo -e "  1) ${GREEN}Yes${NC} - I have an API key from https://console.anthropic.com/settings/keys"
    echo -e "  2) ${YELLOW}Skip${NC} - I don't need Excel/PowerPoint features"
    echo -e "  3) ${BLUE}Info${NC} - Tell me more about getting an API key"
    echo ""
    read -p "Choice (1/2/3): " setup_choice

    case $setup_choice in
        1)
            echo -e "${GREEN}Proceeding with API key setup...${NC}"
            echo ""
            ;;
        2)
            echo -e "${GREEN}Skipping API key setup.${NC}"
            echo "The framework will work fine without it!"
            echo "You can run this script again later if needed."
            exit 0
            ;;
        3)
            echo ""
            echo -e "${BLUE}How to get a Claude API key:${NC}"
            echo "1. Go to: https://console.anthropic.com/settings/keys"
            echo "2. Create an account (separate from Claude.ai)"
            echo "3. Add billing/credits (pay-as-you-go)"
            echo "4. Generate an API key (starts with 'sk-ant-')"
            echo ""
            echo "Note: This is a paid service with usage-based pricing."
            echo ""
            read -p "Press Enter to continue or Ctrl+C to exit..."
            confirm_setup
            ;;
        *)
            echo -e "${RED}Invalid choice. Exiting.${NC}"
            exit 1
            ;;
    esac
}

# Collect API key
collect_key() {
    echo "Enter your Claude API Key:"
    echo "(Your input will be masked with asterisks)"
    echo -n "> "

    # Read with asterisk feedback
    API_KEY=""
    while IFS= read -r -s -n1 char; do
        if [[ "$char" == $'\0' ]] || [[ "$char" == $'\n' ]]; then
            break
        elif [[ "$char" == $'\177' ]]; then
            # Handle backspace
            if [[ -n "$API_KEY" ]]; then
                API_KEY="${API_KEY%?}"
                echo -ne "\b \b"
            fi
        else
            API_KEY="${API_KEY}${char}"
            echo -n "*"
        fi
    done
    echo ""
    echo ""

    # Basic validation
    if [[ -z "$API_KEY" ]]; then
        echo -e "${RED}❌ No key provided${NC}"
        exit 1
    fi

    # Check format
    if [[ ! "$API_KEY" =~ ^sk-ant- ]]; then
        echo -e "${YELLOW}⚠️  Warning: Key doesn't start with 'sk-ant-'${NC}"
        echo "Make sure you copied the correct key."
        echo -n "Continue anyway? (y/n): "
        read response
        if [[ "$response" != "y" ]]; then
            exit 1
        fi
    fi

    echo -e "${GREEN}✅ Key received${NC}"
}

# Store in .env file
store_key() {
    echo ""
    echo -e "${BLUE}Storing key in standard .env file...${NC}"

    # Create directory if needed
    mkdir -p "$ENV_DIR"

    # Write to .env file
    echo "# Claude API Key for MCP servers" > "$ENV_FILE"
    echo "CLAUDE_API_KEY=$API_KEY" >> "$ENV_FILE"

    # Set secure permissions
    chmod 600 "$ENV_FILE"

    echo -e "${GREEN}✅ Key stored in: $ENV_FILE${NC}"
}

# Update shell profile
update_shell() {
    echo ""
    echo -e "${BLUE}Setting up automatic loading...${NC}"

    # Detect shell profile
    SHELL_PROFILE="$HOME/.zshrc"
    if [[ "$SHELL" == *"bash"* ]]; then
        SHELL_PROFILE="$HOME/.bashrc"
    fi

    # Check if already configured
    if grep -q "source.*claude-projects/.env" "$SHELL_PROFILE" 2>/dev/null; then
        echo -e "${GREEN}✅ Already configured in $SHELL_PROFILE${NC}"
    else
        # Add to profile
        echo "" >> "$SHELL_PROFILE"
        echo "# Claude API Key" >> "$SHELL_PROFILE"
        echo "if [[ -f $ENV_FILE ]]; then" >> "$SHELL_PROFILE"
        echo "    source $ENV_FILE" >> "$SHELL_PROFILE"
        echo "fi" >> "$SHELL_PROFILE"

        echo -e "${GREEN}✅ Added to $SHELL_PROFILE${NC}"
    fi
}

# Update .mcp.json to use environment variable
update_mcp_config() {
    echo ""
    echo -e "${BLUE}Updating MCP configuration...${NC}"

    MCP_FILE="/Users/stephan/GitHub/claude-projects/.mcp.json"

    if [[ -f "$MCP_FILE" ]]; then
        # Use jq to update just the CLAUDE_API_KEY value
        if command -v jq &> /dev/null; then
            jq '.mcpServers."claude-api".env.CLAUDE_API_KEY = "${CLAUDE_API_KEY}"' "$MCP_FILE" > "$MCP_FILE.tmp" && \
            mv "$MCP_FILE.tmp" "$MCP_FILE"
            echo -e "${GREEN}✅ Updated .mcp.json to use environment variable${NC}"
        else
            echo -e "${YELLOW}⚠️  Please manually update .mcp.json to use \${CLAUDE_API_KEY}${NC}"
        fi
    fi
}

# Show next steps
show_complete() {
    echo ""
    echo -e "${GREEN}🎉 Setup Complete!${NC}"
    echo "=================="
    echo ""
    echo "Your API key is stored in:"
    echo "  $ENV_FILE"
    echo ""
    echo -e "${YELLOW}Next steps:${NC}"
    echo "1. Load the key now:"
    echo -e "   ${GREEN}source $ENV_FILE${NC}"
    echo ""
    echo "2. Restart Claude Code for MCP servers to use the key"
    echo ""
    echo -e "${BLUE}Security:${NC}"
    echo "• Key stored in ~/.claude-projects/.env (outside repo)"
    echo "• File permissions set to 600 (owner only)"
    echo "• Will be loaded automatically on shell startup"
    echo "• MCP servers reference it via \${CLAUDE_API_KEY}"
    echo ""
    echo "To update your key later, run this script again."
}

# Main execution
main() {
    # Check existing setup
    check_existing

    # Ask if user wants to proceed
    confirm_setup

    # Collect the key
    collect_key

    # Store it
    store_key

    # Update shell profile
    update_shell

    # Update MCP config
    update_mcp_config

    # Show completion message
    show_complete
}

# Run main function
main "$@"