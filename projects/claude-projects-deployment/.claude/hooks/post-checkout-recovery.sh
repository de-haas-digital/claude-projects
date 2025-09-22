#!/bin/bash
# post-checkout-recovery.sh
# Purpose: Verify workspace integrity after checkout and trigger recovery if needed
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

# Get the source and target refs
FROM_REF="${1:-HEAD}"
TO_REF="${2:-}"
CHECKOUT_TYPE="${3:-0}"  # 0 = file checkout, 1 = branch checkout

# Critical paths to verify (based on MANIFEST files)
FRAMEWORK_CRITICAL=(
    ".obsidian"
    "ops"
    "CLAUDE.md"
    ".mcp.json"
)

BUILDER_CRITICAL=(
    ".claude/agents"
    ".claude/scripts"
    ".claude/hooks"
    ".claude/output-styles"
    ".claude/settings.json"
)

PROJECT_CRITICAL=(
    "projects"
)

# Function to check if a path exists and is valid
verify_path() {
    local path="$1"
    local category="$2"

    if [[ ! -e "$path" ]]; then
        log "$RED" "  ❌ Missing: $path"
        return 1
    fi

    # Additional checks based on expected type
    case "$path" in
        *.md|*.json|*.sh)
            if [[ ! -f "$path" ]]; then
                log "$RED" "  ❌ Expected file but found directory: $path"
                return 1
            fi
            ;;
        *)
            if [[ -f "$path" && "$path" != *"."* ]]; then
                log "$YELLOW" "  ⚠️  Expected directory but found file: $path"
            fi
            ;;
    esac

    log "$GREEN" "  ✅ Valid: $path"
    return 0
}

# Function to verify workspace integrity
verify_workspace() {
    local issues=0

    log "$BLUE" "🔍 Verifying workspace integrity..."

    # Check framework components
    log "$NC" "\n📦 Framework components:"
    for path in "${FRAMEWORK_CRITICAL[@]}"; do
        if ! verify_path "$path" "framework"; then
            ((issues++))
        fi
    done

    # Check builder components
    log "$NC" "\n🔧 Builder components:"
    for path in "${BUILDER_CRITICAL[@]}"; do
        if ! verify_path "$path" "builder"; then
            ((issues++))
        fi
    done

    # Check project components
    log "$NC" "\n📁 Project components:"
    for path in "${PROJECT_CRITICAL[@]}"; do
        if ! verify_path "$path" "projects"; then
            ((issues++))
        fi
    done

    return $issues
}

# Function to check for hook executability
verify_hooks() {
    local issues=0

    log "$NC" "\n🔗 Verifying hooks:"

    if [[ -d ".claude/hooks" ]]; then
        while IFS= read -r -d '' hook; do
            if [[ -f "$hook" && "$hook" == *.sh ]]; then
                if [[ ! -x "$hook" ]]; then
                    log "$YELLOW" "  ⚠️  Non-executable: $hook"
                    if chmod +x "$hook" 2>/dev/null; then
                        log "$GREEN" "    ✅ Fixed permissions for $hook"
                    else
                        log "$RED" "    ❌ Failed to fix permissions for $hook"
                        ((issues++))
                    fi
                else
                    log "$GREEN" "  ✅ Executable: $hook"
                fi
            fi
        done < <(find .claude/hooks -name "*.sh" -print0 2>/dev/null || true)
    fi

    return $issues
}

