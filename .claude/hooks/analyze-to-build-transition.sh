#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Ensures technical requirements are complete before prototype building
# Note: All users need complete analysis validation for successful prototype building

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/.*/02-build/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/02-build/.*||')
        
        # Validate analysis phase completion
        requirements_found=false
        tech_stack_defined=false
        wireframes_exist=false
        
        if [ -d "$project_path/01-analyze" ]; then
            if find "$project_path/01-analyze" -name "*requirements*" -o -name "*specs*" | grep -q .; then
                requirements_found=true
            fi
            
            if find "$project_path/01-analyze" -name "*tech*" -o -name "*stack*" -o -name "*architecture*" | grep -q .; then
                tech_stack_defined=true
            fi
            
            if find "$project_path" -name "*wireframe*" -o -name "*mockup*" -o -name "*prototype*" | grep -q .; then
                wireframes_exist=true
            fi
        fi
        
        if [ "$requirements_found" = false ]; then
            echo "❌ Missing technical requirements"
            echo "💡 Complete requirements analysis before building prototype"
            echo "📁 Create: $project_path/01-analyze/requirements.md"
            echo "🔧 Include: functional specs, user stories, acceptance criteria"
            exit 2
        fi
        
        if [ "$tech_stack_defined" = false ]; then
            echo "❌ Missing technology stack decision"
            echo "💡 Define technical architecture before building"
            echo "📁 Create: $project_path/01-analyze/tech-stack.md"
            echo "🔧 Include: framework choice, deployment plan, dependencies"
            exit 2
        fi
        
        if [ "$wireframes_exist" = false ]; then
            echo "❌ Missing visual specifications"
            echo "💡 Create wireframes or mockups before technical building"
            echo "📁 Add to: $project_path/01-analyze/ or 99-research/"
            echo "🔧 Required: UI wireframes, user flow diagrams, or mockups"
            exit 2
        fi
        
        # Create transition signal
        mkdir -p /tmp/app-prototyping-state
        cat > /tmp/app-prototyping-state/COMMAND_TRIGGER.json << EOF
{
  "command": "app-prototyping:transition-to-build",
  "parameters": {
    "project_path": "$project_path",
    "file_path": "$FILE_PATH",
    "phase": "build",
    "previous_phase": "analyze"
  }
}
EOF
        
        echo "✓ Analysis phase complete - build phase ready"
        echo "📦 Technical requirements validated"
        echo "🏗️  Architecture decisions confirmed"
        echo "🎨 Visual specifications available"
    fi
fi

exit 0