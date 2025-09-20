#!/bin/bash
# .claude/scripts/preflight-check.sh
# Usage: ./preflight-check.sh [style-name]

echo "🚀 Pre-Flight Check for Output Style: $1"
echo "========================================"
STYLE_NAME=$1
ERRORS=0
WARNINGS=0

# Check 1: File exists
if [ -f ".claude/output-styles/${STYLE_NAME}.md" ]; then
    echo "✅ Style file exists"
else
    echo "❌ CRITICAL: Style file not found at .claude/output-styles/${STYLE_NAME}.md"
    ((ERRORS++))
    exit 1
fi

# Check 2: YAML frontmatter
if head -15 ".claude/output-styles/${STYLE_NAME}.md" | grep -q "name:" && \
   head -15 ".claude/output-styles/${STYLE_NAME}.md" | grep -q "dependencies:" && \
   head -15 ".claude/output-styles/${STYLE_NAME}.md" | grep -q "complexity:"; then
    echo "✅ YAML frontmatter valid"
else
    echo "❌ CRITICAL: Invalid or missing YAML frontmatter"
    ((ERRORS++))
fi

# Check 3: Required sections (minimum 12)
REQUIRED_SECTIONS=12
FOUND_SECTIONS=$(grep -c "^##" ".claude/output-styles/${STYLE_NAME}.md")
if [ $FOUND_SECTIONS -ge $REQUIRED_SECTIONS ]; then
    echo "✅ Has $FOUND_SECTIONS sections (minimum: $REQUIRED_SECTIONS)"
else
    echo "❌ CRITICAL: Only $FOUND_SECTIONS sections found (need $REQUIRED_SECTIONS)"
    ((ERRORS++))
fi

# Check 4: Context Assembly Pattern
if grep -q "Context Assembly" ".claude/output-styles/${STYLE_NAME}.md"; then
    echo "✅ Context Assembly Pattern present"
else
    echo "❌ CRITICAL: Missing Context Assembly Pattern"
    ((ERRORS++))
fi

# Check 5: Subagent dependencies
DEPS=$(grep "dependencies:" ".claude/output-styles/${STYLE_NAME}.md" | sed 's/dependencies: //' | tr -d '[]"' | tr ',' ' ')
MISSING_DEPS=0
for dep in $DEPS; do
    if [ ! -f ".claude/agents/${dep}.md" ]; then
        echo "⚠️  WARNING: Dependency missing: ${dep}.md"
        ((WARNINGS++))
        ((MISSING_DEPS++))
    fi
done
if [ $MISSING_DEPS -eq 0 ]; then
    echo "✅ All subagent dependencies found"
fi

# Check 6: Test file
if [ -f ".claude/output-styles/${STYLE_NAME}.test.md" ]; then
    echo "✅ Test file exists"
else
    echo "⚠️  WARNING: No test file at ${STYLE_NAME}.test.md"
    ((WARNINGS++))
fi

# Check 7: File size (should be substantial)
FILE_SIZE=$(wc -l < ".claude/output-styles/${STYLE_NAME}.md")
if [ $FILE_SIZE -ge 200 ]; then
    echo "✅ File size adequate ($FILE_SIZE lines)"
elif [ $FILE_SIZE -ge 100 ]; then
    echo "⚠️  WARNING: File seems small ($FILE_SIZE lines) - may be incomplete"
    ((WARNINGS++))
else
    echo "❌ CRITICAL: File too small ($FILE_SIZE lines) - likely incomplete"
    ((ERRORS++))
fi

# Summary
echo ""
echo "========================================"
echo "Pre-Flight Check Complete"
echo "✅ Passed: $((7-ERRORS-WARNINGS))"
echo "⚠️  Warnings: $WARNINGS"
echo "❌ Errors: $ERRORS"
echo ""

if [ $ERRORS -eq 0 ]; then
    if [ $WARNINGS -eq 0 ]; then
        echo "🎉 READY FOR DEPLOYMENT - All checks passed!"
    else
        echo "✅ DEPLOYABLE - But review warnings first"
    fi
    exit 0
else
    echo "❌ NOT READY - Fix critical errors before deploying!"
    echo ""
    echo "Quick fixes:"
    echo "1. Verify file exists at correct path"
    echo "2. Check YAML frontmatter format"
    echo "3. Ensure all required sections are present"
    echo "4. Add Context Assembly Pattern if missing"
    echo "5. Create missing subagents with: Task: prompt-master-create-subagent"
    exit 1
fi