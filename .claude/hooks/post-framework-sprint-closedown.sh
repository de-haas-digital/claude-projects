#!/bin/bash
# post-framework-sprint-closedown.sh
# Classification: Framework (Public)
# Event: PostToolUse (post-write)
# Purpose: Trigger automatic closedown ceremony after validation phase
# Domain: framework
# Performance: 3-5s
# Exit codes: 0=success (informational only)

set -e

# Check if this is a validation completion trigger
FILE_PATH="${1:-}"
if [[ -z "$FILE_PATH" ]]; then
    exit 0  # No file path, skip
fi

# Detect validation completion patterns
if [[ "$FILE_PATH" =~ (validation-report|test-results|VALIDATED) ]]; then
    # Set closedown pending state
    if [[ ! -f ".ceremony-state.json" ]]; then
        echo '{"closedown_pending":true}' > .ceremony-state.json
    else
        # Update existing state (simple approach without jq dependency)
        grep -q '"closedown_pending"' .ceremony-state.json 2>/dev/null || echo '{"closedown_pending":true}' > .ceremony-state.json
    fi

    # Minimal informational message
    echo "📦 Validation complete. Auto-closing sprint..."
fi

exit 0  # Always informational, never block