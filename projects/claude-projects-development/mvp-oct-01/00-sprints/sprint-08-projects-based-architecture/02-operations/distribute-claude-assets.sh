#!/bin/bash

# Domain-Specific .claude Asset Distribution Script
# Sprint 08: Projects-Based Architecture
#
# This script distributes .claude components to domain-specific directories
# based on the architectural rules defined in the distribution design.

set -e

# Configuration
CLAUDE_ROOT="${CLAUDE_ROOT:-/Users/stephan/GitHub/claude-projects}"
SOURCE_CLAUDE="$CLAUDE_ROOT/.claude"
PROJECTS_DIR="$CLAUDE_ROOT/projects"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Function to print colored output
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

# Function to display usage
usage() {
    cat << EOF
Usage: $0 [DOMAIN] [OPTIONS]

Distribute .claude assets to domain-specific directories.

ARGUMENTS:
    DOMAIN          The domain to distribute to (e.g., deep-research, claude-projects-development)
                   If not specified, distributes to all domains

OPTIONS:
    --dry-run       Show what would be done without making changes
    --force         Remove existing .claude directory before distributing
    --validate      Validate the distribution after copying
    --all           Distribute to all domains (default if no domain specified)
    -h, --help      Show this help message

EXAMPLES:
    $0 deep-research                    # Distribute to deep-research domain
    $0 --all                            # Distribute to all domains
    $0 deep-research --dry-run         # Preview distribution without changes
    $0 deep-research --force           # Clean and redistribute

EOF
}

# Parse arguments
DOMAIN=""
DRY_RUN=false
FORCE=false
VALIDATE=false
DISTRIBUTE_ALL=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --force)
            FORCE=true
            shift
            ;;
        --validate)
            VALIDATE=true
            shift
            ;;
        --all)
            DISTRIBUTE_ALL=true
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        -*)
            log_error "Unknown option: $1"
            ;;
        *)
            if [ -z "$DOMAIN" ]; then
                DOMAIN="$1"
            else
                log_error "Multiple domains specified. Use --all for all domains."
            fi
            shift
            ;;
    esac
done

# If no domain specified, distribute to all
if [ -z "$DOMAIN" ] || [ "$DISTRIBUTE_ALL" = true ]; then
    DISTRIBUTE_ALL=true
fi

# Function to get domain-specific output-style
get_output_style() {
    local domain="$1"
    case "$domain" in
        "deep-research")
            echo "deep-research.md"
            ;;
        "claude-projects-development")
            echo "claude-projects-builder.md"
            ;;
        "app-prototyping")
            echo "app-prototyping-rapid.md"
            ;;
        *)
            # Check if a matching output-style exists
            if [ -f "$SOURCE_CLAUDE/output-styles/${domain}.md" ]; then
                echo "${domain}.md"
            else
                echo ""
            fi
            ;;
    esac
}

