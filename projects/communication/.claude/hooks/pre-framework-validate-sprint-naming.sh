#!/bin/bash
# <!-- <metadata>
#   <hook>
#     <name>pre-framework-validate-sprint-naming</name>
#     <classification>Framework (Public)</classification>
#     <event>PreToolUse</event>
#     <purpose>Validate sprint directory names follow convention sprint-{N}-{kebab-case-context}</purpose>
#     <domain>framework</domain>
#     <performance>5-10s (Framework tier)</performance>
#     <exit_codes>0=success, 2=block, 1=warning</exit_codes>
#     <sprint>Sprint 02 - Tag/Trigger Standards</sprint>
#   </hook>
# </metadata> -->

# <!-- <critical>
#   <behavioral_triggers>
#     MUST validate sprint names follow sprint-{N}-{kebab-case-context} pattern
#     MUST block invalid naming patterns completely
#     MUST enforce lowercase kebab-case for context strings
#     NEVER allow uppercase, underscores, or non-numeric sprint numbers
#     ALWAYS warn on duplicate sprint numbers but do not block
#     ALWAYS warn on non-descriptive context terms but do not block
#     ALWAYS validate context length (max 4 words recommended)
#   </behavioral_triggers>
# </critical> -->

set -e  # Exit on error

# Get the file path being written from the first argument
FILE_PATH="$1"

# Only validate if writing to sprint directories
if [[ "$FILE_PATH" =~ /00-sprints/sprint- ]]; then
    echo "Validating sprint naming convention for: $FILE_PATH"

    # Extract the sprint directory name from the path
    SPRINT_DIR=$(echo "$FILE_PATH" | grep -oE "sprint-[^/]+" | head -1)

    if [[ -z "$SPRINT_DIR" ]]; then
        echo "Could not extract sprint directory from path"
        exit 0  # Continue without blocking if path parsing fails
    fi

    echo "Sprint directory: $SPRINT_DIR"

    # Validate format: sprint-{N}-{optional-kebab-case-context}
    if [[ ! "$SPRINT_DIR" =~ ^sprint-[0-9]+(-[a-z0-9-]+)?$ ]]; then
        echo ""
        echo "INVALID SPRINT NAME FORMAT: $SPRINT_DIR"
        echo ""
        echo "Required format: sprint-{N}-{kebab-case-context}"
        echo "Valid examples:"
        echo "   • sprint-57-naming-conventions"
        echo "   • sprint-58-hook-optimization"
        echo "   • sprint-59-quality-gates"
        echo "   • sprint-60 (no context is acceptable)"
        echo ""
        echo "Invalid patterns:"
        echo "   • Sprint-57 (uppercase)"
        echo "   • sprint-57_underscores (use hyphens)"
        echo "   • sprint-57-CamelCase (use lowercase)"
        echo "   • sprint-abc-invalid (non-numeric)"
        echo ""
        exit 2  # Block the operation
    fi

    # Extract sprint number for validation
    SPRINT_NUM=$(echo "$SPRINT_DIR" | grep -oE "[0-9]+" | head -1)
    echo "Sprint number: $SPRINT_NUM"

    # Check for duplicate sprint numbers in the same directory
    SPRINTS_DIR="$(dirname "$FILE_PATH")"
    if [[ -d "$SPRINTS_DIR" ]]; then
        # Look for existing directories with same sprint number
        EXISTING=$(find "$SPRINTS_DIR" -maxdepth 1 -name "sprint-$SPRINT_NUM-*" -o -name "sprint-$SPRINT_NUM" 2>/dev/null | grep -v "$SPRINT_DIR" | head -1)
        if [[ -n "$EXISTING" ]]; then
            echo ""
            echo "WARNING: Sprint number $SPRINT_NUM already exists"
            echo "   Existing: $(basename "$EXISTING")"
            echo "   Creating: $SPRINT_DIR"
            echo "   Consider using the next sequential number"
            echo "   To find next available: ls -1d */00-sprints/sprint-* | sort -V | tail -5"
            echo ""
            # Warning only - do not block (continue with exit 0)
        fi
    fi

    # Check context length and quality (if present)
    if [[ "$SPRINT_DIR" =~ sprint-[0-9]+- ]]; then
        CONTEXT=$(echo "$SPRINT_DIR" | sed "s/sprint-[0-9]*-//")

        # Count words (split by hyphens)
        WORD_COUNT=$(echo "$CONTEXT" | tr "-" " " | wc -w | tr -d " ")
        echo "Context: $CONTEXT ($WORD_COUNT words)"

        if [[ $WORD_COUNT -gt 4 ]]; then
            echo ""
            echo "WARNING: Context too long: $CONTEXT ($WORD_COUNT words)"
            echo "   Maximum 4 words recommended for readability"
            echo "   Consider abbreviating or splitting into multiple sprints"
            echo ""
            # Warning only - do not block (continue with exit 0)
        fi

        # Check for non-descriptive context
        if [[ "$CONTEXT" =~ ^(test|temp|new|old|misc|other|stuff|work|task)$ ]]; then
            echo ""
            echo "WARNING: Non-descriptive context: $CONTEXT"
            echo "   Consider using more specific terminology:"
            echo "   • Instead of \"test\" → \"validation\", \"prototype\", \"experiment\""
            echo "   • Instead of \"work\" → \"refactor\", \"implement\", \"optimize\""
            echo "   • Instead of \"misc\" → use specific feature/domain name"
            echo ""
            # Warning only - do not block (continue with exit 0)
        fi
    else
        echo "Context: (none - acceptable for framework sprints)"
    fi

    echo "SPRINT NAMING VALIDATION PASSED: $SPRINT_DIR"
fi

# For Sprint 56 compliance: This hook should complete well under 10 seconds
# Framework tier hooks focus on lightweight validation for universal compatibility
exit 0  # Success