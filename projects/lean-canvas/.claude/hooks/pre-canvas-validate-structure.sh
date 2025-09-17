#!/bin/bash
# pre-canvas-validate-structure.sh
# Classification: Domain (Private)
# Event: PreToolUse (Write operations)
# Purpose: Validate LEAN canvas methodology compliance before file modifications
# Domain: lean-canvas
# Performance: 10-15s (domain complexity acceptable)
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Validate that we are in a lean-canvas context
if [[ "$PWD" != */projects/lean-canvas* ]] && [[ "$PWD" != */lean-canvas* ]]; then
    exit 0  # Not our domain, skip validation
fi

# Only validate canvas-related write operations
TOOL_NAME="${1:-unknown}"
FILE_PATH="${2:-}"

if [[ "$TOOL_NAME" != "Write" ]] || [[ ! "$FILE_PATH" =~ \.(md|json)$ ]]; then
    exit 0  # Not a canvas file write operation
fi

# Canvas file patterns to validate
CANVAS_PATTERNS=(
    "*canvas*.md"
    "*lean*.md"
    "v[0-9]*-*.md"
    "current-canvas.md"
)

# Check if file matches canvas patterns
IS_CANVAS_FILE=false
for pattern in "${CANVAS_PATTERNS[@]}"; do
    filename=$(basename "$FILE_PATH")
    if [[ "$filename" == $pattern ]]; then
        IS_CANVAS_FILE=true
        break
    fi
done

if [[ "$IS_CANVAS_FILE" == "false" ]]; then
    exit 0  # Not a canvas file, skip validation
fi

# Function to validate canvas structure
validate_canvas_structure() {
    local file_path="$1"
    local validation_errors=()
    local validation_warnings=()

    # Read file content if it exists (for updates)
    local content=""
    if [[ -f "$file_path" ]]; then
        content=$(cat "$file_path" 2>/dev/null || echo "")
    else
        # For new files, read from stdin/environment if available
        content="${WRITE_CONTENT:-}"
    fi

    if [[ -z "$content" ]]; then
        validation_warnings+=("Cannot validate empty canvas content - will validate after content is written")
        echo "⚠️  LEAN Canvas Validation Warnings:" >&2
        printf "   %s\n" "${validation_warnings[@]}" >&2
        return 1
    fi

    # Required LEAN canvas segments
    local required_segments=(
        "Problem"
        "Customer Segments"
        "Unique Value Proposition"
        "Solution"
        "Channels"
        "Revenue Streams"
        "Cost Structure"
        "Key Metrics"
        "Unfair Advantage"
    )

    # Check for all 9 required segments
    local missing_segments=()
    for segment in "${required_segments[@]}"; do
        if ! echo "$content" | grep -qi "##.*$segment" && ! echo "$content" | grep -qi "^$segment"; then
            missing_segments+=("$segment")
        fi
    done

    if [[ ${#missing_segments[@]} -gt 0 ]]; then
        validation_errors+=("Missing required canvas segments: ${missing_segments[*]}")
    fi

    # Validate problem section (max 3 problems)
    if echo "$content" | grep -qi "problem"; then
        problem_count=$(echo "$content" | grep -i "problem" -A 10 | grep -c "^[-*]" || echo "0")
        if [[ $problem_count -gt 3 ]]; then
            validation_warnings+=("Problem section has $problem_count items (LEAN methodology recommends max 3 for focus)")
        fi
    fi

    # Check for hypothesis format compliance
    if ! echo "$content" | grep -qi "hypothesis\|assumption\|test\|validate"; then
        validation_warnings+=("Canvas should include testable hypotheses for validation")
    fi

    # Validate customer segments clarity
    if echo "$content" | grep -qi "customer"; then
        if echo "$content" | grep -qi "everyone\|all users\|broad market"; then
            validation_warnings+=("Customer segments should be specific, not broad market")
        fi
    fi

    # Check canvas file naming conventions
    local filename=$(basename "$file_path")
    if [[ ! "$filename" =~ ^(v[0-9]+-.*\.md|.*canvas.*\.md|current-canvas\.md)$ ]]; then
        validation_warnings+=("Canvas filename should follow convention: v{N}-{description}.md or {name}-canvas.md")
    fi

    # Report validation results
    if [[ ${#validation_errors[@]} -gt 0 ]]; then
        echo "❌ LEAN Canvas Validation FAILED:" >&2
        printf "   %s\n" "${validation_errors[@]}" >&2
        return 2  # Block operation
    fi

    if [[ ${#validation_warnings[@]} -gt 0 ]]; then
        echo "⚠️  LEAN Canvas Validation Warnings:" >&2
        printf "   %s\n" "${validation_warnings[@]}" >&2
        return 1  # Warning
    fi

    echo "✅ LEAN Canvas validation passed"
    return 0
}

# Function to validate project structure
validate_project_structure() {
    local canvas_dir=$(dirname "$FILE_PATH")
    local project_root=""

    # Find project root by looking for lean-canvas projects structure
    local current_dir="$canvas_dir"
    while [[ "$current_dir" != "/" && "$current_dir" != "$HOME" ]]; do
        if [[ "$current_dir" == */projects/lean-canvas* ]] || [[ "$current_dir" == */lean-canvas* ]]; then
            # Look for project management directory
            if [[ -d "$current_dir/00-pm" ]]; then
                project_root="$current_dir"
                break
            elif [[ -d "$current_dir/../00-pm" ]]; then
                project_root=$(dirname "$current_dir")
                break
            fi
        fi
        current_dir=$(dirname "$current_dir")
    done

    if [[ -z "$project_root" ]]; then
        echo "⚠️  Canvas file not in proper lean-canvas project structure" >&2
        return 1
    fi

    # Check for required directories
    local required_dirs=("00-pm" "01-hypothesis" "02-canvas" "03-validation" "04-iteration")
    local missing_dirs=()

    for dir in "${required_dirs[@]}"; do
        if [[ ! -d "$project_root/$dir" ]]; then
            missing_dirs+=("$dir")
        fi
    done

    if [[ ${#missing_dirs[@]} -gt 0 ]]; then
        echo "⚠️  Missing recommended lean-canvas directories: ${missing_dirs[*]}" >&2
        return 1
    fi

    return 0
}

# Main validation logic
validation_result=0
canvas_result=0

# Validate project structure
validate_project_structure || validation_result=$?

# Validate canvas content structure
validate_canvas_structure "$FILE_PATH" || canvas_result=$?

# Use the highest error code (2 blocks, 1 warns, 0 success)
if [[ $canvas_result -eq 2 ]]; then
    validation_result=2
elif [[ $canvas_result -eq 1 ]] && [[ $validation_result -eq 0 ]]; then
    validation_result=1
fi

exit $validation_result