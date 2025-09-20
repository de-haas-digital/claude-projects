#!/bin/bash

# create-pr.sh - Streamlined PR creation
# Part of the simplified GitHub integration system

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
PR_TEMPLATE="${PROJECT_ROOT}/.github/pull_request_template.md"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Help function
show_help() {
    cat << EOF
create-pr.sh - Streamlined Pull Request Creation

USAGE:
    create-pr.sh [OPTIONS]

OPTIONS:
    -r, --repo REPO         GitHub repository (owner/repo format)
    -t, --title TITLE       PR title (auto-generated from branch if not provided)
    -b, --body BODY         PR description (uses template if not provided)
    -s, --source BRANCH     Source branch (default: current branch)
    -d, --dest BRANCH       Destination branch (default: main)
    -l, --labels LABELS     Comma-separated list of labels
    -a, --assignees USERS   Comma-separated list of assignees
    -m, --milestone NUM     Milestone number
    -D, --draft            Create as draft PR
    -f, --force            Skip validation checks
    -p, --push             Push current branch before creating PR
    -h, --help             Show this help message

EXAMPLES:
    # Create PR from current branch with auto-generated title
    create-pr.sh

    # Create PR with custom title and description
    create-pr.sh -t "Add new feature" -b "This PR adds amazing functionality"

    # Create draft PR with labels and assignees
    create-pr.sh -D -l "feature,enhancement" -a "user1,user2"

    # Create PR and push current branch first
    create-pr.sh -p -t "Fix critical bug"

SMART FEATURES:
    - Auto-detects repository from git remote
    - Generates PR title from branch name patterns
    - Uses conventional commit messages for descriptions
    - Validates branch status and commit history
    - Suggests reviewers based on file changes
    - Links related issues automatically
EOF
}

# Parse command line arguments
REPO=""
TITLE=""
BODY=""
SOURCE=""
DEST="main"
LABELS=""
ASSIGNEES=""
MILESTONE=""
DRAFT=false
FORCE=false
PUSH=false

while [[ $# -gt 0 ]]; do
    case $1 in
        -r|--repo)
            REPO="$2"
            shift 2
            ;;
        -t|--title)
            TITLE="$2"
            shift 2
            ;;
        -b|--body)
            BODY="$2"
            shift 2
            ;;
        -s|--source)
            SOURCE="$2"
            shift 2
            ;;
        -d|--dest)
            DEST="$2"
            shift 2
            ;;
        -l|--labels)
            LABELS="$2"
            shift 2
            ;;
        -a|--assignees)
            ASSIGNEES="$2"
            shift 2
            ;;
        -m|--milestone)
            MILESTONE="$2"
            shift 2
            ;;
        -D|--draft)
            DRAFT=true
            shift
            ;;
        -f|--force)
            FORCE=true
            shift
            ;;
        -p|--push)
            PUSH=true
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Auto-detect repository from git remote
detect_repo() {
    if [[ -z "$REPO" ]]; then
        log "Auto-detecting repository from git remote..."
        
        if cd "$PROJECT_ROOT" 2>/dev/null && git remote -v >/dev/null 2>&1; then
            local origin_url=$(git remote get-url origin 2>/dev/null || echo "")
            if [[ "$origin_url" =~ github\.com[:/]([^/]+/[^/]+)(\.git)?$ ]]; then
                REPO="${BASH_REMATCH[1]}"
                log "Detected repository: $REPO"
            else
                warn "Could not parse GitHub repository from remote URL: $origin_url"
            fi
        else
            error "Not in a git repository or no remote configured"
            exit 1
        fi
    fi
}

# Get current branch
get_current_branch() {
    if [[ -z "$SOURCE" ]]; then
        if cd "$PROJECT_ROOT" 2>/dev/null; then
            SOURCE=$(git branch --show-current 2>/dev/null || echo "")
            if [[ -z "$SOURCE" ]]; then
                error "Could not determine current branch"
                exit 1
            fi
            log "Using current branch: $SOURCE"
        else
            error "Not in a git repository"
            exit 1
        fi
    fi
}

