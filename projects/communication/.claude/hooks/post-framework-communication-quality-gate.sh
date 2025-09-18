#!/bin/bash
# post-communication-quality-gate.sh
# Classification: Framework (Public)
# Event: PostToolUse (Write, Edit)
# Purpose: Quality gate for communication content validation
# Domain: communication
# Performance: <5 seconds (Framework tier)
# Exit codes: 0=success, 1=minor issues (warnings), 2=major issues (block)

set -e  # Exit on error

# Sprint 56 timeout enforcement - Framework tier limit
timeout 10 bash -c '

# Main validation logic with 5-second sub-timeout for editorial checks
timeout 5 bash -c "

# Check if this is a content creation operation
if [[ \"\$CLAUDE_TOOL_NAME\" != \"Write\" && \"\$CLAUDE_TOOL_NAME\" != \"Edit\" ]]; then
    exit 0  # Not a content operation, skip
fi

# Get the file path from tool parameters
FILE_PATH=\"\$CLAUDE_TOOL_PARAMETER_file_path\"
CONTENT=\"\$CLAUDE_TOOL_PARAMETER_content\"

if [[ -z \"\$FILE_PATH\" && -z \"\$CONTENT\" ]]; then
    exit 0  # No content to validate
fi

# Read content for validation
if [[ -n \"\$FILE_PATH\" && -f \"\$FILE_PATH\" ]]; then
    VALIDATION_CONTENT=\$(cat \"\$FILE_PATH\")
elif [[ -n \"\$CONTENT\" ]]; then
    VALIDATION_CONTENT=\"\$CONTENT\"
else
    exit 0  # No accessible content
fi

# Skip validation for certain file types
if [[ \"\$FILE_PATH\" =~ \\.(json|yaml|yml|sh|js|py|ts|tsx|jsx|css|scss|sql|log)\$ ]]; then
    exit 0  # Technical files, skip editorial validation
fi

# Initialize quality metrics
ISSUES_FOUND=0
WARNINGS_FOUND=0

# 1. Anti-pattern detection (vague superlatives)
ANTI_PATTERNS=(
    \"revolutionary\"
    \"groundbreaking\"
    \"cutting-edge\"
    \"world-class\"
    \"state-of-the-art\"
    \"paradigm-shifting\"
    \"game-changing\"
    \"next-generation\"
    \"industry-leading\"
    \"breakthrough\"
)

echo \"🔍 Checking for marketing anti-patterns...\"
for pattern in \"\${ANTI_PATTERNS[@]}\"; do
    if echo \"\$VALIDATION_CONTENT\" | grep -i \"\$pattern\" >/dev/null 2>&1; then
        echo \"⚠️  Found vague superlative: '\$pattern'\"
        ((WARNINGS_FOUND++))
    fi
done

# 2. Passive voice detection (simple heuristic)
echo \"🔍 Checking for passive voice patterns...\"
PASSIVE_PATTERNS=(
    \"is being\"
    \"was being\"
    \"has been\"
    \"have been\"
    \"will be\"
    \"can be\"
    \"should be\"
    \"must be\"
)

PASSIVE_COUNT=0
for pattern in \"\${PASSIVE_PATTERNS[@]}\"; do
    COUNT=\$(echo \"\$VALIDATION_CONTENT\" | grep -o -i \"\$pattern\" | wc -l)
    PASSIVE_COUNT=\$((PASSIVE_COUNT + COUNT))
done

TOTAL_SENTENCES=\$(echo \"\$VALIDATION_CONTENT\" | grep -o '\\.\\|!\\|?' | wc -l)
if [[ \$TOTAL_SENTENCES -gt 0 ]]; then
    PASSIVE_PERCENTAGE=\$((PASSIVE_COUNT * 100 / TOTAL_SENTENCES))
    if [[ \$PASSIVE_PERCENTAGE -gt 30 ]]; then
        echo \"⚠️  High passive voice usage: \${PASSIVE_PERCENTAGE}% (recommend <20%)\"
        ((WARNINGS_FOUND++))
    fi
fi

# 3. Jargon density check
echo \"🔍 Checking for jargon density...\"
JARGON_TERMS=(
    \"leverage\"
    \"utilize\"
    \"optimize\"
    \"streamline\"
    \"synergy\"
    \"paradigm\"
    \"scalable\"
    \"robust\"
    \"enterprise\"
    \"solution\"
    \"methodology\"
    \"framework\"
    \"ecosystem\"
    \"holistic\"
    \"seamless\"
)

JARGON_COUNT=0
for term in \"\${JARGON_TERMS[@]}\"; do
    COUNT=\$(echo \"\$VALIDATION_CONTENT\" | grep -o -i \"\$term\" | wc -l)
    JARGON_COUNT=\$((JARGON_COUNT + COUNT))
done

WORD_COUNT=\$(echo \"\$VALIDATION_CONTENT\" | wc -w)
if [[ \$WORD_COUNT -gt 0 ]]; then
    JARGON_PERCENTAGE=\$((JARGON_COUNT * 100 / WORD_COUNT))
    if [[ \$JARGON_PERCENTAGE -gt 5 ]]; then
        echo \"⚠️  High jargon density: \${JARGON_PERCENTAGE}% (recommend <3%)\"
        ((WARNINGS_FOUND++))
    fi
fi

# 4. Sentence complexity check (simple word count heuristic)
echo \"🔍 Checking sentence complexity...\"
LONG_SENTENCES=0
while IFS= read -r sentence; do
    if [[ -n \"\$sentence\" ]]; then
        WORD_COUNT_SENTENCE=\$(echo \"\$sentence\" | wc -w)
        if [[ \$WORD_COUNT_SENTENCE -gt 25 ]]; then
            ((LONG_SENTENCES++))
        fi
    fi
done < <(echo \"\$VALIDATION_CONTENT\" | tr '.!?' '\\n')

if [[ \$LONG_SENTENCES -gt 0 && \$TOTAL_SENTENCES -gt 0 ]]; then
    COMPLEX_PERCENTAGE=\$((LONG_SENTENCES * 100 / TOTAL_SENTENCES))
    if [[ \$COMPLEX_PERCENTAGE -gt 20 ]]; then
        echo \"⚠️  High sentence complexity: \${COMPLEX_PERCENTAGE}% sentences >25 words (recommend <15%)\"
        ((WARNINGS_FOUND++))
    fi
fi

# 5. Accessibility check (simple patterns)
echo \"🔍 Checking accessibility patterns...\"

# Check for unexplained acronyms (basic pattern)
ACRONYMS=\$(echo \"\$VALIDATION_CONTENT\" | grep -o '\\b[A-Z]\\{2,\\}\\b' | sort | uniq)
if [[ -n \"\$ACRONYMS\" ]]; then
    echo \"💡 Found acronyms (ensure they are explained): \$(echo \"\$ACRONYMS\" | tr '\\n' ' ')\"
fi

# Check for complex terminology without explanation
COMPLEX_TERMS=(
    \"API\"
    \"SDK\"
    \"CLI\"
    \"MCP\"
    \"JSON\"
    \"YAML\"
)

for term in \"\${COMPLEX_TERMS[@]}\"; do
    if echo \"\$VALIDATION_CONTENT\" | grep -i \"\$term\" >/dev/null 2>&1; then
        if ! echo \"\$VALIDATION_CONTENT\" | grep -i \"\$term.*is\\|what.*\$term\\|\$term.*means\" >/dev/null 2>&1; then
            echo \"💡 Technical term '\$term' may need explanation for global audience\"
        fi
    fi
done

# Quality gate decision
echo \"\"
echo \"📊 Quality Gate Results:\"
echo \"   Warnings found: \$WARNINGS_FOUND\"
echo \"   Issues found: \$ISSUES_FOUND\"

if [[ \$ISSUES_FOUND -gt 0 ]]; then
    echo \"❌ Major quality issues detected - content revision recommended\"
    exit 2
elif [[ \$WARNINGS_FOUND -gt 3 ]]; then
    echo \"⚠️  Multiple quality warnings - consider editorial review\"
    exit 1
elif [[ \$WARNINGS_FOUND -gt 0 ]]; then
    echo \"⚠️  Minor quality warnings found - content acceptable\"
    exit 1
else
    echo \"✅ Quality standards met\"
    exit 0
fi

" # End of 5-second editorial validation

' # End of 10-second framework timeout

# If we reach here, validation completed successfully
exit 0