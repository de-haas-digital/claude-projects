#!/bin/bash
# pre-framework-communication-template-selector.sh
# Classification: Framework (Public)
# Event: PreToolUse
# Purpose: Smart template selection for communication tasks
# Domain: framework
# Performance: <1s
# Exit codes: 0=success (suggestions only, non-blocking)

set -e  # Exit on error

# Sprint 56 performance enforcement - Direct execution since this is fast (<1s)
# Early exit if not a Task tool call
if [[ "${CLAUDE_TOOL_NAME:-}" != "Task" ]]; then
    exit 0
fi

# Get task description from environment or parameters
TASK_DESC="${CLAUDE_TASK_DESCRIPTION:-$1}"

if [[ -z "$TASK_DESC" ]]; then
    exit 0  # No task description, nothing to analyze
fi

echo "📧 Communication Template Selector Analysis" >&2
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" >&2

# Initialize analysis variables
SMB_SCORE=0
CONSULTANT_SCORE=0
DEVELOPER_SCORE=0
PARTNER_SCORE=0

# Convert to lowercase for analysis
TASK_LOWER=$(echo "$TASK_DESC" | tr "[:upper:]" "[:lower:]")

# SMB Indicators Analysis
echo "🏢 SMB Indicators:" >&2
if echo "$TASK_LOWER" | grep -qE "(small business|smb|startup|entrepreneur|local business|customer|client|sales|marketing|proposal)"; then
    SMB_SCORE=$((SMB_SCORE + 3))
    echo "  • Business context detected (+3)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(budget|cost|affordable|roi|return|investment|pricing)"; then
    SMB_SCORE=$((SMB_SCORE + 2))
    echo "  • Financial context detected (+2)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(website|social media|branding|logo|content|blog)"; then
    SMB_SCORE=$((SMB_SCORE + 1))
    echo "  • Marketing context detected (+1)" >&2
fi

# Consultant Indicators Analysis
echo "🤝 Consultant/Partner Indicators:" >&2
if echo "$TASK_LOWER" | grep -qE "(consultant|consulting|partner|collaboration|strategic|advisory|expertise|professional services)"; then
    CONSULTANT_SCORE=$((CONSULTANT_SCORE + 3))
    echo "  • Consulting context detected (+3)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(proposal|statement of work|sow|engagement|project scope|deliverables)"; then
    CONSULTANT_SCORE=$((CONSULTANT_SCORE + 2))
    echo "  • Professional engagement detected (+2)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(methodology|framework|best practices|industry standard|compliance)"; then
    CONSULTANT_SCORE=$((CONSULTANT_SCORE + 1))
    echo "  • Methodology context detected (+1)" >&2
fi

# Developer Indicators Analysis
echo "💻 Developer Indicators:" >&2
if echo "$TASK_LOWER" | grep -qE "(code|programming|development|api|software|technical|implementation|deployment)"; then
    DEVELOPER_SCORE=$((DEVELOPER_SCORE + 3))
    echo "  • Technical context detected (+3)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(repository|github|git|version control|ci/cd|testing|debugging)"; then
    DEVELOPER_SCORE=$((DEVELOPER_SCORE + 2))
    echo "  • Development workflow detected (+2)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(documentation|readme|spec|requirements|architecture|design)"; then
    DEVELOPER_SCORE=$((DEVELOPER_SCORE + 1))
    echo "  • Documentation context detected (+1)" >&2
fi

# Partner Indicators Analysis
echo "🤝 Partner Indicators:" >&2
if echo "$TASK_LOWER" | grep -qE "(partnership|alliance|integration|vendor|supplier|collaboration)"; then
    PARTNER_SCORE=$((PARTNER_SCORE + 3))
    echo "  • Partnership context detected (+3)" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(contract|agreement|terms|negotiation|deal|relationship)"; then
    PARTNER_SCORE=$((PARTNER_SCORE + 2))
    echo "  • Contractual context detected (+2)" >&2
fi

# Determine primary audience
MAX_SCORE=0
PRIMARY_AUDIENCE=""

