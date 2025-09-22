#!/bin/bash
# pre-commit-manifest-check.sh
# Purpose: Validate files against MANIFEST ownership rules before commit
# Part of: Claude Projects DevOps Protection System

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${1}${2}${NC}" >&2
}

# Repository classification patterns (based on MANIFEST files)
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
)

BUILDER_PATTERNS=(
    "^\.claude/agents/claude-projects-.*\.md$"
    "^\.claude/hooks/builder-.*\.sh$"
    "^\.claude/scripts/builder-.*\.sh$"
    "^\.claude/output-styles/claude-projects-builder\.md$"
    "^FRAMEWORK-AGENT-DISTRIBUTION\.md$"
)

# Files that should NEVER be committed
FORBIDDEN_PATTERNS=(
    "\.DS_Store$"
    "/workspace\.json$"
    "\.backup$"
    "\.bak$"
    "/archive/"
    "/tmp/"
    "\.tmp$"
    "settings\.local\.json$"
    "\.secret$"
    "\.env\.local$"
    "\.log$"
    "/node_modules/"
    "\.cache/"
)

# Current repository context detection
detect_repository_context() {
    local pwd_path=$(pwd)

    if [[ "$pwd_path" == *"/claude-projects/framework"* ]]; then
        echo "framework"
    elif [[ "$pwd_path" == *"/claude-projects/builder"* ]]; then
        echo "builder"
    elif [[ "$pwd_path" == *"/claude-projects/projects"* ]] || [[ "$pwd_path" == *"/claude-projects-development"* ]]; then
        echo "projects"
    else
        # Try to detect from remote URLs
        local remotes=$(git remote -v 2>/dev/null || echo "")
        if [[ "$remotes" == *"framework"* ]]; then
            echo "framework"
        elif [[ "$remotes" == *"builder"* ]]; then
            echo "builder"
        else
            echo "projects"
        fi
    fi
}

# Function to classify a file based on MANIFEST rules
classify_file() {
    local file="$1"

    # Check if file is forbidden
    for pattern in "${FORBIDDEN_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "forbidden"
            return
        fi
    done

    # Check if file belongs to framework
    for pattern in "${FRAMEWORK_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "framework"
            return
        fi
    done

    # Check if file belongs to builder
    for pattern in "${BUILDER_PATTERNS[@]}"; do
        if [[ "$file" =~ $pattern ]]; then
            echo "builder"
            return
        fi
    done

    # Everything else belongs to projects
    echo "projects"
}

