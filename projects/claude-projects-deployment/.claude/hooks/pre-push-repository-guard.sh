#!/bin/bash
# pre-push-repository-guard.sh
# Purpose: Ensure pushing to correct repository based on file content
# Part of: Claude Projects DevOps Protection System

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${1}${2}${NC}" >&2
}

# Parse push arguments
REMOTE_NAME="${1:-}"
REMOTE_URL="${2:-}"

# If no arguments provided, get them from git
if [[ -z "$REMOTE_NAME" ]]; then
    REMOTE_NAME=$(git config --get branch.$(git branch --show-current).remote 2>/dev/null || echo "origin")
fi

if [[ -z "$REMOTE_URL" ]]; then
    REMOTE_URL=$(git remote get-url "$REMOTE_NAME" 2>/dev/null || echo "unknown")
fi

# Repository classification patterns (enhanced from MANIFEST)
FRAMEWORK_PATTERNS=(
    "^\.obsidian/"
    "^\.message-bus/"
    "^\.mcp\.json$"
    "^\.gitignore$"
    "^CLAUDE\.md$"
    "^README\.md$"
    "^MANIFEST.*\.md$"
    "^MCP-SETUP\.md$"
    "^OBSIDIAN-SETUP\.md$"
    "^citations\.md$"
    "^setup-claude-api-mcp\.sh$"
    "^docs/"
    "^ops/"
    "^projects/installation-system/"
    "^\.claude/hooks/.*framework.*\.sh$"
    "^\.claude/scripts/framework-.*\.sh$"
    "^\.claude/output-styles/framework\.md$"
    "^\.claude/commands/push-to-remotes\.md$"
    "^\.claude/agents/installation-.*\.md$"
)

BUILDER_PATTERNS=(
    "^\.claude/agents/claude-projects-.*\.md$"
    "^\.claude/hooks/builder-.*\.sh$"
    "^\.claude/scripts/builder-.*\.sh$"
    "^\.claude/output-styles/claude-projects-builder\.md$"
    "^FRAMEWORK-AGENT-DISTRIBUTION\.md$"
    "^README_BUILDER\.md$"
    "^MANIFEST_BUILDER\.md$"
)

PROJECT_PATTERNS=(
    "^projects/(?!installation-system/)"
    "^mvp-"
    "^\.claude/agents/(?!claude-projects-|installation-).*\.md$"
    "^\.claude/hooks/(?!.*framework.*|builder-).*\.sh$"
    "^\.claude/scripts/(?!framework-|builder-).*\.sh$"
    "^\.claude/output-styles/(?!framework\.md|claude-projects-builder\.md).*\.md$"
)

# Critical security patterns - these should NEVER be pushed to public repos
PRIVATE_ONLY_PATTERNS=(
    "\.secret$"
    "\.env\.local$"
    "\.key$"
    "\.pem$"
    "/secrets/"
    "settings\.local\.json$"
    "\.claude/agents/claude-projects-.*\.md$"
    "^\.claude/scripts/builder-.*\.sh$"
    "^projects/(?!installation-system/)"
    "proprietary"
    "internal"
)

# Function to detect target repository from remote URL
detect_target_repository() {
    local url="$1"

    if [[ "$url" == *"framework"* ]]; then
        echo "framework"
    elif [[ "$url" == *"builder"* ]]; then
        echo "builder"
    elif [[ "$url" == *"projects"* ]]; then
        echo "projects"
    else
        # Try to infer from directory structure
        local pwd_path=$(pwd)
        if [[ "$pwd_path" == *"/framework"* ]]; then
            echo "framework"
        elif [[ "$pwd_path" == *"/builder"* ]]; then
            echo "builder"
        else
            echo "projects"
        fi
    fi
}

# Function to check if repository is public
is_public_repository() {
    local repo_type="$1"

    case "$repo_type" in
        "framework")
            return 0  # Framework is public
            ;;
        "builder"|"projects")
            return 1  # Builder and projects are private
            ;;
        *)
            return 1  # Default to private
            ;;
    esac
}

# Function to classify file based on content
classify_file() {
    local file="$1"

    # Check framework patterns
    for pattern in "${FRAMEWORK_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "framework"
            return
        fi
    done

    # Check builder patterns
    for pattern in "${BUILDER_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "builder"
            return
        fi
    done

    # Check project patterns
    for pattern in "${PROJECT_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "projects"
            return
        fi
    done

    # Default classification
    echo "unknown"
}

