#!/bin/bash
# post-validation-test-trigger.sh
# Stage 3 of Guardian Hook Cascade: Trigger tests after validation
# Exit codes: 0=continue, 2=block test failed, 1=warning

set -e

echo "=== Guardian Stage 3: Test Trigger ==="

# Check if testing is required
if [ ! -f /tmp/guardian-state/pending-test.txt ]; then
    echo "✓ No pending tests required"
    exit 0
fi

FILE_PATH=$(cat /tmp/guardian-state/pending-test.txt)
echo "🧪 Testing: $FILE_PATH"

# Check validation results if available
if [ -f /tmp/guardian-state/validation-result.json ]; then
    VALIDATION_STATUS=$(grep -o '"status": "[^"]*"' /tmp/guardian-state/validation-result.json | cut -d'"' -f4)
    if [ "$VALIDATION_STATUS" = "FAILED" ]; then
        echo "❌ Cannot proceed to testing - validation failed"
        exit 2
    fi
    echo "✓ Validation passed - proceeding to tests"
fi

# Determine test suite
TEST_SUITE=""
TEST_SCOPE=""

if [[ "$FILE_PATH" =~ output-styles ]]; then
    TEST_SUITE="workflow-integration"
    TEST_SCOPE="output-style-tests"
elif [[ "$FILE_PATH" =~ agents ]]; then
    TEST_SUITE="agent-integration"
    TEST_SCOPE="subagent-tests"
elif [[ "$FILE_PATH" =~ hooks ]]; then
    TEST_SUITE="hook-execution"
    TEST_SCOPE="hook-tests"
elif [[ "$FILE_PATH" =~ settings\.json ]]; then
    TEST_SUITE="configuration-validation"
    TEST_SCOPE="settings-tests"
fi

echo "   Test Suite: $TEST_SUITE"
echo "   Test Scope: $TEST_SCOPE"

# Create test request
cat > /tmp/guardian-state/test-request.json << EOF
{
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "file_path": "$FILE_PATH",
  "test_suite": "$TEST_SUITE",
  "test_scope": "$TEST_SCOPE",
  "stage": "post-validation",
  "action": "trigger-test-runner"
}
EOF

# Clean up after test stage
rm -f /tmp/guardian-state/pending-test.txt

echo ""
echo "🚀 Test Execution Required!"
echo "   Next action: test-runner should be invoked"
echo "   Target: $FILE_PATH"
echo "   Suite: $TEST_SUITE"
echo ""
echo "✅ After tests pass, quality gate will evaluate overall status"

# Signal that testing is needed
echo "TEST_REQUIRED" > /tmp/guardian-state/signal.txt

exit 0  # Continue but testing is queued