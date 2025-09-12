#!/bin/bash
# pre-write-guardian.sh
# Stage 1 of Guardian Hook Cascade: Detect critical changes
# Exit codes: 0=continue, 2=block, 1=warning

set -e

echo "=== Guardian Stage 1: Change Detection ==="

# Get file path from tool parameters
FILE_PATH="${TOOL_PARAMETERS:-}"
if [ -z "$FILE_PATH" ]; then
    # Try to extract from environment
    FILE_PATH="${FILE_PATH:-}"
fi

# Detect critical framework files
CRITICAL=false
VALIDATION_REQUIRED=false
TEST_REQUIRED=false

if [[ "$FILE_PATH" =~ \.claude/output-styles/.*\.md$ ]]; then
    echo "⚠️  CRITICAL: Modifying output-style definition"
    CRITICAL=true
    VALIDATION_REQUIRED=true
    TEST_REQUIRED=true
elif [[ "$FILE_PATH" =~ \.claude/agents/.*\.md$ ]]; then
    echo "⚠️  CRITICAL: Modifying subagent definition"
    CRITICAL=true
    VALIDATION_REQUIRED=true
    TEST_REQUIRED=true
elif [[ "$FILE_PATH" =~ \.claude/hooks/.*\.sh$ ]]; then
    echo "⚠️  CRITICAL: Modifying hook script"
    CRITICAL=true
    VALIDATION_REQUIRED=true
    TEST_REQUIRED=true
elif [[ "$FILE_PATH" =~ \.claude/settings\.json$ ]]; then
    echo "⚠️  CRITICAL: Modifying hook configuration"
    CRITICAL=true
    VALIDATION_REQUIRED=true
    TEST_REQUIRED=true
elif [[ "$FILE_PATH" =~ projects/.*/00-pm/.*\.md$ ]]; then
    echo "⚡ Project management file - validation recommended"
    VALIDATION_REQUIRED=true
elif [[ "$FILE_PATH" =~ ops/validation/.*\.md$ ]]; then
    echo "📋 Validation report - no further validation needed"
else
    echo "✓ Non-critical file: $FILE_PATH"
fi

# Create guardian state directory
mkdir -p /tmp/guardian-state

# Store state for next stages
if [ "$CRITICAL" = true ]; then
    cat > /tmp/guardian-state/change-detection.json << EOF
{
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "file_path": "$FILE_PATH",
  "critical": true,
  "validation_required": $VALIDATION_REQUIRED,
  "test_required": $TEST_REQUIRED,
  "stage": "pre-write"
}
EOF
    echo "$FILE_PATH" > /tmp/guardian-state/pending-validation.txt
    
    echo ""
    echo "🛡️  Guardian Protection Active"
    echo "   This change will trigger:"
    [ "$VALIDATION_REQUIRED" = true ] && echo "   → Validation (Stage 2)"
    [ "$TEST_REQUIRED" = true ] && echo "   → Testing (Stage 3)"
    echo "   → Quality Gate (Final)"
fi

# Set environment for cascade
export GUARDIAN_ACTIVE=true
export REQUIRES_VALIDATION=$VALIDATION_REQUIRED
export REQUIRES_TEST=$TEST_REQUIRED

exit 0  # Allow change but mark for validation