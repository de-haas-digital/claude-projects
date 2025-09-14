#!/bin/bash

# Domain Detection Hook
# Detects domain mismatches and advises user to manually switch output-styles
# Provides clear guidance but requires user action for security

set -e

# Hook metadata
HOOK_NAME="auto-switch-injector"
HOOK_EVENT="UserPromptSubmit"

# Log that the hook is being called (for debugging)
echo "🔧 UserPromptSubmit hook triggered at $(date)" >> /tmp/hook-debug.log
echo "🔧 Hook received: '$*'" >> /tmp/hook-debug.log
echo "🔧 All env vars:" >> /tmp/hook-debug.log
env | grep -E "(prompt|user|message|PROMPT|USER|MESSAGE)" >> /tmp/hook-debug.log 2>/dev/null || echo "No relevant env vars" >> /tmp/hook-debug.log

# Debug: Log all available environment variables for debugging
if [[ "${VERBOSE:-}" == "1" ]]; then
    echo "=== HOOK DEBUG INFO ===" >&2
    echo "Hook Event: ${hook_event_name:-unknown}" >&2
    echo "Session ID: ${session_id:-unknown}" >&2
    echo "CWD: ${cwd:-unknown}" >&2
    echo "Available ENV vars:" >&2
    env | grep -E "(USER|CLAUDE|prompt|PROMPT)" >&2 || echo "No relevant env vars found" >&2
    echo "=== END DEBUG ===" >&2
fi

# Read JSON input from stdin (UserPromptSubmit hook format)
if [[ -t 0 ]]; then
    # No stdin available (running manually)
    USER_PROMPT="${USER_MESSAGE:-$1}"
else
    # Read JSON from stdin and extract prompt
    INPUT_JSON=$(cat)
    echo "🔧 Raw JSON input: $INPUT_JSON" >> /tmp/hook-debug.log
    
    # Extract prompt from JSON using jq or basic parsing
    if command -v jq &> /dev/null; then
        USER_PROMPT=$(echo "$INPUT_JSON" | jq -r '.prompt // empty')
    else
        # Fallback: basic grep parsing
        USER_PROMPT=$(echo "$INPUT_JSON" | grep -o '"prompt":"[^"]*"' | sed 's/"prompt":"//;s/"//')
    fi
fi

echo "🔧 Extracted prompt: '$USER_PROMPT'" >> /tmp/hook-debug.log

# If no prompt available, exit without modification
if [[ -z "$USER_PROMPT" ]]; then
    echo "🔧 No user prompt found in hook input" >> /tmp/hook-debug.log
    exit 0
fi

# Run domain analysis on the user prompt
USER_MESSAGE="$USER_PROMPT" /Users/stephan/GitHub/claude-projects/.claude/hooks/pre-domain-boundary-check.sh

# Check if domain context was generated
CONTEXT_FILE="/tmp/claude-context/domain-context.json"
if [[ ! -f "$CONTEXT_FILE" ]]; then
    # No analysis available, proceed with original prompt
    exit 0
fi

# Parse the domain analysis results
SUGGESTED_DOMAIN=$(cat "$CONTEXT_FILE" | grep -o '"suggested_domain": "[^"]*"' | cut -d'"' -f4)
CONFIDENCE=$(cat "$CONTEXT_FILE" | grep -o '"confidence": "[^"]*"' | cut -d'"' -f4)

# Only auto-switch for high confidence detections
if [[ "$CONFIDENCE" != "high" ]]; then
    exit 0
fi

# Skip if no suggested domain
if [[ -z "$SUGGESTED_DOMAIN" || "$SUGGESTED_DOMAIN" == "null" ]]; then
    exit 0
fi

# Get current output style (if available)
# This would need to be provided by Claude Code environment
CURRENT_STYLE="${CLAUDE_OUTPUT_STYLE:-unknown}"

# Check if we're already in the correct domain
if [[ "$CURRENT_STYLE" == "$SUGGESTED_DOMAIN" ]]; then
    # Already in correct domain, no switch needed
    exit 0
fi

# Create the auto-switch command injection
AUTO_SWITCH_COMMAND="/output-style $SUGGESTED_DOMAIN"

# Log the domain detection for transparency
echo "🤖 DOMAIN DETECTION: Detected $SUGGESTED_DOMAIN domain with $CONFIDENCE confidence" >&2
echo "📌 USER ACTION REQUIRED: Please execute: $AUTO_SWITCH_COMMAND" >&2

# UserPromptSubmit hooks inject context, they don't modify the actual user prompt
# Instead of trying to inject executable commands, provide clear instructions

# Create JSON output format for proper context injection
cat << EOF
{
  "hookSpecificOutput": {
    "hookEventName": "UserPromptSubmit",
    "additionalContext": "⚠️ DOMAIN MISMATCH DETECTED: Your request appears to be for the $SUGGESTED_DOMAIN domain, but you're currently using a different output-style.\n\n👉 YOU MUST MANUALLY EXECUTE this command: $AUTO_SWITCH_COMMAND\n\nThen repeat your request after YOU have switched to the correct domain-specific output-style."
  }
}
EOF

# Log the injection for debugging
if [[ "${VERBOSE:-}" == "1" ]]; then
    echo "Auto-switch context injection created:" >&2
    echo "  Suggested command: $AUTO_SWITCH_COMMAND" >&2
    echo "  Detection confidence: $CONFIDENCE" >&2
fi

exit 0