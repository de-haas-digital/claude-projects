#!/bin/bash
# claude-domain-selector.sh
# Interactive domain selector with automatic output-style loading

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

show_header() {
    cat << 'EOF'
╔════════════════════════════════════════╗
║      PROJECTS with claude code         ║
║         Domain Selector v1.0           ║
╚════════════════════════════════════════╝
EOF
}

detect_domains() {
    local domains=()
    local projects_dir="$CLAUDE_PROJECTS_ROOT/projects"
    
    if [[ ! -d "$projects_dir" ]]; then
        echo "projects"
        return
    fi
    
    for dir in "$projects_dir"/*; do
        if [[ -d "$dir" && -f "$dir/CLAUDE.md" ]]; then
            domain_name=$(basename "$dir")
            domains+=("$domain_name")
        fi
    done
    
    printf '%s\n' "${domains[@]}"
}

get_output_style() {
    local domain=$1
    local claude_md="$CLAUDE_PROJECTS_ROOT/projects/$domain/CLAUDE.md"
    
    if [[ -f "$claude_md" ]]; then
        style=$(grep -E "^\*\*Style:\*\*" "$claude_md" | sed 's/\*\*Style:\*\*//' | xargs || echo "")
        echo "${style:-$domain}"
    else
        echo "$domain"
    fi
}

setup_claude_path() {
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
    
    if command -v claude &>/dev/null; then
        CLAUDE_CMD="claude"
        return 0
    fi
    
    return 1
}

display_menu() {
    clear
    show_header
    echo ""
    
    local domains
    readarray -t domains < <(detect_domains)
    
    echo "Available Domains:"
    echo "──────────────────"
    
    local i=1
    for domain in "${domains[@]}"; do
        if [[ "$domain" != "projects" ]]; then
            style=$(get_output_style "$domain")
            printf "  %d) %-30s [%s]\n" "$i" "$domain" "$style"
            ((i++))
        fi
    done
    
    echo ""
    echo "  Enter) Framework Root"
    echo "  Q)     Quit"
    echo ""
    echo -n "Select domain (1-$((i-1))): "
}

launch_claude_with_style() {
    local domain=$1
    local style=$2
    
    # Set working directory
    if [[ -n "$domain" ]]; then
        cd "$CLAUDE_PROJECTS_ROOT/projects/$domain"
    else
        cd "$CLAUDE_PROJECTS_ROOT"
    fi
    
    # Create temporary settings if needed
    if [[ -n "$style" ]]; then
        mkdir -p .claude
        cat > .claude/settings.local.json <<EOF
{
    "outputStyle": "$style"
}
EOF
    fi
    
    # Launch Claude Code
    echo "Launching Claude Code..."
    echo "Domain: ${domain:-Framework Root}"
    echo "Style: ${style:-default}"
    echo "──────────────────────────"
    
    exec "$CLAUDE_CMD"
}

main() {
    # Setup environment
    setup_claude_path || {
        echo -e "${RED}Error: Claude Code not found${NC}"
        echo "Install with: npm install -g @anthropic-ai/claude-code"
        exit 1
    }
    
    # Interactive selection loop
    while true; do
        display_menu
        
        local domains
        readarray -t domains < <(detect_domains)
        
        read -r selection
        
        case "$selection" in
            q|Q)
                echo "Goodbye!"
                exit 0
                ;;
            "")
                launch_claude_with_style "" "claude-projects"
                ;;
            [1-9]|[1-9][0-9])
                local filtered_domains=()
                for domain in "${domains[@]}"; do
                    if [[ "$domain" != "projects" ]]; then
                        filtered_domains+=("$domain")
                    fi
                done
                
                if [[ $selection -le ${#filtered_domains[@]} ]]; then
                    domain="${filtered_domains[$((selection-1))]}"
                    style=$(get_output_style "$domain")
                    launch_claude_with_style "$domain" "$style"
                else
                    echo "Invalid selection"
                    sleep 1
                fi
                ;;
            *)
                echo "Invalid selection"
                sleep 1
                ;;
        esac
    done
}

# Run main function
main "$@"
