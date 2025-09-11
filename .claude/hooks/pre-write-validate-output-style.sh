#!/bin/bash
# pre-write-validate-output-style.sh
# Hook: PreToolUse - Output-Style Quality Validation
# Purpose: Validate output-style quality before creation to ensure framework compliance
# Timeout: Executes in under 1 second for basic checks, with optional deeper validation

set -euo pipefail

# Performance tracking - must complete under 1 second for basic validation
START_TIME=$(date +%s.%N)

# Quick timeout check function
check_timeout() {
    CURRENT_TIME=$(date +%s.%N)
    ELAPSED=$(echo "$CURRENT_TIME - $START_TIME" | bc -l 2>/dev/null || echo "0.5")
    if (( $(echo "$ELAPSED > 0.9" | bc -l 2>/dev/null || echo "0") )); then
        echo "⚠️ Hook timeout approaching - proceeding with basic validation only"
        TIMEOUT_MODE=true
    fi
}

# Initialize timeout mode
TIMEOUT_MODE=false

# Extract file path from arguments or environment
FILE_PATH="${1:-${FILE_PATH:-}}"

# Only validate if writing to output-styles directory
if [[ "$FILE_PATH" != *".claude/output-styles/"*.md ]]; then
    exit 0
fi

echo "🔍 Validating output-style: $(basename "$FILE_PATH")"

# Check if file exists (for validation during write)
if [[ ! -f "$FILE_PATH" ]]; then
    # For new files, we can only do basic validation
    # Create temporary file for validation if content is passed via stdin
    if [[ -t 0 ]]; then
        echo "⚠️ Cannot validate new file without content - allowing creation"
        exit 0
    fi
    
    # Read content from stdin for validation
    TEMP_FILE="/tmp/output-style-validation-$$"
    cat > "$TEMP_FILE"
    FILE_PATH="$TEMP_FILE"
    CLEANUP_TEMP=true
else
    CLEANUP_TEMP=false
fi

# Performance check
check_timeout

# CRITICAL VALIDATION 1: YAML frontmatter structure
echo "1️⃣ Checking YAML frontmatter..."
YAML_LINES=$(sed -n '1,20p' "$FILE_PATH" | grep -n "^---$" | wc -l)
if [[ "$YAML_LINES" -lt 2 ]]; then
    echo "❌ BLOCKED: Missing or malformed YAML frontmatter"
    echo "💡 Output-styles must start with YAML frontmatter between --- markers"
    echo "📖 Required format:"
    echo "---"
    echo "name: domain-methodology"
    echo "description: Action-oriented description under 150 chars"
    echo "version: 1.0.0"
    echo "dependencies: [\"subagent1\", \"subagent2\"]"
    echo "complexity: light|medium|heavy"
    echo "---"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 2
fi

# CRITICAL VALIDATION 2: Required YAML fields
echo "2️⃣ Validating required YAML fields..."
REQUIRED_FIELDS=("name:" "description:" "version:" "dependencies:" "complexity:")
MISSING_FIELDS=()

for field in "${REQUIRED_FIELDS[@]}"; do
    if ! head -20 "$FILE_PATH" | grep -q "^$field"; then
        MISSING_FIELDS+=("$field")
    fi
done