if [[ $SMB_SCORE -gt $MAX_SCORE ]]; then
    MAX_SCORE=$SMB_SCORE
    PRIMARY_AUDIENCE="SMB"
fi

if [[ $CONSULTANT_SCORE -gt $MAX_SCORE ]]; then
    MAX_SCORE=$CONSULTANT_SCORE
    PRIMARY_AUDIENCE="CONSULTANT"
fi

if [[ $DEVELOPER_SCORE -gt $MAX_SCORE ]]; then
    MAX_SCORE=$DEVELOPER_SCORE
    PRIMARY_AUDIENCE="DEVELOPER"
fi

if [[ $PARTNER_SCORE -gt $MAX_SCORE ]]; then
    MAX_SCORE=$PARTNER_SCORE
    PRIMARY_AUDIENCE="PARTNER"
fi

# Output recommendations
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" >&2
echo "📊 Audience Analysis Results:" >&2
echo "  • SMB Score: $SMB_SCORE" >&2
echo "  • Consultant Score: $CONSULTANT_SCORE" >&2
echo "  • Developer Score: $DEVELOPER_SCORE" >&2
echo "  • Partner Score: $PARTNER_SCORE" >&2
echo "" >&2

if [[ $MAX_SCORE -eq 0 ]]; then
    echo "🎯 Recommendation: GENERAL template (no specific audience detected)" >&2
    echo "📝 Suggested approach: Professional, clear, and adaptable tone" >&2
else
    echo "🎯 Primary Audience: $PRIMARY_AUDIENCE (Score: $MAX_SCORE)" >&2

    case "$PRIMARY_AUDIENCE" in
        "SMB")
            echo "📝 Template Library: SMB Communication Templates" >&2
            echo "  • Focus: Clear value proposition, budget considerations" >&2
            echo "  • Tone: Professional but accessible, ROI-focused" >&2
            echo "  • Examples: Project proposals, service descriptions, pricing discussions" >&2
            echo "  • Variables: {business_name}, {industry}, {pain_points}, {solutions}" >&2
            ;;
        "CONSULTANT")
            echo "📝 Template Library: Partner/Consultant Templates" >&2
            echo "  • Focus: Strategic collaboration, expertise sharing" >&2
            echo "  • Tone: Professional, methodology-oriented" >&2
            echo "  • Examples: Partnership proposals, consulting agreements, strategic recommendations" >&2
            echo "  • Variables: {consultant_name}, {expertise_area}, {methodology}, {deliverables}" >&2
            ;;
        "DEVELOPER")
            echo "📝 Template Library: Developer Communication Templates" >&2
            echo "  • Focus: Technical accuracy, implementation details" >&2
            echo "  • Tone: Technical, precise, documentation-focused" >&2
            echo "  • Examples: Technical specifications, code reviews, implementation guides" >&2
            echo "  • Variables: {technology_stack}, {repository}, {requirements}, {timeline}" >&2
            ;;
        "PARTNER")
            echo "📝 Template Library: Partnership Communication Templates" >&2
            echo "  • Focus: Mutual benefits, integration opportunities" >&2
            echo "  • Tone: Collaborative, strategic, relationship-building" >&2
            echo "  • Examples: Partnership agreements, integration proposals, joint ventures" >&2
            echo "  • Variables: {partner_name}, {integration_points}, {mutual_benefits}, {terms}" >&2
            ;;
    esac
fi

echo "" >&2
echo "💡 Customization Suggestions:" >&2

# Context-specific suggestions
if echo "$TASK_LOWER" | grep -qE "(urgent|asap|deadline|time.sensitive)"; then
    echo "  • Add urgency indicators to template" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(follow.up|response|reply|update)"; then
    echo "  • Use follow-up template variant" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(introduction|new|first.time|initial)"; then
    echo "  • Use introduction template variant" >&2
fi

if echo "$TASK_LOWER" | grep -qE "(meeting|call|discussion|presentation)"; then
    echo "  • Include meeting/call scheduling elements" >&2
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" >&2
echo "✨ Template selector analysis complete" >&2

exit 0  # Always success (suggestions only, non-blocking)