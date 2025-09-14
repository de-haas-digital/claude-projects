#!/bin/bash
# pre-builder-self-modification.sh
# Purpose: Validate that claude-projects-builder follows 5-phase workflow when modifying itself
# Exit codes: 0=success, 2=block, other=warning

set -e

echo "=== Builder Self-Modification Check ==="
echo "⚠️  CRITICAL: The builder is modifying itself!"
echo ""

# Check if we're in a sprint
CURRENT_SPRINT=$(ls -d projects/claude-projects-development/mvp/00-pm/05-sprints/sprint-* 2>/dev/null | tail -1 | xargs basename || echo "none")

if [ "$CURRENT_SPRINT" = "none" ]; then
    echo "WARNING: No active sprint found for builder modifications"
    echo "The builder should create a sprint before self-modification"
    exit 1
fi

echo "✓ Active sprint: $CURRENT_SPRINT"

# Check for design documents
DESIGN_DIR="projects/claude-projects-development/mvp/00-pm/05-sprints/$CURRENT_SPRINT/01-architecture"
if [ -d "$DESIGN_DIR" ]; then
    echo "✓ Architecture design directory exists"
    
    # Check for specific design docs
    if ls "$DESIGN_DIR"/*.md 2>/dev/null | grep -q .; then
        echo "✓ Design documents found:"
        ls "$DESIGN_DIR"/*.md | xargs basename -a | sed 's/^/    - /'
    else
        echo "⚠️  No design documents in architecture directory"
    fi
else
    echo "⚠️  No architecture design directory for this sprint"
    echo "    Expected: $DESIGN_DIR"
fi

echo ""
echo "=== 5-Phase Workflow Reminder ==="
echo "The builder MUST follow its own workflow:"
echo "  0. RESEARCH - WebSearch for best practices"
echo "  1. THINK - Internal architecture planning"
echo "  2. DESIGN - Create specifications (get approval)"
echo "  3. PLAN - TodoWrite tasks"
echo "  4. BUILD - Execute 4 parallel QA chains"
echo "  5. VALIDATE - Quality gates"
echo ""

# Check if this is a critical section
if grep -q "CRITICAL ANTI-PATTERNS\|WORKFLOW ENFORCEMENT\|MANDATORY" <<< "$TOOL_PARAMETERS" 2>/dev/null; then
    echo "🚨 CRITICAL SECTION MODIFICATION DETECTED"
    echo "Extra caution required when modifying critical sections"
fi

echo "=== Self-Modification Guidelines ==="
echo "Remember:"
echo "  • The builder modifying itself is the HIGHEST-PRIORITY anti-pattern to avoid"
echo "  • Always use the 5-phase workflow, no exceptions"
echo "  • Create design documents before implementation"
echo "  • Test modifications thoroughly"
echo ""

# Log the modification attempt
LOG_FILE="/tmp/builder-self-modifications.log"
echo "[$(date)] Builder self-modification in $CURRENT_SPRINT" >> "$LOG_FILE"

echo "Proceeding with caution..."
echo "Hook validation complete - allowing modification with warnings"

exit 0  # Allow but with warnings