# Function to check if file should be in current repository
validate_file_ownership() {
    local file="$1"
    local current_repo="$2"
    local file_classification=$(classify_file "$file")

    case "$file_classification" in
        "forbidden")
            log "$RED" "  ❌ FORBIDDEN: $file"
            log "$YELLOW" "    This file type should never be committed"
            return 1
            ;;
        "framework")
            if [[ "$current_repo" != "framework" ]]; then
                log "$RED" "  ❌ WRONG REPO: $file"
                log "$YELLOW" "    Framework file in $current_repo repository"
                log "$YELLOW" "    Should be in: FRAMEWORK repository"
                return 1
            fi
            ;;
        "builder")
            if [[ "$current_repo" != "builder" && "$current_repo" != "projects" ]]; then
                log "$RED" "  ❌ WRONG REPO: $file"
                log "$YELLOW" "    Builder file in $current_repo repository"
                log "$YELLOW" "    Should be in: BUILDER repository"
                return 1
            fi
            ;;
        "projects")
            # Projects files can stay in projects repo
            if [[ "$current_repo" == "framework" ]]; then
                # Unless it's in a projects/ subdirectory in framework (installation-system)
                if [[ "$file" != projects/installation-system/* ]]; then
                    log "$RED" "  ❌ WRONG REPO: $file"
                    log "$YELLOW" "    Project file in framework repository"
                    log "$YELLOW" "    Should be in: PROJECTS repository"
                    return 1
                fi
            fi
            ;;
    esac

    log "$GREEN" "  ✅ VALID: $file ($file_classification)"
    return 0
}

# Function to get staged files
get_staged_files() {
    git diff --cached --name-only --diff-filter=ACMR 2>/dev/null || true
}

# Function to validate all staged files
validate_staged_files() {
    local current_repo=$(detect_repository_context)
    local violations=0
    local total_files=0

    log "$BLUE" "🔍 MANIFEST Ownership Validation"
    log "$NC" "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    log "$NC" "Repository context: $current_repo"

    local staged_files=$(get_staged_files)

    if [[ -z "$staged_files" ]]; then
        log "$YELLOW" "⚠️  No files staged for commit"
        return 0
    fi

    log "$NC" "\n📋 Validating staged files:"

    while IFS= read -r file; do
        if [[ -n "$file" ]]; then
            ((total_files++))
            if ! validate_file_ownership "$file" "$current_repo"; then
                ((violations++))
            fi
        fi
    done <<< "$staged_files"

    log "$NC" "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [[ $violations -eq 0 ]]; then
        log "$GREEN" "✅ All $total_files staged files comply with MANIFEST rules"
        return 0
    else
        log "$RED" "❌ Found $violations MANIFEST violations in $total_files files"
        return $violations
    fi
}

# Function to provide violation guidance
provide_violation_guidance() {
    local violations=$1
    local current_repo=$(detect_repository_context)

    log "$NC" "\n💡 MANIFEST Violation Guidance:"

    log "$YELLOW" "  📚 Repository Distribution Rules:"
    echo "    • FRAMEWORK: Core infrastructure, public components" >&2
    echo "    • BUILDER: Development tools, internal components" >&2
    echo "    • PROJECTS: Domain implementations, client work" >&2

    log "$YELLOW" "\n  🔧 Resolution Options:"

    case "$current_repo" in
        "framework")
            echo "    1. Remove non-framework files from staging:" >&2
            echo "       git reset HEAD <file>" >&2
            echo "    2. Move files to appropriate repository" >&2
            echo "    3. Use framework distribution tools" >&2
            ;;
        "builder")
            echo "    1. Remove non-builder files from staging:" >&2
            echo "       git reset HEAD <file>" >&2
            echo "    2. Move files to appropriate repository" >&2
            echo "    3. Use builder distribution tools" >&2
            ;;
        "projects")
            echo "    1. Remove framework/builder files from staging:" >&2
            echo "       git reset HEAD <file>" >&2
            echo "    2. Commit domain-specific files only" >&2
            echo "    3. Use distribution tools for cross-repo assets" >&2
            ;;
    esac

    log "$YELLOW" "\n  🚨 Emergency Bypass (use with extreme caution):"
    echo "    BYPASS_MANIFEST_CHECK=true git commit -m \"message\"" >&2

    log "$YELLOW" "\n  📖 For more information:"
    echo "    • See MANIFEST_FRAMEWORK.md" >&2
    echo "    • See MANIFEST_BUILDER.md" >&2
    echo "    • See MANIFEST_PROJECTS.md" >&2
}

# Function to check for common mistakes
check_common_mistakes() {
    log "$NC" "\n🔎 Checking for common mistakes:"

    local mistakes=0

    # Check for workspace.json files
    local workspace_files=$(get_staged_files | grep "workspace\.json$" || true)
    if [[ -n "$workspace_files" ]]; then
        log "$RED" "  ❌ workspace.json files should never be committed"
        while IFS= read -r file; do
            [[ -n "$file" ]] && log "$NC" "    - $file"
        done <<< "$workspace_files"
        ((mistakes++))
    fi

    # Check for .DS_Store files
    local ds_store_files=$(get_staged_files | grep "\.DS_Store$" || true)
    if [[ -n "$ds_store_files" ]]; then
        log "$RED" "  ❌ .DS_Store files should never be committed"
        while IFS= read -r file; do
            [[ -n "$file" ]] && log "$NC" "    - $file"
        done <<< "$ds_store_files"
        ((mistakes++))
    fi

    # Check for backup files
    local backup_files=$(get_staged_files | grep -E "\.(backup|bak)$" || true)
    if [[ -n "$backup_files" ]]; then
        log "$RED" "  ❌ Backup files should never be committed"
        while IFS= read -r file; do
            [[ -n "$file" ]] && log "$NC" "    - $file"
        done <<< "$backup_files"
        ((mistakes++))
    fi

    # Check for log files
    local log_files=$(get_staged_files | grep "\.log$" || true)
    if [[ -n "$log_files" ]]; then
        log "$YELLOW" "  ⚠️  Log files detected (usually should not be committed)"
        while IFS= read -r file; do
            [[ -n "$file" ]] && log "$NC" "    - $file"
        done <<< "$log_files"
    fi

    if [[ $mistakes -eq 0 ]]; then
        log "$GREEN" "  ✅ No common mistakes detected"
    fi

    return $mistakes
}

# Main validation function
perform_manifest_check() {
    local violations=0

    # Check common mistakes first
    if ! check_common_mistakes; then
        violations=$((violations + $?))
    fi

    # Validate MANIFEST compliance
    if ! validate_staged_files; then
        violations=$((violations + $?))
    fi

    return $violations
}

# Main execution
main() {
    # Skip if explicitly disabled
    if [[ "${DISABLE_MANIFEST_CHECK:-false}" == "true" ]]; then
        exit 0
    fi

    # Check for bypass flag
    if [[ "${BYPASS_MANIFEST_CHECK:-false}" == "true" ]]; then
        log "$YELLOW" "⚠️  BYPASS_MANIFEST_CHECK is set - skipping validation!"
        log "$YELLOW" "🚨 Proceeding without MANIFEST compliance check"
        exit 0
    fi

    log "$GREEN" "🛡️  Pre-commit MANIFEST validation active"

    # Perform the MANIFEST check
    if perform_manifest_check; then
        log "$GREEN" "✅ MANIFEST validation passed - proceeding with commit"
        exit 0
    else
        local violations=$?
        provide_violation_guidance $violations
        log "$RED" "\n❌ Commit blocked due to MANIFEST violations"
        log "$YELLOW" "Fix the violations above or use bypass flag if absolutely necessary"
        exit 1
    fi
}

# Run main function
main "$@"