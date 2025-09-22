#!/bin/bash
# pre-checkout-protection.sh
# Purpose: Prevent file deletion during git checkout operations
# Part of: Claude Projects DevOps Protection System

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${1}${2}${NC}" >&2
}

# Get the source and target refs
FROM_REF="${1:-HEAD}"
TO_REF="${2:-}"
CHECKOUT_TYPE="${3:-0}"  # 0 = file checkout, 1 = branch checkout

# Skip protection for file-level checkouts
if [[ "$CHECKOUT_TYPE" == "0" ]]; then
    exit 0
fi

# Protected paths based on MANIFEST files
FRAMEWORK_PATHS=(
    ".obsidian"
    "ops"
    "CLAUDE.md"
    ".mcp.json"
    ".claude/framework-*"
    ".claude/output-styles/framework.md"
)

BUILDER_PATHS=(
    ".claude/agents/claude-projects-*"
    ".claude/scripts/builder-*"
    ".claude/hooks/builder-*"
    ".claude/output-styles/claude-projects-builder.md"
)

# Function to check if a file matches protected patterns
is_protected() {
    local file="$1"

    # Check framework paths
    for pattern in "${FRAMEWORK_PATHS[@]}"; do
        if [[ "$file" == $pattern ]] || [[ "$file" == $pattern/* ]]; then
            return 0
        fi
    done

    # Check builder paths
    for pattern in "${BUILDER_PATHS[@]}"; do
        if [[ "$file" == $pattern ]] || [[ "$file" == $pattern/* ]]; then
            return 0
        fi
    done

    return 1
}

# Check what files would be affected by the checkout
check_at_risk_files() {
    local at_risk_count=0
    local at_risk_files=()

    # Get list of files that differ between current and target
    local changed_files
    if command -v git &> /dev/null; then
        changed_files=$(git diff --name-only "$FROM_REF" "$TO_REF" 2>/dev/null || true)
    else
        log "$RED" "Error: git command not found"
        exit 1
    fi

    # Check each changed file
    while IFS= read -r file; do
        if [[ -z "$file" ]]; then
            continue
        fi

        # Check if file exists locally but not in target (would be deleted)
        if [[ -f "$file" ]] || [[ -d "$file" ]]; then
            if ! git show "$TO_REF:$file" &>/dev/null; then
                if is_protected "$file"; then
                    at_risk_files+=("$file")
                    ((at_risk_count++))
                fi
            fi
        fi
    done <<< "$changed_files"

    if [[ $at_risk_count -gt 0 ]]; then
        log "$RED" "⚠️  CHECKOUT BLOCKED: Protected files would be deleted!"
        log "$YELLOW" "\nThe following protected files would be removed:"
        for file in "${at_risk_files[@]}"; do
            echo "  - $file" >&2
        done

        log "$YELLOW" "\n💡 To proceed safely, use one of these options:"
        echo "  1. Create a backup first: .claude/hooks/workspace-backup.sh" >&2
        echo "  2. Use safe checkout: /safe-checkout $TO_REF" >&2
        echo "  3. Force with: BYPASS_PROTECTION=true git checkout $TO_REF" >&2

        # Check for bypass flag
        if [[ "${BYPASS_PROTECTION:-false}" == "true" ]]; then
            log "$YELLOW" "\n⚠️  BYPASS_PROTECTION is set - proceeding despite risks!"

            # Create automatic backup when bypassing
            if [[ -x ".claude/hooks/workspace-backup.sh" ]]; then
                log "$GREEN" "Creating safety backup before risky operation..."
                .claude/hooks/workspace-backup.sh
            fi

            return 0
        fi

        return 1
    fi

    return 0
}

# Main execution
main() {
    # Skip if explicitly disabled
    if [[ "${DISABLE_CHECKOUT_PROTECTION:-false}" == "true" ]]; then
        exit 0
    fi

    # Skip if no target ref (shouldn't happen in pre-checkout)
    if [[ -z "$TO_REF" ]]; then
        exit 0
    fi

    log "$GREEN" "🛡️  Pre-checkout protection active"
    log "$NC" "Checking checkout from $FROM_REF to $TO_REF..."

    # Check for at-risk files
    if ! check_at_risk_files; then
        exit 1
    fi

    log "$GREEN" "✅ Checkout is safe - no protected files at risk"
    exit 0
}

# Run main function
main "$@"