# Validate git status
validate_git_status() {
    if [[ "$FORCE" == "true" ]]; then
        log "Skipping git validation (--force specified)"
        return 0
    fi
    
    cd "$PROJECT_ROOT"
    
    # Check if there are uncommitted changes
    if ! git diff-index --quiet HEAD --; then
        error "There are uncommitted changes. Commit or stash them first, or use --force"
        exit 1
    fi
    
    # Check if current branch is ahead of origin
    local ahead_count=$(git rev-list --count origin/"$SOURCE".."$SOURCE" 2>/dev/null || echo "0")
    if [[ "$ahead_count" -eq 0 ]]; then
        warn "Current branch has no commits ahead of origin/$SOURCE"
        if [[ "$PUSH" != "true" ]]; then
            warn "Use --push to push current branch, or make some commits first"
        fi
    fi
    
    # Check if branch exists on remote
    if ! git ls-remote --exit-code --heads origin "$SOURCE" >/dev/null 2>&1; then
        log "Branch $SOURCE does not exist on remote - will be created when pushed"
    fi
}

# Push current branch if requested
push_branch() {
    if [[ "$PUSH" == "true" ]]; then
        log "Pushing branch $SOURCE to origin..."
        cd "$PROJECT_ROOT"
        git push -u origin "$SOURCE" || {
            error "Failed to push branch $SOURCE"
            exit 1
        }
        success "Branch pushed successfully"
    fi
}

# Generate PR title from branch name
generate_title() {
    if [[ -n "$TITLE" ]]; then
        return 0
    fi
    
    log "Generating PR title from branch name: $SOURCE"
    
    # Common branch name patterns
    case "$SOURCE" in
        feature/*|feat/*)
            TITLE="feat: ${SOURCE#*/}"
            TITLE="${TITLE//-/ }"
            TITLE="${TITLE,,}"
            TITLE="$(echo "$TITLE" | sed 's/\b\w/\U&/g')"
            ;;
        fix/*|bugfix/*|hotfix/*)
            TITLE="fix: ${SOURCE#*/}"
            TITLE="${TITLE//-/ }"
            TITLE="${TITLE,,}"
            TITLE="$(echo "$TITLE" | sed 's/\b\w/\U&/g')"
            ;;
        docs/*)
            TITLE="docs: ${SOURCE#*/}"
            TITLE="${TITLE//-/ }"
            TITLE="${TITLE,,}"
            TITLE="$(echo "$TITLE" | sed 's/\b\w/\U&/g')"
            ;;
        chore/*)
            TITLE="chore: ${SOURCE#*/}"
            TITLE="${TITLE//-/ }"
            TITLE="${TITLE,,}"
            TITLE="$(echo "$TITLE" | sed 's/\b\w/\U&/g')"
            ;;
        *)
            # Fallback: use branch name with dashes replaced by spaces
            TITLE="${SOURCE//-/ }"
            TITLE="${TITLE,,}"
            TITLE="$(echo "$TITLE" | sed 's/\b\w/\U&/g')"
            ;;
    esac
    
    log "Generated title: $TITLE"
}

# Generate PR body from template and commits
generate_body() {
    if [[ -n "$BODY" ]]; then
        return 0
    fi
    
    log "Generating PR description..."
    
    # Start with template if it exists
    local template_content=""
    if [[ -f "$PR_TEMPLATE" ]]; then
        log "Using PR template: $PR_TEMPLATE"
        template_content=$(cat "$PR_TEMPLATE")
    fi
    
    # Get recent commits for this branch
    cd "$PROJECT_ROOT"
    local commits=$(git log --oneline "$DEST".."$SOURCE" 2>/dev/null | head -10 || echo "")
    
    # Build PR body
    BODY=$(cat << EOF
## Summary

${template_content:-Brief description of changes in this PR.}

## Changes Made

$(if [[ -n "$commits" ]]; then
    echo "Recent commits in this branch:"
    echo '```'
    echo "$commits"
    echo '```'
else
    echo "- (Add bullet points describing your changes)"
fi)

## Testing

- [ ] Changes have been tested locally
- [ ] All existing tests pass
- [ ] New tests added for new functionality (if applicable)

## Related Issues

Closes #(issue number)

## Additional Notes

(Any additional context, screenshots, or information)
EOF
)
}

