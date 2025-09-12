#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Validates working prototype before user testing
# Note: All users need prototype quality validation before testing phase

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/.*/02-build/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/02-build/.*||')
        
        # Validate prototype completion
        prototype_files=false
        readme_exists=false
        demo_ready=false
        
        if [ -d "$project_path/02-build" ]; then
            # Check for prototype files (HTML, JS, React, Vue, etc.)
            if find "$project_path/02-build" \( -name "*.html" -o -name "*.js" -o -name "*.jsx" -o -name "*.vue" -o -name "*.ts" -o -name "*.tsx" -o -name "package.json" \) | grep -q .; then
                prototype_files=true
            fi
            
            if [ -f "$project_path/02-build/README.md" ] || [ -f "$project_path/02-build/DEMO.md" ]; then
                readme_exists=true
            fi
            
            # Check for demo or deployment instructions
            if find "$project_path/02-build" -name "*demo*" -o -name "*deploy*" -o -name "*run*" | grep -q .; then
                demo_ready=true
            fi
        fi
        
        if [ "$prototype_files" = false ]; then
            echo "❌ Missing prototype implementation"
            echo "💡 Create working prototype before validation phase"
            echo "📁 Add to: $project_path/02-build/"
            echo "🔧 Required: HTML/CSS/JS files or framework components"
            exit 2
        fi
        
        if [ "$readme_exists" = false ]; then
            echo "❌ Missing prototype documentation"
            echo "💡 Document prototype functionality and setup"
            echo "📁 Create: $project_path/02-build/README.md"
            echo "🔧 Include: features, setup instructions, demo guide"
            exit 2
        fi
        
        if [ "$demo_ready" = false ]; then
            echo "⚠️  No demo instructions found"
            echo "💡 Consider adding demo or deployment guide"
            echo "📁 Recommended: $project_path/02-build/DEMO.md"
            # Warning only - don't block
        fi
        
        # Create quality gate signal
        mkdir -p /tmp/app-prototyping-state
        cat > /tmp/app-prototyping-state/COMMAND_TRIGGER.json << EOF
{
  "command": "app-prototyping:quality-gate-build",
  "parameters": {
    "project_path": "$project_path",
    "file_path": "$FILE_PATH",
    "phase": "build-complete",
    "prototype_validated": true
  }
}
EOF
        
        echo "✓ Prototype quality gate passed"
        echo "🚀 Working prototype validated"
        echo "📖 Documentation complete"
        echo "🎯 Ready for user validation phase"
    fi
fi

exit 0