# Function to check if file contains private content
contains_private_content() {
    local file="$1"

    # Check filename patterns
    for pattern in "${PRIVATE_ONLY_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            return 0
        fi
    done

    # Check file content if it exists and is readable
    if [[ -f "$file" && -r "$file" ]]; then
        # Look for private/secret markers in content
        if grep -qi -E "(secret|private|confidential|api[_-]?key|password|token)" "$file" 2>/dev/null; then
            return 0
        fi
    fi

    return 1
}

# Function to get commits being pushed
get_push_commits() {
    local remote="$1"
    local branch="${3:-$(git branch --show-current)}"

    # Get the range of commits being pushed
    local remote_ref="$remote/$branch"

    if git show-ref --verify --quiet "refs/remotes/$remote_ref"; then
        # Remote branch exists - show commits ahead
        git rev-list "$remote_ref..HEAD" 2>/dev/null || true
    else
        # New branch - show all commits
        git rev-list HEAD 2>/dev/null || true
    fi
}

# Function to get all files in push commits
get_push_files() {
    local remote="$1"
    local branch="${2:-$(git branch --show-current)}"

    local commits=$(get_push_commits "$remote" "" "$branch")

    if [[ -n "$commits" ]]; then
        # Get all files modified in these commits
        echo "$commits" | xargs git diff-tree --no-commit-id --name-only -r 2>/dev/null || true
    fi
}

