#!/bin/bash
# pre-cpb-sprint-enforce.sh
# Classification: Framework Quality
# Event: PreToolUse
# Purpose: Enforce sprint creation for claude-projects-builder architectural work
# Exit codes: 0=success, 2=block, 1=warning

set -e

# Get environment variables
TOOL_NAME="${TOOL_NAME:-}"
TOOL_PARAMETERS="${TOOL_PARAMETERS:-}"
FILE_PATH="${FILE_PATH:-}"

# Skip if no tool parameters available
if [[ -z "$TOOL_PARAMETERS" ]]; then
    exit 0
fi

# Check if current output-style is claude-projects-builder
# We check for the presence of this output style in the current context
CURRENT_STYLE=""
if [[ -f "/tmp/claude-output-style" ]]; then
    CURRENT_STYLE=$(cat /tmp/claude-output-style 2>/dev/null || echo "")
fi

# Also check environment variable
if [[ -z "$CURRENT_STYLE" ]]; then
    CURRENT_STYLE="${CLAUDE_OUTPUT_STYLE:-}"
fi

# If not claude-projects-builder, exit early
if [[ "$CURRENT_STYLE" != "claude-projects-builder" ]]; then
    exit 0
fi

# Detect architectural work patterns
is_architectural_work() {
    local params="$1"
    local tool="$2"

    # Check file paths and content patterns for architectural work
    if echo "$params" | grep -q "\.claude/output-styles/"; then
        return 0  # Creating/editing output-styles
    fi

    if echo "$params" | grep -q "\.claude/agents/"; then
        return 0  # Creating/editing subagents
    fi

    if echo "$params" | grep -q "\.claude/hooks/"; then
        return 0  # Creating/editing hooks
    fi

    if echo "$params" | grep -q "\.claude/commands/"; then
        return 0  # Creating/editing commands
    fi

    # Check for architectural content patterns
    if echo "$params" | grep -qi "architecture\|workflow\|methodology\|framework\|output-style\|subagent"; then
        return 0  # Architecture documentation
    fi

    # Check for builder modification patterns
    if echo "$params" | grep -qi "claude-projects-builder\|5-phase\|parallel.*chains"; then
        return 0  # Builder self-modification
    fi

    return 1  # Not architectural work
}

# Check if this is architectural work
if ! is_architectural_work "$TOOL_PARAMETERS" "$TOOL_NAME"; then
    exit 0  # Not architectural work, allow
fi

# Check if we're already in a sprint directory
CURRENT_DIR=$(pwd)
if [[ "$CURRENT_DIR" == */projects/claude-projects-development/mvp/00-pm/05-sprints/sprint-* ]]; then
    exit 0  # Already in sprint context, allow
fi

# Check for active sprint existence
SPRINT_BASE_DIR="/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp/00-pm/05-sprints"
ACTIVE_SPRINT=""

if [[ -d "$SPRINT_BASE_DIR" ]]; then
    # Find the most recent sprint
    ACTIVE_SPRINT=$(ls -d "$SPRINT_BASE_DIR"/sprint-* 2>/dev/null | sort -V | tail -1 | xargs basename 2>/dev/null || echo "")
fi

# If no sprint exists, block with clear message
if [[ -z "$ACTIVE_SPRINT" ]]; then
    echo "🚨 SPRINT ENFORCEMENT: Architectural work detected without sprint context" >&2
    echo "" >&2
    echo "❌ BLOCKED: Claude-projects-builder architectural work requires proper sprint management." >&2
    echo "" >&2
    echo "📋 Detected architectural patterns:" >&2
    echo "   • Tool: $TOOL_NAME" >&2

    if echo "$TOOL_PARAMETERS" | grep -q "\.claude/"; then
        echo "   • Framework configuration file modification" >&2
    fi

    if echo "$TOOL_PARAMETERS" | grep -qi "architecture\|workflow\|methodology"; then
        echo "   • Architecture documentation" >&2
    fi

    if echo "$TOOL_PARAMETERS" | grep -qi "claude-projects-builder"; then
        echo "   • Builder self-modification" >&2
    fi

    echo "" >&2
    echo "🎯 REQUIRED ACTION:" >&2
    echo "   1. Create a new sprint: cd projects/claude-projects-development/mvp/00-pm/05-sprints/" >&2
    echo "   2. mkdir sprint-XX (where XX is next sprint number)" >&2
    echo "   3. Initialize sprint structure with 01-architecture/, 02-operations/, etc." >&2
    echo "   4. Work within the sprint context" >&2
    echo "" >&2
    echo "🔍 WHY: The claude-projects-builder MUST follow its own 5-phase workflow." >&2
    echo "   All architectural changes require proper sprint planning and documentation." >&2
    echo "" >&2

    exit 2  # Block execution
fi

# Sprint exists but we're not working in it - provide guidance
echo "⚠️ SPRINT CONTEXT: Architectural work detected outside sprint directory" >&2
echo "" >&2
echo "📊 Sprint Status:" >&2
echo "   • Active sprint: $ACTIVE_SPRINT" >&2
echo "   • Current location: $CURRENT_DIR" >&2
echo "   • Expected location: $SPRINT_BASE_DIR/$ACTIVE_SPRINT/" >&2
echo "" >&2
echo "💡 RECOMMENDATION:" >&2
echo "   cd $SPRINT_BASE_DIR/$ACTIVE_SPRINT/" >&2
echo "   Then repeat your architectural work within the sprint context." >&2
echo "" >&2
echo "🔄 Proceeding with WARNING - consider working within sprint structure for better tracking." >&2

exit 1  # Warning but allow