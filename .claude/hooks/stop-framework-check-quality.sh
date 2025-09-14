#!/bin/bash
# stop-quality-gate-enhanced.sh
# Enhanced quality gate that TRIGGERS validation-specialist automatically
# Returns JSON to request subagent invocation when artifacts are created

set -euo pipefail

# Performance: Start time for <5 second requirement
START_TIME=$(date +%s.%N)

# Track what we found
FOUND_CHANGES=false
NEW_OUTPUT_STYLES=()
NEW_SUBAGENTS=()
NEW_COMMANDS=()
NEW_HOOKS=()

echo "🔍 Quality Gate: Checking for new framework artifacts..."

# Check for new or recently modified output-styles (last hour)
if [[ -d ".claude/output-styles" ]]; then
    while IFS= read -r -d '' file; do
        if [[ $(find "$file" -mmin -60 2>/dev/null | wc -l) -gt 0 ]]; then
            FOUND_CHANGES=true
            NEW_OUTPUT_STYLES+=("$file")
        fi
    done < <(find .claude/output-styles -name "*.md" -print0 2>/dev/null || true)
fi

# Check for new subagents
if [[ -d ".claude/agents" ]]; then
    while IFS= read -r -d '' file; do
        if [[ $(find "$file" -mmin -60 2>/dev/null | wc -l) -gt 0 ]]; then
            FOUND_CHANGES=true
            NEW_SUBAGENTS+=("$file")
        fi
    done < <(find .claude/agents -name "*.md" -print0 2>/dev/null || true)
fi

# Check for new commands
if [[ -d ".claude/commands" ]]; then
    while IFS= read -r -d '' file; do
        if [[ $(find "$file" -mmin -60 2>/dev/null | wc -l) -gt 0 ]]; then
            FOUND_CHANGES=true
            NEW_COMMANDS+=("$file")
        fi
    done < <(find .claude/commands -name "*.md" -print0 2>/dev/null || true)
fi

# If no changes, exit normally
if [[ "$FOUND_CHANGES" == false ]]; then
    echo "✅ No recent framework artifacts detected"
    exit 0
fi

# Build list of files to validate
FILES_TO_VALIDATE=""
VALIDATION_TARGETS=()

if [[ ${#NEW_OUTPUT_STYLES[@]} -gt 0 ]]; then
    echo "📋 Found ${#NEW_OUTPUT_STYLES[@]} new output styles"
    for file in "${NEW_OUTPUT_STYLES[@]}"; do
        VALIDATION_TARGETS+=("$file")
    done
fi

if [[ ${#NEW_SUBAGENTS[@]} -gt 0 ]]; then
    echo "🤖 Found ${#NEW_SUBAGENTS[@]} new subagents"
    for file in "${NEW_SUBAGENTS[@]}"; do
        VALIDATION_TARGETS+=("$file")
    done
fi

if [[ ${#NEW_COMMANDS[@]} -gt 0 ]]; then
    echo "⚡ Found ${#NEW_COMMANDS[@]} new commands"
    for file in "${NEW_COMMANDS[@]}"; do
        VALIDATION_TARGETS+=("$file")
    done
fi

# If we have targets, trigger validation
if [[ ${#VALIDATION_TARGETS[@]} -gt 0 ]]; then
    echo ""
    echo "🎯 Triggering automatic quality validation..."
    
    # Create file list for validation
    for target in "${VALIDATION_TARGETS[@]}"; do
        if [[ -n "$FILES_TO_VALIDATE" ]]; then
            FILES_TO_VALIDATE="$FILES_TO_VALIDATE, $target"
        else
            FILES_TO_VALIDATE="$target"
        fi
    done
    
    # Return JSON to trigger validation-specialist
    cat <<EOF
{
  "action": "invoke_subagent",
  "subagent": "validation-specialist",
  "task": "Task: validation-specialist",
  "deliverable_location": "ops/validation/history/$(date +%Y%m%d)/$(date +%H%M%S)-session-quality-gate.md",
  "instructions": "Perform comprehensive quality validation on these newly created framework artifacts: [$FILES_TO_VALIDATE]. Check for: 1) Completeness and all required sections, 2) Specific decisions vs generic placeholders, 3) Production readiness, 4) Integration between components, 5) Best practices compliance. Use Read to examine each file.",
  "validation_context": {
    "output_styles_count": ${#NEW_OUTPUT_STYLES[@]},
    "subagents_count": ${#NEW_SUBAGENTS[@]},
    "commands_count": ${#NEW_COMMANDS[@]},
    "total_artifacts": ${#VALIDATION_TARGETS[@]}
  },
  "priority": "high",
  "message": "🔍 Session-end quality validation triggered for ${#VALIDATION_TARGETS[@]} artifacts"
}
EOF
    exit 0
fi

# Performance tracking
FINAL_TIME=$(date +%s.%N)
TOTAL_ELAPSED=$(echo "$FINAL_TIME - $START_TIME" | bc -l 2>/dev/null || echo "0.1")
echo "⏱️  Quality gate completed in ${TOTAL_ELAPSED}s"

exit 0