# Function to distribute to a single domain
distribute_to_domain() {
    local domain="$1"
    local domain_path="$PROJECTS_DIR/$domain"
    local target_claude="$domain_path/.claude"

    log_info "Processing domain: $domain"

    # Check if domain directory exists
    if [ ! -d "$domain_path" ]; then
        log_warning "Domain directory does not exist: $domain_path"
        return 1
    fi

    # Handle existing .claude directory
    if [ -e "$target_claude" ]; then
        if [ -L "$target_claude" ]; then
            log_info "Found symlink at $target_claude"
            if [ "$FORCE" = true ]; then
                if [ "$DRY_RUN" = false ]; then
                    rm "$target_claude"
                    log_info "Removed existing symlink"
                else
                    log_info "[DRY-RUN] Would remove symlink"
                fi
            else
                log_error "Symlink exists. Use --force to replace it."
            fi
        elif [ -d "$target_claude" ]; then
            if [ "$FORCE" = true ]; then
                if [ "$DRY_RUN" = false ]; then
                    rm -rf "$target_claude"
                    log_info "Removed existing .claude directory"
                else
                    log_info "[DRY-RUN] Would remove existing .claude directory"
                fi
            else
                log_warning ".claude directory exists. Use --force to replace it."
                return 1
            fi
        fi
    fi

    # Create target structure
    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_claude"/{output-styles,agents,hooks,commands}
    else
        log_info "[DRY-RUN] Would create $target_claude with subdirectories"
    fi

    # Distribute output-styles
    local style=$(get_output_style "$domain")
    if [ -n "$style" ] && [ -f "$SOURCE_CLAUDE/output-styles/$style" ]; then
        if [ "$DRY_RUN" = false ]; then
            cp "$SOURCE_CLAUDE/output-styles/$style" "$target_claude/output-styles/"
        fi
        log_success "Distributed output-style: $style"
    else
        log_warning "No specific output-style found for $domain"
    fi

    # Always include documentation-writer as it's general purpose
    if [ -f "$SOURCE_CLAUDE/output-styles/documentation-writer.md" ]; then
        if [ "$DRY_RUN" = false ]; then
            cp "$SOURCE_CLAUDE/output-styles/documentation-writer.md" "$target_claude/output-styles/"
        fi
        log_success "Included general output-style: documentation-writer.md"
    fi

    # Distribute agents
    local agent_prefix=""
    case "$domain" in
        "deep-research")
            agent_prefix="deep-research-"
            ;;
        "claude-projects-development")
            agent_prefix="claude-projects-"
            ;;
        "app-prototyping")
            agent_prefix="app-prototyping-"
            ;;
    esac

    if [ -n "$agent_prefix" ]; then
        local agent_count=0
        for agent in "$SOURCE_CLAUDE/agents/${agent_prefix}"*.md; do
            if [ -f "$agent" ]; then
                if [ "$DRY_RUN" = false ]; then
                    cp "$agent" "$target_claude/agents/"
                fi
                ((agent_count++))
            fi
        done
        log_success "Distributed $agent_count domain-specific agents"
    fi

    # Always include validation and test agents (they're universal)
    for universal_agent in "claude-projects-validation-specialist.md" "claude-projects-test-runner.md"; do
        if [ -f "$SOURCE_CLAUDE/agents/$universal_agent" ]; then
            if [ "$DRY_RUN" = false ]; then
                cp "$SOURCE_CLAUDE/agents/$universal_agent" "$target_claude/agents/"
            fi
            log_success "Included universal agent: $universal_agent"
        fi
    done

    # Distribute hooks
    # First, copy all framework hooks (they're needed everywhere)
    local framework_hook_count=0
    for hook in "$SOURCE_CLAUDE/hooks/"*-framework-*.sh; do
        if [ -f "$hook" ]; then
            if [ "$DRY_RUN" = false ]; then
                cp "$hook" "$target_claude/hooks/"
            fi
            ((framework_hook_count++))
        fi
    done
    log_success "Distributed $framework_hook_count framework hooks"

    # Then, copy domain-specific hooks
    local domain_hook_prefix=""
    case "$domain" in
        "deep-research")
            domain_hook_prefix="research"
            ;;
        "claude-projects-development")
            domain_hook_prefix="builder"
            ;;
    esac

    if [ -n "$domain_hook_prefix" ]; then
        local domain_hook_count=0
        for hook in "$SOURCE_CLAUDE/hooks/"*-"${domain_hook_prefix}"-*.sh; do
            if [ -f "$hook" ]; then
                if [ "$DRY_RUN" = false ]; then
                    cp "$hook" "$target_claude/hooks/"
                fi
                ((domain_hook_count++))
            fi
        done
        if [ $domain_hook_count -gt 0 ]; then
            log_success "Distributed $domain_hook_count domain-specific hooks"
        fi
    fi

    # Distribute commands
    # First, copy framework-level commands
    for cmd in "$SOURCE_CLAUDE/commands/"*.md; do
        if [ -f "$cmd" ]; then
            if [ "$DRY_RUN" = false ]; then
                cp "$cmd" "$target_claude/commands/"
            fi
        fi
    done
    log_success "Distributed framework commands"

    # Then, copy domain-specific command subdirectories
    if [ -d "$SOURCE_CLAUDE/commands/$domain" ]; then
        if [ "$DRY_RUN" = false ]; then
            cp -r "$SOURCE_CLAUDE/commands/$domain" "$target_claude/commands/"
        fi
        log_success "Distributed domain-specific commands directory"
    fi

    # Generate settings.json
    generate_settings "$domain" "$target_claude"

    log_success "Distribution complete for $domain"

    # Validate if requested
    if [ "$VALIDATE" = true ] && [ "$DRY_RUN" = false ]; then
        validate_distribution "$domain" "$target_claude"
    fi
}

# Function to generate domain-specific settings.json
generate_settings() {
    local domain="$1"
    local target_claude="$2"

    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY-RUN] Would generate settings.json for $domain"
        return
    fi

    # Start with base settings
    cat > "$target_claude/settings.json" << 'EOF'
{
  "version": "1.0.0",
  "description": "Domain-specific Claude configuration",
EOF

    # Add domain info
    echo "  \"domain\": \"$domain\"," >> "$target_claude/settings.json"

    # Add hooks configuration (only hooks that exist in this domain)
    echo "  \"hooks\": {" >> "$target_claude/settings.json"

    local first_hook=true
    for hook_file in "$target_claude/hooks/"*.sh; do
        if [ -f "$hook_file" ]; then
            local hook_name=$(basename "$hook_file" .sh)
            local hook_type=$(echo "$hook_name" | cut -d'-' -f1)
            local hook_event=$(echo "$hook_name" | cut -d'-' -f2-)

            if [ "$first_hook" = false ]; then
                echo "," >> "$target_claude/settings.json"
            fi
            echo -n "    \"$hook_type\": {\"$hook_event\": \"hooks/$hook_name.sh\"}" >> "$target_claude/settings.json"
            first_hook=false
        fi
    done

    echo "" >> "$target_claude/settings.json"
    echo "  }," >> "$target_claude/settings.json"

    # Add commands configuration
    echo "  \"commands\": {" >> "$target_claude/settings.json"
    echo "    \"searchPaths\": [\"commands\"]" >> "$target_claude/settings.json"
    echo "  }" >> "$target_claude/settings.json"
    echo "}" >> "$target_claude/settings.json"

    log_success "Generated settings.json for $domain"
}

# Function to validate distribution
validate_distribution() {
    local domain="$1"
    local target_claude="$2"

    log_info "Validating distribution for $domain..."

    local has_errors=false

    # Check directory structure
    for dir in output-styles agents hooks commands; do
        if [ ! -d "$target_claude/$dir" ]; then
            log_error "Missing directory: $dir"
            has_errors=true
        fi
    done

    # Check for at least one output-style
    if [ -z "$(ls -A "$target_claude/output-styles" 2>/dev/null)" ]; then
        log_warning "No output-styles found"
    fi

    # Check for framework hooks
    if [ -z "$(ls "$target_claude/hooks/"*-framework-*.sh 2>/dev/null)" ]; then
        log_error "No framework hooks found"
        has_errors=true
    fi

    # Check settings.json
    if [ ! -f "$target_claude/settings.json" ]; then
        log_error "Missing settings.json"
        has_errors=true
    fi

    if [ "$has_errors" = false ]; then
        log_success "Validation passed for $domain"
    else
        log_error "Validation failed for $domain"
    fi
}

# Function to get all domains
get_all_domains() {
    local domains=()
    for domain_dir in "$PROJECTS_DIR"/*/; do
        if [ -d "$domain_dir" ]; then
            local domain_name=$(basename "$domain_dir")
            if [[ "$domain_name" != "_"* ]] && [[ "$domain_name" != "."* ]]; then
                domains+=("$domain_name")
            fi
        fi
    done
    echo "${domains[@]}"
}

# Main execution
main() {
    log_info "Claude Asset Distribution Script"
    log_info "Source: $SOURCE_CLAUDE"

    # Check source directory
    if [ ! -d "$SOURCE_CLAUDE" ]; then
        log_error "Source .claude directory not found: $SOURCE_CLAUDE"
    fi

    if [ "$DISTRIBUTE_ALL" = true ]; then
        log_info "Distributing to all domains..."
        local all_domains=($(get_all_domains))

        if [ ${#all_domains[@]} -eq 0 ]; then
            log_error "No domains found in $PROJECTS_DIR"
        fi

        for domain in "${all_domains[@]}"; do
            echo ""
            distribute_to_domain "$domain"
        done

        echo ""
        log_success "Distribution complete for all domains"
    else
        distribute_to_domain "$DOMAIN"
    fi
}

# Run main function
main