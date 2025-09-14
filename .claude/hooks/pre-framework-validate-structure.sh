#!/bin/bash
# pre-universal-structure-validate.sh
# Classification: Framework Quality
# Event: PreToolUse
# Purpose: Validates universal project structure follows framework standards
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Performance: Start time tracking for timeout compliance
START_TIME=$(date +%s.%N)

# Function to check execution time and exit if taking too long
check_timeout() {
    CURRENT_TIME=$(date +%s.%N)
    ELAPSED=$(echo "$CURRENT_TIME - $START_TIME" | bc -l 2>/dev/null || echo "0.5")
    if (( $(echo "$ELAPSED > 45" | bc -l 2>/dev/null || echo "0") )); then
        echo "⚠️ Hook timeout - allowing operation to proceed" >&2
        exit 0
    fi
}

# Get file path from tool parameters
FILE_PATH="${TOOL_PARAMETERS:-}"
TOOL_NAME="${TOOL_NAME:-}"

# Early exit if no file path or not in projects directory
if [[ -z "$FILE_PATH" ]] || [[ "$FILE_PATH" != *"projects/"* ]]; then
    exit 0
fi

# Extract project path components
# Handle paths like: /path/to/projects/domain/project-name/phase/file.md
if [[ "$FILE_PATH" =~ projects/([^/]+)/([^/]+)(/.*)? ]]; then
    DOMAIN="${BASH_REMATCH[1]}"
    PROJECT="${BASH_REMATCH[2]}"
    RELATIVE_PATH="${BASH_REMATCH[3]:-}"
    PROJECT_ROOT="$(dirname "$FILE_PATH" | sed 's|\(projects/[^/]*/[^/]*\).*|\1|')"

    # Find actual project root by walking up the path
    CURRENT_DIR="$(dirname "$FILE_PATH")"
    while [[ "$CURRENT_DIR" == *"projects/"* ]] && [[ ! -d "$CURRENT_DIR/00-pm" && ! -d "$CURRENT_DIR/99-research" ]]; do
        if [[ "$CURRENT_DIR" =~ projects/[^/]+/[^/]+$ ]]; then
            PROJECT_ROOT="$CURRENT_DIR"
            break
        fi
        CURRENT_DIR="$(dirname "$CURRENT_DIR")"
        check_timeout
    done
else
    exit 0  # Not in expected projects structure
fi

echo "🔍 Universal Structure Validation: $DOMAIN/$PROJECT"

# Check for critical violations first
check_timeout

# CRITICAL: Block project-specific CLAUDE.md files
if [[ "$(basename "$FILE_PATH")" == "CLAUDE.md" ]]; then
    echo "❌ BLOCKED: Project-specific CLAUDE.md files are forbidden" >&2
    echo "" >&2
    echo "📋 Framework requires single universal CLAUDE.md at repository root" >&2
    echo "💡 Use project documentation in 00-pm/ or methodology files instead" >&2
    echo "" >&2
    exit 2
fi

check_timeout

# Get absolute project root for file operations
if [[ "$PROJECT_ROOT" == /* ]]; then
    ABS_PROJECT_ROOT="$PROJECT_ROOT"
else
    ABS_PROJECT_ROOT="$(pwd)/$PROJECT_ROOT"
fi

# Check universal structure requirements
MISSING_REQUIRED=()
STRUCTURE_WARNINGS=()

# Universal requirements check
if [[ ! -d "$ABS_PROJECT_ROOT/00-pm" ]]; then
    MISSING_REQUIRED+=("00-pm/ (project management)")
fi

if [[ ! -d "$ABS_PROJECT_ROOT/99-research" ]]; then
    MISSING_REQUIRED+=("99-research/ (continuous research)")
fi

check_timeout

# Validate phase directory naming if creating new phase dirs
if [[ "$RELATIVE_PATH" =~ ^/([0-9]{2}-[a-zA-Z0-9_-]+)/ ]]; then
    PHASE_DIR="${BASH_REMATCH[1]}"

    # Allow standard universal phases
    case "$PHASE_DIR" in
        "00-pm"|"99-research")
            # Always allowed
            ;;
        [0-9][0-9]-*)
            # Check if it follows valid phase pattern
            if [[ ! "$PHASE_DIR" =~ ^[0-9]{2}-[a-zA-Z][a-zA-Z0-9_-]*$ ]]; then
                STRUCTURE_WARNINGS+=("Phase directory '$PHASE_DIR' should follow pattern: NN-{name}")
            fi
            ;;
        *)
            STRUCTURE_WARNINGS+=("Directory '$PHASE_DIR' doesn't follow phase naming convention")
            ;;
    esac
fi

check_timeout

# Handle results based on validation
if [[ ${#MISSING_REQUIRED[@]} -gt 0 ]]; then
    # Missing critical directories - check if this is a new project setup
    if [[ "$TOOL_NAME" == "Write" ]] && [[ ${#MISSING_REQUIRED[@]} -eq 2 ]]; then
        # Both missing - likely new project
        echo "📋 New project detected: $DOMAIN/$PROJECT" >&2
        echo "" >&2
        echo "🏗️  Universal project structure requirements:" >&2
        echo "   • 00-pm/          - Project management (charter, requirements, status)" >&2
        echo "   • 99-research/    - Continuous research and findings" >&2
        echo "   • NN-{phase}/     - Methodology phases (01-plan, 02-build, etc.)" >&2
        echo "" >&2
        echo "⚠️  Missing required directories:" >&2
        for req in "${MISSING_REQUIRED[@]}"; do
            echo "   • $req" >&2
        done
        echo "" >&2
        echo "💡 Consider creating project structure first:" >&2
        echo "   mkdir -p '$ABS_PROJECT_ROOT/00-pm' '$ABS_PROJECT_ROOT/99-research'" >&2
        echo "" >&2
        echo "🔄 Allowing operation to proceed - create structure when ready" >&2
        exit 1  # Warning but allow
    else
        # Missing dirs in established project
        echo "⚠️ WARNING: Incomplete project structure detected" >&2
        echo "" >&2
        echo "Missing required directories:" >&2
        for req in "${MISSING_REQUIRED[@]}"; do
            echo "   • $req" >&2
        done
        echo "" >&2
        echo "🔄 Allowing operation to proceed" >&2
        exit 1  # Warning but allow
    fi
fi

check_timeout

# Handle structure warnings
if [[ ${#STRUCTURE_WARNINGS[@]} -gt 0 ]]; then
    echo "⚠️ Structure warnings:" >&2
    for warning in "${STRUCTURE_WARNINGS[@]}"; do
        echo "   • $warning" >&2
    done
    echo "" >&2
    echo "🔄 Allowing operation to proceed" >&2
    exit 1  # Warning but allow
fi

# All validations passed
echo "✓ Universal structure validation passed" >&2
exit 0