if [[ ${#MISSING_FIELDS[@]} -gt 0 ]]; then
    echo "❌ BLOCKED: Missing required YAML fields: ${MISSING_FIELDS[*]}"
    echo "💡 All output-styles must include: name, description, version, dependencies, complexity"
    echo "📖 See .claude/output-styles/claude-projects-developer.md for examples"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 2
fi

# Performance check
check_timeout
if [[ "$TIMEOUT_MODE" == true ]]; then
    echo "✅ Basic validation passed - allowing operation (timeout mode)"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 0
fi

# CRITICAL VALIDATION 3: Essential sections based on actual framework patterns
echo "3️⃣ Checking required sections..."
REQUIRED_SECTIONS=(
    "## Core Identity"
    "## Fundamental Principles"
    "## Domain Knowledge"
    "## Tool Usage Patterns"
    "## Specific Behaviors"
)

MISSING_SECTIONS=()
for section in "${REQUIRED_SECTIONS[@]}"; do
    if ! grep -q "^$section" "$FILE_PATH"; then
        MISSING_SECTIONS+=("$section")
    fi
done

if [[ ${#MISSING_SECTIONS[@]} -gt 0 ]]; then
    echo "❌ BLOCKED: Missing essential sections: ${MISSING_SECTIONS[*]}"
    echo "💡 Output-styles must include all framework-required sections"
    echo "📖 See CLAUDE.md for complete section requirements"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 2
fi

# VALIDATION 4: Content quality checks (quick)
echo "4️⃣ Performing content quality checks..."
WARNINGS=()

# Check file size - should be substantial
FILE_SIZE=$(wc -l < "$FILE_PATH")
if [[ "$FILE_SIZE" -lt 50 ]]; then
    echo "❌ BLOCKED: Output-style too small ($FILE_SIZE lines) - likely incomplete"
    echo "💡 Production output-styles should be 200+ lines with comprehensive sections"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 2
elif [[ "$FILE_SIZE" -lt 100 ]]; then
    WARNINGS+=("File seems small ($FILE_SIZE lines) - may need more detail")
fi

# Check for vague role definitions in actual role sections (more specific pattern)
if grep -A5 -B5 "^You are " "$FILE_PATH" | grep -qi "You are a helpful assistant\|You are a general assistant\|You are an AI assistant"; then
    echo "❌ BLOCKED: Vague role definition detected in style identity"
    echo "💡 Output-styles must have specific, actionable role definitions"
    echo "📖 Example: 'You are a senior security engineer specializing in OWASP compliance'"
    [[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"
    exit 2
fi

# Check for context assembly pattern
if ! grep -qi "context assembly\|deliverable.location\|subagent.*context\|Task:.*Instructions:" "$FILE_PATH"; then
    WARNINGS+=("Missing context assembly pattern - critical for subagent coordination")
fi

# Performance check before deeper validation
check_timeout

# OPTIONAL VALIDATION 5: Deeper validation with validation-specialist
if [[ "$TIMEOUT_MODE" == false ]] && command -v claude >/dev/null 2>&1; then
    echo "5️⃣ Initiating deeper validation (optional)..."
    
    # Create context for validation-specialist
    VALIDATION_CONTEXT="/tmp/validation-context-$$"
    {
        echo "=== OUTPUT-STYLE VALIDATION REQUEST ==="
        echo "File: $FILE_PATH"
        echo "Size: $FILE_SIZE lines"
        echo "=== CONTENT TO VALIDATE ==="
        head -100 "$FILE_PATH"
        echo "=== VALIDATION REQUIREMENTS ==="
        echo "- Must follow claude-projects framework standards"
        echo "- Must include all required sections from CLAUDE.md"
        echo "- Must have specific, actionable behaviors"
        echo "- Must include context assembly patterns"
    } > "$VALIDATION_CONTEXT"
    
    # Run validation with timeout (non-blocking)
    timeout 5s claude Task validation-specialist \
        Deliverable-Location "/tmp/validation-result-$$.md" \
        Instructions "Quick validation of output-style quality against 10-point checklist. Focus on critical framework compliance issues only. Find context in validation file." \
        2>/dev/null && echo "✅ Deep validation completed" || echo "⚠️ Deep validation timed out - proceeding"
    
    rm -f "$VALIDATION_CONTEXT" "/tmp/validation-result-$$.md"
fi

# Report warnings if any
if [[ ${#WARNINGS[@]} -gt 0 ]]; then
    echo "⚠️ WARNINGS found:"
    for warning in "${WARNINGS[@]}"; do
        echo "  - $warning"
    done
    echo "💡 Consider addressing these before deployment"
fi

# Calculate total execution time
CURRENT_TIME=$(date +%s.%N)
TOTAL_TIME=$(echo "$CURRENT_TIME - $START_TIME" | bc -l 2>/dev/null || echo "unknown")

echo "✅ Output-style validation completed in ${TOTAL_TIME}s"
echo "📊 Validation summary:"
echo "  - YAML frontmatter: ✅ Valid"
echo "  - Required fields: ✅ Present"
echo "  - Essential sections: ✅ Present"
echo "  - File size: ✅ Adequate ($FILE_SIZE lines)"
echo "  - Content quality: ✅ Acceptable"
[[ ${#WARNINGS[@]} -gt 0 ]] && echo "  - Warnings: ${#WARNINGS[@]} found" || echo "  - Warnings: None"

# Cleanup
[[ "$CLEANUP_TEMP" == true ]] && rm -f "$TEMP_FILE"

# Success - allow the write operation
exit 0