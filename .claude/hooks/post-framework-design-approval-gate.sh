#!/bin/bash
# <!-- <metadata>
#   <hook>
#     <name>post-framework-design-approval-gate</name>
#     <classification>Framework (Public)</classification>
#     <event>PostToolUse (Write operations)</event>
#     <purpose>Detect when Phase 2 (DESIGN) is complete and trigger approval gate</purpose>
#     <domain>framework</domain>
#     <performance>3-5 seconds</performance>
#     <exit_codes>0=success (informational only)</exit_codes>
#     <sprint>Sprint 02 - Tag/Trigger Standards</sprint>
#   </hook>
# </metadata> -->

# <!-- <critical>
#   <behavioral_triggers>
#     MUST detect completion of Phase 2 (DESIGN) based on document count
#     MUST trigger approval gate when 3+ design documents exist
#     MUST update ceremony state with approval_pending flag
#     NEVER block operations - this is informational/triggering only
#     ALWAYS check both sprint-based and legacy project structures
#     ALWAYS validate architecture directory exists before counting
#     ALWAYS update ceremony state with document count and timestamp
#   </behavioral_triggers>
# </critical> -->

set -e

# Main execution (timeout removed for macOS compatibility)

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

# Determine structure type and get appropriate paths
PROJECT_ROOT=""
CEREMONY_STATE=""
ARCHITECTURE_DIR=""

# Check if this is sprint-based structure (00-sprints/sprint-*/01-architecture/)
if [[ "$FILE_PATH" == */00-sprints/sprint-*/01-architecture/* ]]; then
    # New sprint-based structure
    SPRINT_DIR=$(echo "$FILE_PATH" | sed "s|/01-architecture/.*||")
    PROJECT_ROOT=$(echo "$SPRINT_DIR" | sed "s|/00-sprints/sprint-[^/]*||")
    CEREMONY_STATE="$SPRINT_DIR/.ceremony-state.json"
    ARCHITECTURE_DIR="$SPRINT_DIR/01-architecture"

    # Verify this is a valid sprint structure
    if [[ ! -d "$PROJECT_ROOT/00-pm" ]] || [[ ! -d "$PROJECT_ROOT/00-sprints" ]] || [[ ! -d "$ARCHITECTURE_DIR" ]]; then
        exit 0
    fi

elif [[ "$FILE_PATH" == */01-architecture/* ]]; then
    # Legacy project-level structure
    PROJECT_ROOT=$(echo "$FILE_PATH" | sed "s|/01-architecture/.*||")
    CEREMONY_STATE="$PROJECT_ROOT/.ceremony-state.json"
    ARCHITECTURE_DIR="$PROJECT_ROOT/01-architecture"

    # Verify this is a valid project structure
    if [[ ! -d "$PROJECT_ROOT/00-pm" ]] || [[ ! -d "$ARCHITECTURE_DIR" ]]; then
        exit 0
    fi

else
    # Not a recognized structure
    exit 0
fi

# Count design documents in 01-architecture directory
DESIGN_DOC_COUNT=0
if [[ -d "$ARCHITECTURE_DIR" ]]; then
    # Count markdown files that are not empty
    while IFS= read -r -d "" file; do
        if [[ -s "$file" ]] && [[ "$file" == *.md ]]; then
            ((DESIGN_DOC_COUNT++))
        fi
    done < <(find "$ARCHITECTURE_DIR" -name "*.md" -type f -print0 2>/dev/null || true)
fi

# Check if approval gate should be triggered (3+ design docs)
if [[ $DESIGN_DOC_COUNT -ge 3 ]]; then
    # Create or update .ceremony-state.json

    # Create ceremony state if it doesn'\''t exist
    if [[ ! -f "$CEREMONY_STATE" ]]; then
        echo "{}" > "$CEREMONY_STATE"
    fi

    # Check if approval is already pending
    CURRENT_STATE=$(cat "$CEREMONY_STATE" 2>/dev/null || echo "{}")
    APPROVAL_PENDING=$(echo "$CURRENT_STATE" | jq -r ".approval_pending // false" 2>/dev/null || echo "false")

    if [[ "$APPROVAL_PENDING" != "true" ]]; then
        # Update ceremony state to mark approval as pending
        echo "$CURRENT_STATE" | jq ". + {\"approval_pending\": true, \"design_docs_count\": $DESIGN_DOC_COUNT, \"triggered_at\": \"$(date -Iseconds)\"}" > "$CEREMONY_STATE"

        # Display approval message with structure context - UPPERCASE behavioral trigger
        if [[ "$FILE_PATH" == */00-sprints/sprint-*/01-architecture/* ]]; then
            SPRINT_NAME=$(basename "$(dirname "$ARCHITECTURE_DIR")")
            echo "DESIGN COMPLETE ($SPRINT_NAME). APPROVAL REQUIRED: [approve/revise/reject]"
        else
            echo "DESIGN COMPLETE. APPROVAL REQUIRED: [approve/revise/reject]"
        fi
    fi
fi

exit 0