# Function to check git repository state
verify_git_state() {
    local issues=0

    log "$NC" "\n📋 Git repository state:"

    # Check if we're in a git repository
    if ! git rev-parse --git-dir &>/dev/null; then
        log "$RED" "  ❌ Not in a git repository"
        return 1
    fi

    # Check current branch
    local current_branch=$(git branch --show-current 2>/dev/null || echo "unknown")
    log "$GREEN" "  ✅ Current branch: $current_branch"

    # Check for uncommitted changes
    if ! git diff --quiet HEAD 2>/dev/null; then
        log "$YELLOW" "  ⚠️  Uncommitted changes detected"
        log "$NC" "    Run 'git status' to see details"
    else
        log "$GREEN" "  ✅ Working directory clean"
    fi

    # Check for untracked files in critical areas
    local untracked_critical=()
    while IFS= read -r file; do
        for critical in "${FRAMEWORK_CRITICAL[@]}" "${BUILDER_CRITICAL[@]}" "${PROJECT_CRITICAL[@]}"; do
            if [[ "$file" == "$critical"* ]]; then
                untracked_critical+=("$file")
                break
            fi
        done
    done < <(git ls-files --others --exclude-standard 2>/dev/null || true)

    if [[ ${#untracked_critical[@]} -gt 0 ]]; then
        log "$YELLOW" "  ⚠️  Untracked files in critical areas:"
        for file in "${untracked_critical[@]}"; do
            log "$NC" "    - $file"
        done
    fi

    return $issues
}

# Function to attempt automatic recovery
attempt_recovery() {
    log "$YELLOW" "\n🔄 Attempting automatic recovery..."

    # Check if backup exists
    local latest_backup="$HOME/.claude-backups/latest"

    if [[ -L "$latest_backup" && -d "$latest_backup" ]]; then
        log "$GREEN" "  📁 Found backup: $latest_backup"

        # Ask for confirmation if interactive
        if [[ -t 0 ]]; then
            log "$YELLOW" "  🤔 Would you like to restore from backup? (y/N)"
            read -r response
            if [[ "$response" =~ ^[Yy]$ ]]; then
                if [[ -x "$latest_backup/restore.sh" ]]; then
                    log "$GREEN" "  🔧 Running restore script..."
                    "$latest_backup/restore.sh" || {
                        log "$RED" "  ❌ Restore failed"
                        return 1
                    }
                    log "$GREEN" "  ✅ Restore completed"
                    return 0
                else
                    log "$RED" "  ❌ Restore script not found or not executable"
                    return 1
                fi
            else
                log "$NC" "  ℹ️  Restore cancelled by user"
                return 1
            fi
        else
            log "$NC" "  ℹ️  Non-interactive mode - skipping restore"
            return 1
        fi
    else
        log "$RED" "  ❌ No backup found for recovery"
        return 1
    fi
}

# Function to provide recovery recommendations
provide_recommendations() {
    local issues_count=$1

    log "$NC" "\n💡 Recovery recommendations:"

    if [[ $issues_count -eq 0 ]]; then
        log "$GREEN" "  ✅ No issues detected - workspace is healthy!"
        return
    fi

    log "$YELLOW" "  1. Create a backup before making changes:"
    echo "     .claude/hooks/workspace-backup.sh" >&2

    log "$YELLOW" "  2. Check git status for more details:"
    echo "     git status" >&2

    log "$YELLOW" "  3. If critical files are missing, consider:"
    echo "     - Restoring from backup" >&2
    echo "     - Checking out specific files: git checkout HEAD -- <file>" >&2
    echo "     - Running: git reset --hard HEAD (DANGER: loses all changes)" >&2

    log "$YELLOW" "  4. For hook permission issues:"
    echo "     find .claude/hooks -name '*.sh' -exec chmod +x {} +" >&2

    log "$YELLOW" "  5. Emergency bypass (use with caution):"
    echo "     DISABLE_CHECKOUT_PROTECTION=true git checkout <ref>" >&2
}

# Main recovery function
perform_recovery_check() {
    log "$BLUE" "🛡️  Post-Checkout Recovery Verification"
    log "$NC" "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    local total_issues=0

    # Verify workspace integrity
    if ! verify_workspace; then
        total_issues=$((total_issues + $?))
    fi

    # Verify hooks
    if ! verify_hooks; then
        total_issues=$((total_issues + $?))
    fi

    # Verify git state
    if ! verify_git_state; then
        total_issues=$((total_issues + $?))
    fi

    log "$NC" "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [[ $total_issues -eq 0 ]]; then
        log "$GREEN" "✅ Workspace verification passed!"
        log "$NC" "All critical components are present and valid."
    else
        log "$RED" "⚠️  Found $total_issues integrity issues"

        # Attempt automatic recovery if enabled
        if [[ "${AUTO_RECOVERY:-false}" == "true" ]]; then
            if attempt_recovery; then
                log "$GREEN" "✅ Automatic recovery completed"
                # Re-verify after recovery
                perform_recovery_check
                return $?
            fi
        fi

        provide_recommendations $total_issues

        # Exit with warning code (1) to indicate issues but not block
        return 1
    fi

    return 0
}

# Main execution
main() {
    # Skip if explicitly disabled
    if [[ "${DISABLE_RECOVERY_CHECK:-false}" == "true" ]]; then
        exit 0
    fi

    # Skip for file-level checkouts unless forced
    if [[ "$CHECKOUT_TYPE" == "0" && "${FORCE_RECOVERY_CHECK:-false}" != "true" ]]; then
        exit 0
    fi

    # Only run for branch checkouts or when forced
    if [[ "$CHECKOUT_TYPE" == "1" || "${FORCE_RECOVERY_CHECK:-false}" == "true" ]]; then
        log "$GREEN" "🔍 Running post-checkout verification..."
        log "$NC" "Checkout: $FROM_REF → $TO_REF (type: $CHECKOUT_TYPE)"

        # Perform recovery check
        if perform_recovery_check; then
            exit 0  # Success
        else
            # Return 1 for warnings but don't block the operation
            # The checkout has already completed successfully
            exit 1
        fi
    fi

    exit 0
}

# Run main function
main "$@"