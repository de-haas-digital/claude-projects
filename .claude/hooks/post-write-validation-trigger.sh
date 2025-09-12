#!/bin/bash
# post-write-validation-trigger.sh
# Stage 2 of Guardian Hook Cascade: Trigger validation after critical changes
# Exit codes: 0=continue, 2=block validation failed, 1=warning

set -e

echo "=== Guardian Stage 2: Validation Trigger ==="

# Check if validation is required
if [ ! -f /tmp/guardian-state/pending-validation.txt ]; then
    echo "✓ No pending validation required"
    exit 0
fi

FILE_PATH=$(cat /tmp/guardian-state/pending-validation.txt)
echo "📋 Validating: $FILE_PATH"

# Determine component type for validation
COMPONENT_TYPE=""
VALIDATION_SCOPE=""

if [[ "$FILE_PATH" =~ output-styles ]]; then
    COMPONENT_TYPE="output-style"
    VALIDATION_SCOPE="workflow-logic"
elif [[ "$FILE_PATH" =~ agents ]]; then
    COMPONENT_TYPE="subagent"
    VALIDATION_SCOPE="agent-specification"
elif [[ "$FILE_PATH" =~ hooks ]]; then
    COMPONENT_TYPE="hook"
    VALIDATION_SCOPE="hook-execution"
elif [[ "$FILE_PATH" =~ settings\.json ]]; then
    COMPONENT_TYPE="configuration"
    VALIDATION_SCOPE="json-structure"
else
    COMPONENT_TYPE="document"
    VALIDATION_SCOPE="general"
fi

echo "   Component Type: $COMPONENT_TYPE"
echo "   Validation Scope: $VALIDATION_SCOPE"

# Create validation request for next Task invocation
cat > /tmp/guardian-state/validation-request.json << EOF
{
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "file_path": "$FILE_PATH",
  "component_type": "$COMPONENT_TYPE",
  "validation_scope": "$VALIDATION_SCOPE",
  "stage": "post-write",
  "action": "trigger-validation-specialist"
}
EOF

# Mark for test stage
mv /tmp/guardian-state/pending-validation.txt /tmp/guardian-state/pending-test.txt

echo ""
echo "🔍 Validation Required!"
echo "   Target: $FILE_PATH"
echo "   Scope: $VALIDATION_SCOPE"
echo ""

# Create explicit action request
cat > /tmp/guardian-state/ACTION_REQUIRED.md << EOF
# 🚨 GUARDIAN ACTION REQUIRED

The guardian system detected a critical change that requires validation.

**File Changed**: $FILE_PATH
**Component Type**: $COMPONENT_TYPE
**Validation Scope**: $VALIDATION_SCOPE

## Next Action Required:

Please execute the following command to validate the change:

\`\`\`
Task: validation-specialist
Prompt: "Validate $COMPONENT_TYPE at $FILE_PATH for $VALIDATION_SCOPE compliance"
\`\`\`

After validation completes, the test stage will automatically trigger.

**Guardian Stage**: 2 of 3 (Validation)
**Status**: AWAITING VALIDATION
EOF

echo "═══════════════════════════════════════════════════════════"
echo "🚨 ACTION REQUIRED: Run validation-specialist on $FILE_PATH"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo "The guardian system requires validation before proceeding."
echo "See /tmp/guardian-state/ACTION_REQUIRED.md for details."
echo ""

# Signal that validation is needed
echo "VALIDATION_REQUIRED" > /tmp/guardian-state/signal.txt

# Create command trigger file for Claude Code to detect
cat > /tmp/guardian-state/COMMAND_TRIGGER.json << EOF
{
  "command": "guardian:validate",
  "parameters": {
    "file_path": "$FILE_PATH",
    "component_type": "$COMPONENT_TYPE",
    "validation_scope": "$VALIDATION_SCOPE"
  },
  "reason": "Guardian detected critical file change requiring validation",
  "stage": "2 of 3"
}
EOF

# Alternative: Use SubagentStop hook to chain validation after current task
echo "Chain validation after current operation completes" > /tmp/guardian-state/chain-validation.txt

# Return exit code 1 to indicate action needed (warning, not blocking)
exit 1