#!/bin/bash
# pre-communication-segment-check.sh
# Classification: Domain (Private)
# Event: PreToolUse (Write, MultiEdit)
# Purpose: Validate segment targeting in communication content
# Domain: communication
# Performance: <2 seconds
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Early exit if not communication-related content
FILE_PATH="${CLAUDE_TOOL_PARAMETERS:-}"

# Extract file path from tool parameters (Write/MultiEdit)
if [[ "$FILE_PATH" =~ \"file_path\"[[:space:]]*:[[:space:]]*\"([^\"]+)\" ]]; then
    TARGET_FILE="${BASH_REMATCH[1]}"
elif [[ "$FILE_PATH" =~ file_path[[:space:]]*=[[:space:]]*([^[:space:]]+) ]]; then
    TARGET_FILE="${BASH_REMATCH[1]}"
else
    # No file path detected, skip validation
    exit 0
fi

# Communication content detection patterns
if [[ ! "$TARGET_FILE" =~ (communication|messaging|templates|marketing|outreach|proposals|pitch) ]]; then
    # Not communication content, skip validation
    exit 0
fi

# Read content from tool parameters for analysis
CONTENT="${CLAUDE_TOOL_PARAMETERS:-}"

# Segment detection patterns
SEGMENT_PATTERNS=(
    "SMB|small business|small-medium business"
    "consultant|consulting|advisory"
    "partner|partnership|collaboration"
    "developer|engineering|technical"
    "enterprise|corporate|large business"
)

# Pain point patterns (87% failure, talent shortage, etc.)
PAIN_PATTERNS=(
    "87%.*fail|failure.*87%"
    "talent shortage|skill gap|resource constraint"
    "time pressure|deadline|urgent"
    "cost overrun|budget.*exceed|expensive"
    "complexity|complicated|difficult"
    "inefficient|waste|bottleneck"
)

# Value quantification patterns
VALUE_PATTERNS=(
    "[0-9]+%.*improve|increase.*[0-9]+%"
    "[0-9]+x.*faster|speed.*[0-9]+x"
    "\$[0-9,]+.*save|reduce.*\$[0-9,]+"
    "[0-9]+.*hours?.*save|save.*[0-9]+.*hours?"
    "[0-9]+.*days?.*faster|reduce.*[0-9]+.*days?"
    "[0-9]+.*months?|[0-9]+.*weeks?"
)

# Call-to-action patterns
CTA_PATTERNS=(
    "schedule.*call|book.*meeting"
    "contact.*us|reach.*out|get.*in.*touch"
    "learn.*more|find.*out|discover"
    "start.*today|begin.*now|get.*started"
    "request.*demo|see.*demo|try.*now"
    "download|access|claim"
)

# Segment validation
SEGMENT_FOUND=0
for pattern in "${SEGMENT_PATTERNS[@]}"; do
    if [[ "$CONTENT" =~ $pattern ]]; then
        SEGMENT_FOUND=1
        break
    fi
done

# Pain point validation
PAIN_FOUND=0
for pattern in "${PAIN_PATTERNS[@]}"; do
    if [[ "$CONTENT" =~ $pattern ]]; then
        PAIN_FOUND=1
        break
    fi
done

# Value quantification validation
VALUE_FOUND=0
for pattern in "${VALUE_PATTERNS[@]}"; do
    if [[ "$CONTENT" =~ $pattern ]]; then
        VALUE_FOUND=1
        break
    fi
done

# Call-to-action validation
CTA_FOUND=0
for pattern in "${CTA_PATTERNS[@]}"; do
    if [[ "$CONTENT" =~ $pattern ]]; then
        CTA_FOUND=1
        break
    fi
done

# Validation logic
if [[ $SEGMENT_FOUND -eq 0 ]]; then
    echo "❌ BLOCK: No target segment specified (SMB, consultant, partner, developer, enterprise)" >&2
    echo "Communication content must clearly identify target audience" >&2
    exit 2
fi

if [[ $VALUE_FOUND -eq 0 ]]; then
    echo "❌ BLOCK: No value quantification found (percentages, metrics, time savings)" >&2
    echo "Communication must include measurable value propositions" >&2
    exit 2
fi

# Warning conditions for optimization opportunities
WARNING_COUNT=0
if [[ $PAIN_FOUND -eq 0 ]]; then
    echo "⚠️ WARNING: No specific pain points addressed (87% failure, talent shortage, etc.)" >&2
    WARNING_COUNT=$((WARNING_COUNT + 1))
fi

if [[ $CTA_FOUND -eq 0 ]]; then
    echo "⚠️ WARNING: No clear call-to-action detected" >&2
    WARNING_COUNT=$((WARNING_COUNT + 1))
fi

if [[ $WARNING_COUNT -gt 0 ]]; then
    echo "Communication could be more effective with pain points and clear CTA" >&2
    exit 1
fi

echo "✓ Communication segment targeting validated successfully" >&2
exit 0