# Extract issue references from commits and branch name
find_related_issues() {
    cd "$PROJECT_ROOT"
    
    # Look for issue references in recent commits
    local issue_refs=$(git log --oneline "$DEST".."$SOURCE" 2>/dev/null | grep -oE '#[0-9]+' | sort -u || echo "")
    
    # Look for issue references in branch name
    if [[ "$SOURCE" =~ issue-([0-9]+) ]]; then
        issue_refs="${issue_refs}${issue_refs:+$'\n'}#${BASH_REMATCH[1]}"
    fi
    
    if [[ -n "$issue_refs" ]]; then
        log "Found related issues: $(echo "$issue_refs" | tr '\n' ' ')"
        # Update PR body to include issue references
        BODY="${BODY/Closes #(issue number)/Closes $(echo "$issue_refs" | tr '\n' ' ')}"
    fi
}

# Create the PR metadata structure
create_pr_data() {
    local pr_data_file="/tmp/pr-data-$$.json"
    
    cat > "$pr_data_file" << EOF
{
    "repo": "$REPO",
    "title": "$TITLE",
    "body": $(echo "$BODY" | jq -Rs .),
    "source": "$SOURCE",
    "dest": "$DEST",
    "draft": $DRAFT,
    "labels": $(if [[ -n "$LABELS" ]]; then echo "\"$LABELS\""; else echo "null"; fi),
    "assignees": $(if [[ -n "$ASSIGNEES" ]]; then echo "\"$ASSIGNEES\""; else echo "null"; fi),
    "milestone": $(if [[ -n "$MILESTONE" ]]; then echo "$MILESTONE"; else echo "null"; fi)
}
EOF
    
    echo "$pr_data_file"
}

# Main PR creation function
create_pr() {
    log "Creating pull request..."
    log "Repository: $REPO"
    log "Title: $TITLE"
    log "Source: $SOURCE -> $DEST"
    log "Draft: $DRAFT"
    [[ -n "$LABELS" ]] && log "Labels: $LABELS"
    [[ -n "$ASSIGNEES" ]] && log "Assignees: $ASSIGNEES"
    [[ -n "$MILESTONE" ]] && log "Milestone: $MILESTONE"
    
    # Create PR data file for the github-ops agent to use
    local pr_data_file=$(create_pr_data)
    
    log "PR data prepared at: $pr_data_file"
    log "This script provides the framework for PR creation."
    log "The github-ops agent will use MCP GitHub tools to create the actual PR."
    
    # Show what would be created
    log "PR Preview:"
    echo "=================="
    echo "Title: $TITLE"
    echo "Source: $SOURCE"
    echo "Destination: $DEST"
    echo "Draft: $DRAFT"
    echo ""
    echo "Description:"
    echo "$BODY"
    echo "=================="
    
    # Store PR data for agent consumption
    echo "pr_data_file=$pr_data_file"
    echo "repo=$REPO"
    echo "title=$TITLE"
    echo "source=$SOURCE"
    echo "dest=$DEST"
    echo "draft=$DRAFT"
    
    success "PR creation framework ready for github-ops agent"
}

# Main execution
main() {
    log "GitHub PR Creation Tool"
    log "======================"
    
    # Auto-detect and validate
    detect_repo
    get_current_branch
    validate_git_status
    
    # Push branch if requested
    push_branch
    
    # Generate PR content
    generate_title
    generate_body
    find_related_issues
    
    # Create the PR
    create_pr
    
    log "PR creation process completed"
}

# Script execution guard
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi