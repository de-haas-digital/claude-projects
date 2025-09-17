#!/bin/bash
# post-canvas-check-iteration.sh
# Classification: Domain (Public)
# Event: PostToolUse (Write)
# Purpose: Monitor canvas iteration opportunities and pivot signals
# Domain: canvas
# Performance: 10-15s (Domain tier canvas analysis)
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Cross-platform timeout function
run_with_timeout() {
    local timeout_seconds="$1"
    shift

    if command -v gtimeout >/dev/null 2>&1; then
        gtimeout "$timeout_seconds" "$@"
    elif command -v timeout >/dev/null 2>&1; then
        timeout "$timeout_seconds" "$@"
    else
        # Fallback for macOS without timeout
        "$@"
    fi
}

# Main logic with timeout
run_with_timeout 20 bash -c '

# Variables
CLAUDE_DIR=".claude"
HOOKS_DIR="$CLAUDE_DIR/hooks"
SIGNALS_DIR="$HOOKS_DIR/signals"
LOG_FILE="$SIGNALS_DIR/iteration-monitor.log"
ITERATION_HISTORY="$SIGNALS_DIR/iteration-history.json"

# Create signals directory if needed
mkdir -p "$SIGNALS_DIR"

# Initialize log
echo "$(date "+%Y-%m-%d %H:%M:%S") - Starting canvas iteration check" >> "$LOG_FILE" 2>/dev/null || true

# Function to log with timestamp
log_msg() {
    echo "$(date "+%Y-%m-%d %H:%M:%S") - $1" >> "$LOG_FILE" 2>/dev/null || true
}

# Function to detect canvas files
detect_canvas_files() {
    find . -name "*.md" -type f 2>/dev/null | head -20 | while read -r file; do
        case "$(basename "$file")" in
            *canvas*.md|*lean-canvas*.md|current-canvas.md|canvas-v*.md)
                echo "$file"
                ;;
        esac
    done
}

# Function to extract canvas version from content
extract_version() {
    local file="$1"
    if [[ -f "$file" ]]; then
        # Look for version patterns: v1, v2, version 1.0, etc.
        grep -E "^#.*[Vv]ersion|^#.*[Vv][0-9]|LEAN Canvas v[0-9]" "$file" 2>/dev/null | head -1 | \
        sed -E "s/.*[Vv]([0-9]+(\.[0-9]+)?).*/\1/" || echo "1.0"
    else
        echo "1.0"
    fi
}

# Function to count canvas segments with content
count_canvas_segments() {
    local file="$1"
    local segment_count=0

    if [[ -f "$file" ]]; then
        # Count standard 9 LEAN canvas segments
        segments=("Problem" "Customer Segments" "Value Proposition" "Solution" "Channels" "Revenue" "Cost Structure" "Key Metrics" "Unfair Advantage")

        for segment in "${segments[@]}"; do
            if grep -q "## [0-9]*\.* *$segment" "$file" 2>/dev/null; then
                # Check if segment has content (not just bullet points)
                if sed -n "/## [0-9]*\.* *$segment/,/^##/p" "$file" 2>/dev/null | grep -q "^[^#-].*[a-zA-Z]" 2>/dev/null; then
                    ((segment_count++))
                fi
            fi
        done
    fi

    echo "$segment_count"
}

# Function to detect significant changes
detect_significant_changes() {
    local file="$1"
    local changes_detected=false

    if [[ -f "$file" ]]; then
        # Check modification time (within last 5 minutes indicates recent change)
        if [[ $(find "$file" -mmin -5 2>/dev/null) ]]; then
            changes_detected=true
            log_msg "Recent modification detected in $file"
        fi

        # Check for pivot keywords in content
        if grep -qiE "(pivot|change|modify|update|iteration|feedback|validation)" "$file" 2>/dev/null; then
            changes_detected=true
            log_msg "Pivot/iteration keywords detected in $file"
        fi
    fi

    echo "$changes_detected"
}

