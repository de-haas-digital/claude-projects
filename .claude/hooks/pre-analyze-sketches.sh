#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Validates solution sketches and prerequisites before technical analysis
# Note: All users need sketch validation for app prototyping workflow to work correctly

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/.*/01-analyze/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/01-analyze/.*||')
        
        # Check for required sketches and prerequisites
        sketch_found=false
        stakeholders_defined=false
        
        if [ -d "$project_path/00-pm" ]; then
            if find "$project_path" -name "*sketch*" -o -name "*ideation*" -o -name "*concept*" | grep -q .; then
                sketch_found=true
            fi
            
            if [ -f "$project_path/00-pm/03-stakeholders.md" ] || [ -f "$project_path/00-pm/stakeholders.md" ]; then
                stakeholders_defined=true
            fi
        fi
        
        if [ "$sketch_found" = false ]; then
            echo "❌ Missing solution sketches"
            echo "💡 Upload or create initial concept sketches before technical analysis"
            echo "📁 Place sketches in: $project_path/99-research/ or 00-pm/"
            echo "🔧 Required: wireframes, user flows, or ideation sketches"
            exit 2
        fi
        
        if [ "$stakeholders_defined" = false ]; then
            echo "❌ Missing stakeholder information"
            echo "💡 Define project stakeholders before analysis phase"
            echo "📁 Create: $project_path/00-pm/03-stakeholders.md"
            echo "🔧 Include: target users, decision makers, technical contacts"
            exit 2
        fi
        
        # Create command trigger for validation if needed
        if [[ "$FILE_PATH" =~ requirements|analysis|technical ]]; then
            mkdir -p /tmp/app-prototyping-state
            cat > /tmp/app-prototyping-state/COMMAND_TRIGGER.json << EOF
{
  "command": "app-prototyping:validate-analysis",
  "parameters": {
    "project_path": "$project_path",
    "file_path": "$FILE_PATH",
    "phase": "analyze"
  }
}
EOF
        fi
        
        echo "✓ Sketch validation passed - analysis phase ready"
    fi
fi

exit 0