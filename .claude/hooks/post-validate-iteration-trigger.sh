#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Triggers next iteration or completion based on validation results
# Note: All users need iteration logic to complete prototyping workflow successfully

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/.*/03-validate/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/03-validate/.*||')
        
        # Analyze validation results for iteration decision
        feedback_collected=false
        results_analyzed=false
        critical_issues=false
        success_achieved=false
        
        if [ -d "$project_path/03-validate" ]; then
            # Check for user feedback
            if find "$project_path/03-validate" -name "*feedback*" -o -name "*results*" -o -name "*findings*" | grep -q .; then
                feedback_collected=true
            fi
            
            # Check for analysis of results
            if find "$project_path/03-validate" -name "*analysis*" -o -name "*summary*" -o -name "*conclusion*" | grep -q .; then
                results_analyzed=true
            fi
            
            # Look for indicators of critical issues or success
            if [ -f "$FILE_PATH" ]; then
                if grep -qi "critical\|major\|blocker\|fail" "$FILE_PATH" 2>/dev/null; then
                    critical_issues=true
                fi
                
                if grep -qi "success\|complete\|goal.*met\|ready.*launch" "$FILE_PATH" 2>/dev/null; then
                    success_achieved=true
                fi
            fi
        fi
        
        if [ "$feedback_collected" = false ]; then
            echo "❌ No user feedback collected"
            echo "💡 Complete user testing before iteration decision"
            echo "📁 Document in: $project_path/03-validate/feedback/"
            echo "🔧 Required: user test results, observations, feedback"
            exit 2
        fi
        
        if [ "$results_analyzed" = false ]; then
            echo "❌ Validation results not analyzed"
            echo "💡 Analyze user feedback before iteration decision"
            echo "📁 Create: $project_path/03-validate/analysis.md"
            echo "🔧 Include: key findings, patterns, recommendations"
            exit 2
        fi
        
        # Determine next action based on results
        iteration_needed=true
        next_action="iterate"
        
        if [ "$success_achieved" = true ] && [ "$critical_issues" = false ]; then
            iteration_needed=false
            next_action="complete"
        elif [ "$critical_issues" = true ]; then
            next_action="major-iteration"
        fi
        
        # Create iteration signal
        mkdir -p /tmp/app-prototyping-state
        cat > /tmp/app-prototyping-state/COMMAND_TRIGGER.json << EOF
{
  "command": "app-prototyping:iteration-decision",
  "parameters": {
    "project_path": "$project_path",
    "file_path": "$FILE_PATH",
    "phase": "validation-complete",
    "next_action": "$next_action",
    "iteration_needed": $iteration_needed,
    "critical_issues": $critical_issues,
    "success_achieved": $success_achieved
  }
}
EOF
        
        # Create iteration plan if needed
        if [ "$iteration_needed" = true ]; then
            mkdir -p "$project_path/04-iterate"
            if [ ! -f "$project_path/04-iterate/iteration-plan.md" ]; then
                cat > "$project_path/04-iterate/iteration-plan.md" << EOF
# Iteration Plan

## Validation Results Summary
- Feedback collected: $feedback_collected
- Critical issues found: $critical_issues
- Success metrics achieved: $success_achieved

## Next Steps
- [ ] Address critical user feedback
- [ ] Update prototype based on findings
- [ ] Plan next validation cycle
- [ ] Document lessons learned

## Iteration Focus Areas
[To be filled based on validation analysis]

Generated: $(date)
EOF
            fi
        fi
        
        if [ "$next_action" = "complete" ]; then
            echo "🎉 Validation successful - prototype ready!"
            echo "✓ User feedback positive"
            echo "✓ Success metrics achieved" 
            echo "🚀 Ready for launch or next phase"
            exit 0
        elif [ "$next_action" = "major-iteration" ]; then
            echo "🔄 Major iteration required"
            echo "⚠️  Critical issues identified"
            echo "📋 Iteration plan created"
            echo "🎯 Focus on addressing key user concerns"
            exit 1
        else
            echo "🔄 Iteration recommended"
            echo "📈 Good progress with room for improvement"
            echo "📋 Iteration plan created"
            echo "🎯 Continue refining based on user feedback"
            exit 1
        fi
    fi
fi

exit 0