# Function to generate iteration signals
generate_iteration_signal() {
    local canvas_file="$1"
    local version="$2"
    local segments="$3"
    local changes="$4"

    local signal_file="$SIGNALS_DIR/iteration-opportunity-$(date +%s).json"

    # Calculate completion rate (fallback if bc not available)
    local completion_rate
    if command -v bc >/dev/null 2>&1; then
        completion_rate=$(echo "scale=2; $segments / 9" | bc -l 2>/dev/null || echo "0.00")
    else
        completion_rate=$(awk "BEGIN {printf \"%.2f\", $segments/9}" 2>/dev/null || echo "0.00")
    fi

    cat > "$signal_file" << EOF
{
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "canvas_file": "$canvas_file",
  "version": "$version",
  "segments_completed": $segments,
  "completion_rate": $completion_rate,
  "significant_changes": $changes,
  "iteration_triggers": {
    "low_completion": $(( segments < 7 )),
    "recent_changes": $changes,
    "validation_needed": $(( segments >= 5 && segments < 9 ))
  },
  "recommendations": {
    "iterate_segments": $(( segments < 9 )),
    "conduct_validation": $(( segments >= 5 )),
    "consider_pivot": $changes
  }
}
EOF

    log_msg "Generated iteration signal: $signal_file"
    echo "$signal_file"
}

# Function to update iteration history
update_iteration_history() {
    local canvas_file="$1"
    local version="$2"
    local segments="$3"

    # Initialize history file if not exists
    if [[ ! -f "$ITERATION_HISTORY" ]]; then
        echo "{\"history\": []}" > "$ITERATION_HISTORY"
    fi

    # Create temporary file for jq processing (if jq available)
    if command -v jq >/dev/null 2>&1; then
        local temp_file=$(mktemp)
        jq --arg file "$canvas_file" \
           --arg version "$version" \
           --arg segments "$segments" \
           --arg timestamp "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
           ".history += [{\"timestamp\": \$timestamp, \"file\": \$file, \"version\": \$version, \"segments\": (\$segments | tonumber)}]" \
           "$ITERATION_HISTORY" > "$temp_file" && mv "$temp_file" "$ITERATION_HISTORY"
    else
        # Fallback without jq
        log_msg "jq not available, logging to plain text"
        echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) - $canvas_file v$version ($segments segments)" >> "$ITERATION_HISTORY.txt"
    fi
}

# Main execution logic
main() {
    log_msg "Canvas iteration monitoring started"

    # Detect canvas files - compatible approach
    canvas_files_temp=$(detect_canvas_files)

    if [[ -z "$canvas_files_temp" ]]; then
        log_msg "No canvas files detected, skipping iteration check"
        exit 0
    fi

    # Count files
    file_count=$(echo "$canvas_files_temp" | wc -l)
    log_msg "Found $file_count canvas file(s)"

    # Process each canvas file
    echo "$canvas_files_temp" | while IFS= read -r canvas_file; do
        if [[ -f "$canvas_file" ]]; then
            version=$(extract_version "$canvas_file")
            segments=$(count_canvas_segments "$canvas_file")
            changes=$(detect_significant_changes "$canvas_file")

            log_msg "Processing $canvas_file: v$version, $segments/9 segments, changes=$changes"

            # Generate signal if conditions met
            if [[ "$segments" -lt 9 ]] || [[ "$changes" == "true" ]]; then
                signal_file=$(generate_iteration_signal "$canvas_file" "$version" "$segments" "$changes")
                log_msg "Iteration opportunity detected, signal created: $signal_file"
            fi

            # Update iteration history
            update_iteration_history "$canvas_file" "$version" "$segments"
        fi
    done

    log_msg "Canvas iteration check completed successfully"
}

# Execute main logic with error handling
main || {
    log_msg "ERROR: Canvas iteration check failed"
    exit 1
}

'

# Hook completed successfully
exit 0