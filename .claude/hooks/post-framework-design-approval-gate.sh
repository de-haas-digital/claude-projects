#!/bin/bash
# post-framework-design-approval-gate.sh
# Classification: Framework (Public)
# Event: PostToolUse (Write operations)
# Purpose: Detect when Phase 2 (DESIGN) is complete and trigger approval gate
# Domain: framework
# Performance: 3-5 seconds
# Exit codes: 0=success (informational only)

set -e

# Environment variables from Claude Code
FILE_PATH="${FILE_PATH:-}"
TOOL_NAME="${TOOL_NAME:-}"

# Only process Write operations with file paths
if [[ -z "$FILE_PATH" ]] || [[ "$TOOL_NAME" != "Write" ]]; then
    exit 0
fi

# Only process files in architecture/design directories (01-architecture/)
if [[ "$FILE_PATH" != *"/01-architecture/"* ]]; then
    exit 0
fi

# Get project root by finding the directory containing 01-architecture
PROJECT_ROOT=$(echo "$FILE_PATH" | sed "s|/01-architecture/.*||")

# Verify this is a valid project structure
if [[ ! -d "$PROJECT_ROOT/00-pm" ]] || [[ ! -d "$PROJECT_ROOT/01-architecture" ]]; then
    exit 0
fi

# Count design documents in 01-architecture directory
DESIGN_DOC_COUNT=0
if [[ -d "$PROJECT_ROOT/01-architecture" ]]; then
    # Count markdown files that are not empty
    while IFS= read -r -d "" file; do
        if [[ -s "$file" ]] && [[ "$file" == *.md ]]; then
            ((DESIGN_DOC_COUNT++))
        fi
    done < <(find "$PROJECT_ROOT/01-architecture" -name "*.md" -type f -print0 2>/dev/null || true)
fi

# Check if approval gate should be triggered (3+ design docs)
if [[ $DESIGN_DOC_COUNT -ge 3 ]]; then
    # Create or update .ceremony-state.json
    CEREMONY_STATE="$PROJECT_ROOT/.ceremony-state.json"

    # Create ceremony state if it doesn't exist
    if [[ ! -f "$CEREMONY_STATE" ]]; then
        echo "{}" > "$CEREMONY_STATE"
    fi

    # Check if approval is already pending
    CURRENT_STATE=$(cat "$CEREMONY_STATE" 2>/dev/null || echo "{}")
    APPROVAL_PENDING=$(echo "$CURRENT_STATE" | jq -r ".approval_pending // false" 2>/dev/null || echo "false")

    if [[ "$APPROVAL_PENDING" != "true" ]]; then
        # Update ceremony state to mark approval as pending
        echo "$CURRENT_STATE" | jq ". + {\"approval_pending\": true, \"design_docs_count\": $DESIGN_DOC_COUNT, \"triggered_at\": \"$(date -Iseconds)\"}" > "$CEREMONY_STATE"

        # Display minimal approval message
        echo "⚠️ Design complete. Approval required: [approve/revise/reject]"
    fi
fi

exit 0