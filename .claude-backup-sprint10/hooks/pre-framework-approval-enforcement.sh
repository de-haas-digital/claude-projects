#!/bin/bash
# pre-framework-approval-enforcement.sh
# Classification: Framework (Public)
# Event: PreToolUse (Write operations)
# Purpose: Block Phase 3+ work without design approval
# Domain: framework
# Performance: 3-5s (lightweight validation)
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Get the file path from environment or arguments
FILE_PATH="${HOOK_FILE_PATH:-$1}"

if [[ -z "$FILE_PATH" ]]; then
    exit 0  # No file to check
fi

# Check if this is Phase 3+ work by path or content patterns
PHASE_3_PATTERNS=(
    "02-operations/"
    "03-"
    "04-"
    "05-"
)

CONTENT_PATTERNS=(
    "implementation"
    "build"
    "plan"
)

# Quick path check
IS_PHASE_3=false
for pattern in "${PHASE_3_PATTERNS[@]}"; do
    if [[ "$FILE_PATH" == *"$pattern"* ]]; then
        IS_PHASE_3=true
        break
    fi
done

# If path check passed, check content patterns (only if file exists)
if [[ "$IS_PHASE_3" == false && -f "$FILE_PATH" ]]; then
    for pattern in "${CONTENT_PATTERNS[@]}"; do
        if grep -qi "$pattern" "$FILE_PATH" 2>/dev/null; then
            IS_PHASE_3=true
            break
        fi
    done
fi

# If not Phase 3+ work, allow
if [[ "$IS_PHASE_3" == false ]]; then
    exit 0
fi

# Check ceremony state for approval status
CEREMONY_STATE=".ceremony-state.json"
if [[ ! -f "$CEREMONY_STATE" ]]; then
    exit 0  # No ceremony state, allow
fi

# Check approval status
if command -v jq >/dev/null 2>&1; then
    if jq -e ".approval_pending == true and .approval_granted != true" "$CEREMONY_STATE" >/dev/null 2>&1; then
        echo "⛔ Blocked: Awaiting design approval" >&2
        exit 2
    fi
fi

exit 0  # Allow if approval granted or not in pending state