# Function to validate repository content alignment
validate_repository_alignment() {
    local target_repo="$1"
    local remote_name="$2"
    local violations=0
    local security_violations=0

    log "$NC" "\n📋 Analyzing push content for $target_repo repository:"

    local push_files=$(get_push_files "$remote_name")

    if [[ -z "$push_files" ]]; then
        log "$GREEN" "  ✅ No files to push"
        return 0
    fi

    # Analyze each file
    while IFS= read -r file; do
        if [[ -n "$file" ]]; then
            local file_classification=$(classify_file "$file")
            local violation_type=""

            # Check repository alignment
            case "$target_repo" in
                "framework")
                    if [[ "$file_classification" != "framework" ]]; then
                        violation_type="misaligned"
                        log "$RED" "  ❌ MISALIGNED: $file"
                        log "$YELLOW" "    File type: $file_classification, Target: $target_repo"
                        ((violations++))
                    fi
                    ;;
                "builder")
                    if [[ "$file_classification" != "builder" && "$file_classification" != "projects" ]]; then
                        violation_type="misaligned"
                        log "$RED" "  ❌ MISALIGNED: $file"
                        log "$YELLOW" "    File type: $file_classification, Target: $target_repo"
                        ((violations++))
                    fi
                    ;;
                "projects")
                    # Projects repo can contain everything except critical framework files
                    if [[ "$file_classification" == "framework" ]]; then
                        # Allow installation-system in projects
                        if [[ "$file" != projects/installation-system/* ]]; then
                            violation_type="misaligned"
                            log "$RED" "  ❌ MISALIGNED: $file"
                            log "$YELLOW" "    File type: $file_classification, Target: $target_repo"
                            ((violations++))
                        fi
                    fi
                    ;;
            esac

            # Check for private content in public repos
            if is_public_repository "$target_repo"; then
                if contains_private_content "$file"; then
                    violation_type="security"
                    log "$RED" "  🚨 SECURITY: $file"
                    log "$YELLOW" "    Private content being pushed to public repository!"
                    ((security_violations++))
                fi
            fi

            # Log successful validations
            if [[ -z "$violation_type" ]]; then
                log "$GREEN" "  ✅ VALID: $file ($file_classification)"
            fi
        fi
    done <<< "$push_files"

    local total_violations=$((violations + security_violations))

    if [[ $total_violations -eq 0 ]]; then
        log "$GREEN" "\n✅ All files are correctly aligned for $target_repo repository"
    else
        log "$RED" "\n❌ Found $violations alignment violations and $security_violations security violations"
    fi

    return $total_violations
}

# Function to provide push guidance
provide_push_guidance() {
    local violations=$1
    local target_repo="$2"
    local remote_url="$3"

    log "$NC" "\n💡 Repository Push Guidance:"

    log "$YELLOW" "  📍 Current Push Target:"
    echo "    Repository: $target_repo" >&2
    echo "    Remote URL: $remote_url" >&2
    echo "    Public Repo: $(is_public_repository "$target_repo" && echo "YES" || echo "NO")" >&2

    log "$YELLOW" "\n  📚 Repository Purpose:"
    case "$target_repo" in
        "framework")
            echo "    • Public infrastructure and core framework" >&2
            echo "    • Installation system and basic tools" >&2
            echo "    • No private or proprietary content" >&2
            ;;
        "builder")
            echo "    • Private development and builder tools" >&2
            echo "    • Framework construction utilities" >&2
            echo "    • Internal process automation" >&2
            ;;
        "projects")
            echo "    • Domain implementations and client work" >&2
            echo "    • Project-specific customizations" >&2
            echo "    • Development workspace content" >&2
            ;;
    esac

    if [[ $violations -gt 0 ]]; then
        log "$YELLOW" "\n  🔧 Resolution Options:"
        echo "    1. Remove misaligned files from commits:" >&2
        echo "       git reset --soft HEAD~1" >&2
        echo "       git reset HEAD <file>" >&2
        echo "       git commit -m \"message\"" >&2
        echo "" >&2
        echo "    2. Create separate commits for different repositories" >&2
        echo "" >&2
        echo "    3. Use distribution tools to sync across repos:" >&2
        echo "       .claude/scripts/builder-distribution-engine.sh" >&2
        echo "" >&2

        log "$YELLOW" "  🚨 Emergency Bypass (use with extreme caution):"
        echo "    BYPASS_REPOSITORY_GUARD=true git push $REMOTE_NAME" >&2
    fi

    log "$YELLOW" "\n  📖 More Information:"
    echo "    • MANIFEST_FRAMEWORK.md - Framework repository rules" >&2
    echo "    • MANIFEST_BUILDER.md - Builder repository rules" >&2
    echo "    • MANIFEST_PROJECTS.md - Projects repository rules" >&2
}

# Function to analyze push safety
analyze_push_safety() {
    local target_repo="$1"
    local remote_url="$2"

    log "$BLUE" "🔒 Repository Push Safety Analysis"
    log "$NC" "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    log "$NC" "Target: $target_repo ($remote_url)"

    # Check if this is a public repository push
    if is_public_repository "$target_repo"; then
        log "$YELLOW" "⚠️  WARNING: Pushing to PUBLIC repository"
        log "$NC" "All content will be publicly visible on GitHub"
    else
        log "$GREEN" "🔒 Pushing to PRIVATE repository"
    fi

    return 0
}

# Main validation function
perform_repository_guard() {
    local target_repo=$(detect_target_repository "$REMOTE_URL")
    local violations=0

    # Analyze push safety
    analyze_push_safety "$target_repo" "$REMOTE_URL"

    # Validate repository alignment
    if ! validate_repository_alignment "$target_repo" "$REMOTE_NAME"; then
        violations=$?
    fi

    log "$NC" "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [[ $violations -eq 0 ]]; then
        log "$GREEN" "✅ Repository guard validation passed"
        log "$NC" "Safe to push to $target_repo repository"
        return 0
    else
        provide_push_guidance $violations "$target_repo" "$REMOTE_URL"
        return $violations
    fi
}

# Main execution
main() {
    # Skip if explicitly disabled
    if [[ "${DISABLE_REPOSITORY_GUARD:-false}" == "true" ]]; then
        exit 0
    fi

    # Check for bypass flag
    if [[ "${BYPASS_REPOSITORY_GUARD:-false}" == "true" ]]; then
        log "$YELLOW" "⚠️  BYPASS_REPOSITORY_GUARD is set - skipping validation!"
        log "$YELLOW" "🚨 Proceeding without repository content validation"
        exit 0
    fi

    log "$GREEN" "🛡️  Pre-push repository guard active"

    # Validate git repository
    if ! git rev-parse --git-dir &>/dev/null; then
        log "$RED" "❌ Not in a git repository"
        exit 1
    fi

    # Get remote information if not provided
    if [[ -z "$REMOTE_NAME" ]]; then
        REMOTE_NAME=$(git config --get branch.$(git branch --show-current).remote 2>/dev/null || echo "origin")
    fi

    if [[ -z "$REMOTE_URL" ]]; then
        REMOTE_URL=$(git remote get-url "$REMOTE_NAME" 2>/dev/null || echo "unknown")
    fi

    log "$NC" "Analyzing push to: $REMOTE_NAME ($REMOTE_URL)"

    # Perform repository guard check
    if perform_repository_guard; then
        log "$GREEN" "✅ Repository guard check passed - proceeding with push"
        exit 0
    else
        log "$RED" "\n❌ Push blocked by repository guard"
        log "$YELLOW" "Fix the violations above or use bypass flag if absolutely necessary"
        exit 1
    fi
}

# Run main function
main "$@"