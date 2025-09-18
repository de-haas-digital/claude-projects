#!/bin/bash

# Commit to Remote Repositories
# Intelligent distribution of changes to appropriate GitHub repositories
# Based on MANIFEST rules and existing classification system

set -e

# Configuration
REPO_ROOT="${HOME}/GitHub/claude-projects"
SCRIPTS_DIR="$REPO_ROOT/.claude/scripts"
MANIFEST_PROCESSOR="$SCRIPTS_DIR/manifest-processor.sh"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

# Repository mapping based on Sprint 24 architecture
# Note: Using simple variables instead of associative array for compatibility
FRAMEWORK_TYPE="public"
BUILDER_TYPE="private"
PROJECTS_TYPE="private"

# Logging function
log_action() {
    local level="$1"
    local message="$2"
    case "$level" in
        INFO) echo -e "${BLUE}[INFO]${NC} $message" ;;
        SUCCESS) echo -e "${GREEN}[SUCCESS]${NC} $message" ;;
        WARNING) echo -e "${YELLOW}[WARNING]${NC} $message" ;;
        ERROR) echo -e "${RED}[ERROR]${NC} $message" ;;
        *) echo "$message" ;;
    esac
}

# Check if git remotes are configured
check_remotes() {
    local missing_remotes=()

    for remote in framework builder projects; do
        if ! git remote get-url "$remote" >/dev/null 2>&1; then
            missing_remotes+=("$remote")
        fi
    done

    if [ ${#missing_remotes[@]} -gt 0 ]; then
        log_action WARNING "Missing git remotes: ${missing_remotes[*]}"
        log_action INFO "Add remotes with:"
        for remote in "${missing_remotes[@]}"; do
            case "$remote" in
                framework)
                    echo "  git remote add framework https://github.com/claude-projects/framework"
                    ;;
                builder)
                    echo "  git remote add builder https://github.com/claude-projects/builder"
                    ;;
                projects)
                    echo "  git remote add projects https://github.com/claude-projects/projects"
                    ;;
            esac
        done
        return 1
    fi
    return 0
}

# Classify file to determine target repository
classify_file() {
    local file="$1"
    local classification=""

    # Use manifest processor if available
    if [[ -x "$MANIFEST_PROCESSOR" ]]; then
        classification=$("$MANIFEST_PROCESSOR" classify "$file" 2>/dev/null || echo "unknown")
    fi

    # Framework repository files (public)
    if [[ "$file" == "README.md" ]] || \
       [[ "$file" == "CLAUDE.md" ]] || \
       [[ "$file" == ".mcp.json" ]] || \
       [[ "$file" == "MCP-SETUP.md" ]] || \
       [[ "$file" == ".claude/hooks/universal-"* ]] || \
       [[ "$file" == ".claude/hooks/framework-"* ]] || \
       [[ "$file" == ".claude/hooks/"*"-framework-"* ]] || \
       [[ "$file" == ".claude/output-styles/framework.md" ]] || \
       [[ "$file" == ".claude/agents/framework-"* ]] || \
       [[ "$file" == ".claude/commands/help.md" ]] || \
       [[ "$file" == ".claude/commands/status.md" ]]; then
        echo "framework"
        return
    fi

    # Builder repository files (private)
    if [[ "$file" == "docs/BUILDER.md" ]] || \
       [[ "$file" == ".claude/agents/claude-projects-"* ]] || \
       [[ "$file" == ".claude/agents/"*"-specialist.md" ]] || \
       [[ "$file" == ".claude/output-styles/claude-projects-builder.md" ]] || \
       [[ "$file" == ".claude/hooks/claude-projects-development-"* ]] || \
       [[ "$file" == ".claude/hooks/"*"-claude-projects-development-"* ]] || \
       [[ "$file" == ".claude/commands/builder-"* ]]; then
        echo "builder"
        return
    fi

    # Projects repository files (private)
    if [[ "$file" == "docs/PROJECTS.md" ]] || \
       [[ "$file" == "projects/deep-research/example-"* ]] || \
       [[ "$file" == "projects/app-prototyping/example-"* ]] || \
       [[ "$file" == "projects/lean-canvas/example-"* ]] || \
       [[ "$file" == ".claude/agents/deep-research-"* ]] || \
       [[ "$file" == ".claude/output-styles/deep-research.md" ]] || \
       [[ "$file" == ".claude/output-styles/app-prototyping-"* ]] || \
       [[ "$file" == ".claude/hooks/"*"-research-"* ]] || \
       [[ "$file" == ".claude/hooks/"*"-canvas-"* ]]; then
        echo "projects"
        return
    fi

    # Check classification from manifest processor
    case "$classification" in
        "public:framework"|"public:universal")
            echo "framework"
            ;;
        "private:claude-projects-development")
            echo "builder"
            ;;
        "public:deep-research"|"public:app-prototyping"|"public:canvas")
            echo "projects"
            ;;
        *)
            echo "none"
            ;;
    esac
}

# Get changed files
get_changed_files() {
    # Get both staged and unstaged changes
    git status --porcelain | awk '{print $2}'
}

# Group files by repository
group_files_by_repo() {
    local framework_files=""
    local builder_files=""
    local projects_files=""

    while IFS= read -r file; do
        if [[ -n "$file" ]]; then
            local repo=$(classify_file "$file")
            case "$repo" in
                framework)
                    framework_files+="$file "
                    ;;
                builder)
                    builder_files+="$file "
                    ;;
                projects)
                    projects_files+="$file "
                    ;;
            esac
        fi
    done < <(get_changed_files)

    # Output grouped files
    [[ -n "$framework_files" ]] && echo "framework:$framework_files"
    [[ -n "$builder_files" ]] && echo "builder:$builder_files"
    [[ -n "$projects_files" ]] && echo "projects:$projects_files"
}

# Create and push commits for each repository
commit_to_repository() {
    local repo="$1"
    local files="$2"
    local commit_message="$3"

    # Check if remote exists
    if ! git remote get-url "$repo" >/dev/null 2>&1; then
        log_action ERROR "Remote '$repo' not configured"
        return 1
    fi

    # Stage files for this repository
    log_action INFO "Staging files for $repo repository..."
    for file in $files; do
        if [[ -f "$file" ]]; then
            git add "$file"
            echo "  + $file"
        fi
    done

    # Create commit
    if [[ -n "$(git diff --cached --name-only)" ]]; then
        log_action INFO "Creating commit for $repo..."
        git commit -m "$commit_message

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>"

        # Push to remote
        log_action INFO "Pushing to $repo remote..."
        if git push "$repo" main 2>&1; then
            log_action SUCCESS "Successfully pushed to $repo"
        else
            log_action WARNING "Failed to push to $repo (may need to pull first)"
        fi
    else
        log_action INFO "No changes to commit for $repo"
    fi
}

# Main function
main() {
    local commit_message="${1:-Update framework components}"
    local dry_run=false

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --dry-run)
                dry_run=true
                shift
                ;;
            --help)
                echo "Usage: $0 [commit message] [--dry-run]"
                echo ""
                echo "Intelligently commits and pushes changes to appropriate GitHub repositories"
                echo "based on MANIFEST rules and file classification."
                echo ""
                echo "Options:"
                echo "  --dry-run    Show what would be done without making changes"
                echo "  --help       Show this help message"
                echo ""
                echo "Examples:"
                echo "  $0 'feat: Add new documentation'"
                echo "  $0 'fix: Update hook permissions' --dry-run"
                exit 0
                ;;
            *)
                if [[ -z "$commit_message" ]]; then
                    commit_message="$1"
                fi
                shift
                ;;
        esac
    done

    log_action INFO "Starting intelligent commit distribution..."

    # Check prerequisites
    if ! check_remotes; then
        log_action ERROR "Please configure missing remotes before proceeding"
        exit 1
    fi

    # Analyze changes
    log_action INFO "Analyzing changed files..."
    local grouped_files=$(group_files_by_repo)

    if [[ -z "$grouped_files" ]]; then
        log_action INFO "No changes to distribute"
        exit 0
    fi

    # Show distribution plan
    echo -e "\n${CYAN}Distribution Plan:${NC}"
    echo "─────────────────────────────"
    while IFS=: read -r repo files; do
        echo -e "${BLUE}$repo${NC} repository:"
        for file in $files; do
            echo "  • $file"
        done
    done <<< "$grouped_files"
    echo "─────────────────────────────"

    if [[ "$dry_run" == true ]]; then
        log_action INFO "Dry run complete. No changes were made."
        exit 0
    fi

    # Confirm with user
    echo -e "\n${YELLOW}Commit message:${NC} $commit_message"
    read -p "Proceed with commits? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        log_action INFO "Aborted by user"
        exit 0
    fi

    # Process each repository
    while IFS=: read -r repo files; do
        commit_to_repository "$repo" "$files" "$commit_message"
    done <<< "$grouped_files"

    log_action SUCCESS "Distribution complete!"

    # Show status
    echo -e "\n${CYAN}Current Status:${NC}"
    git status --short
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    cd "$REPO_ROOT" || exit 1
    main "$@"
fi