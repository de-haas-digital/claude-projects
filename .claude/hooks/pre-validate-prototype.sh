#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Ensures prototype is ready for user validation
# Note: All users need prototype readiness check before testing with users

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/.*/03-validate/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/03-validate/.*||')
        
        # Validate prototype readiness for user testing
        working_prototype=false
        test_plan_exists=false
        users_identified=false
        success_metrics=false
        
        if [ -d "$project_path/02-build" ]; then
            # Check for completed prototype
            if find "$project_path/02-build" \( -name "*.html" -o -name "*.js" -o -name "package.json" -o -name "README.md" \) | grep -q .; then
                working_prototype=true
            fi
        fi
        
        if [ -d "$project_path/03-validate" ] || [ -d "$project_path/00-pm" ]; then
            # Check for test plan
            if find "$project_path" -name "*test-plan*" -o -name "*validation*" -o -name "*user-test*" | grep -q .; then
                test_plan_exists=true
            fi
            
            # Check for user identification
            if find "$project_path" -name "*users*" -o -name "*testers*" -o -name "*participants*" | grep -q .; then
                users_identified=true
            fi
            
            # Check for success metrics
            if find "$project_path" -name "*metrics*" -o -name "*success*" -o -name "*kpi*" | grep -q .; then
                success_metrics=true
            fi
        fi
        
        if [ "$working_prototype" = false ]; then
            echo "❌ No working prototype found"
            echo "💡 Complete prototype building before user validation"
            echo "📁 Build in: $project_path/02-build/"
            echo "🔧 Required: functional prototype ready for user testing"
            exit 2
        fi
        
        if [ "$test_plan_exists" = false ]; then
            echo "❌ Missing user test plan"
            echo "💡 Define testing approach before user validation"
            echo "📁 Create: $project_path/03-validate/test-plan.md"
            echo "🔧 Include: test scenarios, questions, observation methods"
            exit 2
        fi
        
        if [ "$users_identified" = false ]; then
            echo "❌ No test users identified"
            echo "💡 Identify target users for prototype validation"
            echo "📁 Document in: $project_path/00-pm/stakeholders.md"
            echo "🔧 Include: user profiles, contact info, testing schedule"
            exit 2
        fi
        
        if [ "$success_metrics" = false ]; then
            echo "⚠️  No success metrics defined"
            echo "💡 Define how to measure validation success"
            echo "📁 Consider: $project_path/03-validate/success-metrics.md"
            echo "🔧 Include: usability goals, completion rates, satisfaction scores"
            # Warning only - don't block
        fi
        
        # Create validation readiness signal
        mkdir -p /tmp/app-prototyping-state
        cat > /tmp/app-prototyping-state/COMMAND_TRIGGER.json << EOF
{
  "command": "app-prototyping:prepare-validation",
  "parameters": {
    "project_path": "$project_path",
    "file_path": "$FILE_PATH",
    "phase": "validate-ready",
    "prototype_ready": true,
    "test_plan_ready": $test_plan_exists
  }
}
EOF
        
        echo "✓ Prototype ready for user validation"
        echo "🧪 Test plan confirmed"
        echo "👥 Test users identified"
        echo "📊 Ready to collect user feedback"
    fi
fi

exit 0