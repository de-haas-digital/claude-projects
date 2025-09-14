#!/bin/bash
# Hook: pre-task-validate-subagent.sh
# Purpose: Validate correct subagent invocation patterns
# Trigger: PreToolUse when TOOL_NAME="Task"

# Only validate Task tool usage
if [[ "$TOOL_NAME" != "Task" ]]; then
    exit 0
fi

# Extract subagent_type and prompt from parameters
SUBAGENT_TYPE=$(echo "$TOOL_PARAMETERS" | jq -r '.subagent_type // ""' 2>/dev/null)
PROMPT=$(echo "$TOOL_PARAMETERS" | jq -r '.prompt // ""' 2>/dev/null)

# Check for incorrect pattern: general-purpose with deep-research prompt
if [[ "$SUBAGENT_TYPE" == "general-purpose" ]] && [[ "$PROMPT" == *"deep-research-"* ]]; then
    echo "❌ SUBAGENT INVOCATION ERROR" >&2
    echo "" >&2
    echo "You're trying to use 'general-purpose' with a deep-research prompt." >&2
    echo "This is incorrect. Use the actual subagent name as subagent_type:" >&2
    echo "" >&2
    echo "WRONG: subagent_type='general-purpose'" >&2
    echo "RIGHT: subagent_type='deep-research-research-planner'" >&2
    echo "" >&2
    echo "Available deep-research subagents:" >&2
    echo "- deep-research-research-planner" >&2
    echo "- deep-research-web-searcher" >&2
    echo "- deep-research-fact-checker" >&2
    echo "- deep-research-citation-manager" >&2
    echo "- deep-research-knowledge-manager" >&2
    echo "- deep-research-summary-synthesizer" >&2
    exit 2  # Block execution
fi

# Check for another incorrect pattern: mentioning subagent in prompt description
if [[ "$SUBAGENT_TYPE" == "general-purpose" ]] && [[ "$PROMPT" == *"You are the deep-research-"* || "$PROMPT" == *"Acting as deep-research-"* ]]; then
    echo "⚠️ SUBAGENT USAGE WARNING" >&2
    echo "" >&2
    echo "You're describing a subagent role in the prompt instead of using subagent_type." >&2
    echo "" >&2
    echo "Instead of:" >&2
    echo "  subagent_type='general-purpose'" >&2
    echo "  prompt='You are the deep-research-web-searcher...'" >&2
    echo "" >&2
    echo "Use:" >&2
    echo "  subagent_type='deep-research-web-searcher'" >&2
    echo "  prompt='[Your actual search request]'" >&2
    # Warning only - don't block
fi

exit 0