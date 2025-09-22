#!/bin/bash
# Claude Projects Domain Selector
# Interactive domain selection with automatic output-style loading

set -e

# Configuration
CLAUDE_PROJECTS_ROOT="${CLAUDE_PROJECTS_ROOT:-$HOME/GitHub/claude-projects}"
CLAUDE_CMD=""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Show ASCII art header
show_header() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║      ${BLUE}PROJECTS with claude code${CYAN}         ║${NC}"
    echo -e "${CYAN}║         ${MAGENTA}Domain Selector v1.0${CYAN}           ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
    echo
}

# Detect available domains
detect_domains() {
    local domains=()
    local projects_dir="$CLAUDE_PROJECTS_ROOT/projects"

    if [[ -d "$projects_dir" ]]; then
        for dir in "$projects_dir"/*; do
            if [[ -f "$dir/CLAUDE.md" ]]; then
                domain_name=$(basename "$dir")
                domains+=("$domain_name")
            fi
        done
    fi

    echo "${domains[@]}"
}

# Get output style from domain's CLAUDE.md
get_output_style() {
    local domain=$1
    local claude_md="$CLAUDE_PROJECTS_ROOT/projects/$domain/CLAUDE.md"

    if [[ -f "$claude_md" ]]; then
        # Look for **Style:** or **Output-Style:** patterns
        style=$(grep -E "^\*\*Style:?\*\*|^\*\*Output-Style:?\*\*" "$claude_md" 2>/dev/null |
                sed 's/\*\*[^:]*:\*\*//' |
                sed 's/\*\*//g' |
                sed 's/Style://' |
                xargs)

        # Return style or domain name as fallback
        echo "${style:-$domain}"
    else
        echo "$domain"
    fi
}

# Display interactive menu
display_menu() {
    local domains=($@)

    echo -e "${GREEN}Available Domains:${NC}"
    echo "──────────────────"

    local i=1
    for domain in "${domains[@]}"; do
        printf "  ${YELLOW}%2d)${NC} %s\n" "$i" "$domain"
        ((i++))
    done

    echo ""
    echo -e "  ${YELLOW}Enter)${NC} Framework Root"
    echo -e "  ${YELLOW}Q)${NC}     Quit"
    echo ""
    echo -ne "${GREEN}Select domain (1-$((i-1))): ${NC}"
}

# Setup Claude Code path
setup_claude_path() {
    # Try multiple possible locations
    local claude_locations=(
        "/usr/local/bin/claude"
        "$HOME/.npm-global/bin/claude"
        "$HOME/.local/bin/claude"
        "/opt/homebrew/bin/claude"
        "$(npm config get prefix 2>/dev/null)/bin/claude"
    )

    for location in "${claude_locations[@]}"; do
        if [[ -x "$location" ]]; then
            CLAUDE_CMD="$location"
            return 0
        fi
    done

    # Fallback to PATH search
    if command -v claude &>/dev/null; then
        CLAUDE_CMD="claude"
        return 0
    fi

    # Try claude-code as alternative
    if command -v claude-code &>/dev/null; then
        CLAUDE_CMD="claude-code"
        return 0
    fi

    return 1
}

# Launch Claude with selected domain and style
launch_claude_with_style() {
    local domain=$1
    local style=$2

    # Navigate to appropriate directory
    if [[ -n "$domain" ]]; then
        cd "$CLAUDE_PROJECTS_ROOT/projects/$domain"
    else
        cd "$CLAUDE_PROJECTS_ROOT"
    fi

    # Create settings for output-style if specified
    if [[ -n "$style" ]] && [[ "$style" != "$domain" ]]; then
        mkdir -p .claude
        cat > .claude/settings.local.json <<EOF
{
    "outputStyle": "$style"
}
EOF
    fi

    # Display launch information
    echo ""
    echo -e "${GREEN}Launching Claude Code...${NC}"
    echo -e "Domain: ${BLUE}${domain:-Framework Root}${NC}"
    echo -e "Style: ${MAGENTA}${style:-default}${NC}"
    echo "──────────────────────────"
    echo ""

    # Setup PATH to include node locations
    export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.npm-global/bin:$HOME/.local/bin:$PATH"

    # Launch Claude Code
    exec "$CLAUDE_CMD"
}

# Main execution
main() {
    # Navigate to Claude Projects root
    cd "$CLAUDE_PROJECTS_ROOT"

    # Setup PATH first for node access
    export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.npm-global/bin:$HOME/.local/bin:$PATH"

    # Setup Claude path
    if ! setup_claude_path; then
        echo -e "${RED}Error: Claude Code not found${NC}"
        echo "Install with: npm install -g @anthropic-ai/claude-code"
        echo ""
        echo "Starting bash shell instead..."
        exec /bin/bash
    fi

    # Detect available domains
    domains=($(detect_domains))

    # Interactive loop
    while true; do
        show_header
        display_menu "${domains[@]}"
        read -r selection

        case "$selection" in
            q|Q)
                echo -e "${GREEN}Goodbye!${NC}"
                exit 0
                ;;
            "")
                # Enter pressed - go to framework root
                launch_claude_with_style "" "framework"
                ;;
            [1-9]|[1-9][0-9])
                # Numeric selection
                if [[ $selection -le ${#domains[@]} ]]; then
                    domain="${domains[$((selection-1))]}"
                    style=$(get_output_style "$domain")
                    launch_claude_with_style "$domain" "$style"
                else
                    echo -e "${RED}Invalid selection${NC}"
                    sleep 1
                fi
                ;;
            *)
                echo -e "${RED}Invalid selection${NC}"
                sleep 1
                ;;
        esac
    done
}

# Run main function
main "$@"