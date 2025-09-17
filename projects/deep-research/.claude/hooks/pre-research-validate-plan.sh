#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality  
# Purpose: Validates research prerequisites before planning phase
# Note: All users need proper research setup for deep research methodology to work

set -euo pipefail

# Set defaults for variables that might not be set
TOOL_NAME="${TOOL_NAME:-Write}"
FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Only trigger for deep-research domain planning phase
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/deep-research/.*/01-plan/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/01-plan/.*||')
        
        # Check project structure exists
        if [[ ! -d "$project_path" ]]; then
            echo "❌ Project structure required for research planning"
            echo "💡 Create deep-research project structure first"
            echo "📁 Required: $project_path with 01-plan/, 02-search/, 03-validate/, 04-iterate/"
            exit 2
        fi
        
        # Validate basic directories exist
        required_dirs=("01-plan" "02-search" "03-validate" "04-iterate" "99-research")
        for dir in "${required_dirs[@]}"; do
            if [[ ! -d "$project_path/$dir" ]]; then
                echo "❌ Missing required directory: $project_path/$dir"
                echo "💡 Create complete PSVI structure for deep research"
                exit 2
            fi
        done
        
        # Check if this is a research scope definition
        if [[ "$FILE_PATH" =~ research-scope\.md$ ]]; then
            echo "✓ Research scope definition detected"
            echo "🔍 Ensure scope includes: objectives, boundaries, success criteria"
            echo "📖 Follow PSVI methodology patterns"
        fi
        
        # Check for existing knowledge base
        if [[ -d "$project_path/04-iterate/knowledge-maps" ]] && [[ -n "$(ls -A "$project_path/04-iterate/knowledge-maps" 2>/dev/null)" ]]; then
            echo "ℹ️  Existing knowledge base detected - enabling expansion mode"
            echo "🔄 Consider how new research connects to existing knowledge"
        fi
        
        echo "✓ Research prerequisites validated"
        exit 0
    fi
fi

exit 0