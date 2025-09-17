#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Manages transition from planning to search execution
# Note: All users need proper phase transitions for deep research methodology

set -euo pipefail


# Set defaults for variables that might not be set
TOOL_NAME="${TOOL_NAME:-Write}"
FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Only trigger for deep-research domain plan-to-search transition
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/deep-research/.*/02-search/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/02-search/.*||')
        
        # Validate research plan completeness
        required_files=(
            "01-plan/research-scope.md"
            "01-plan/question-decomposition.md" 
            "01-plan/search-strategy.md"
            "01-plan/success-criteria.md"
        )
        
        missing_files=()
        for file in "${required_files[@]}"; do
            if [[ ! -f "$project_path/$file" ]]; then
                missing_files+=("$file")
            fi
        done
        
        if [[ ${#missing_files[@]} -gt 0 ]]; then
            echo "❌ Missing required planning files for search phase:"
            for file in "${missing_files[@]}"; do
                echo "   📄 $file"
            done
            echo "💡 Complete planning phase before starting search execution"
            echo "📖 PSVI methodology requires thorough planning before search"
            exit 2
        fi
        
        # Initialize search execution tracking if first search file
        search_count=$(find "$project_path/02-search" -name "*.md" 2>/dev/null | wc -l)
        if [[ $search_count -eq 0 ]]; then
            # Create required search directories
            mkdir -p "$project_path/02-search/search-results"
            mkdir -p "$project_path/02-search/specialized-queries"
            mkdir -p "$project_path/02-search/source-evaluation"
            
            # Create search execution log
            cat > "$project_path/02-search/search-logs.md" << EOF
# Search Execution Log

## Search Started
Date: $(date)
Status: Research plan validated and approved for search execution

## Planning Validation
- ✓ Research scope defined
- ✓ Questions decomposed
- ✓ Search strategy documented
- ✓ Success criteria established

## Search Progress
[Track search activities here]

EOF
            echo "✓ Search phase initialized with complete directory structure"
        fi
        
        echo "✓ Plan-to-search transition validated"
        echo "🔍 Ready for systematic search execution"
        exit 0
    fi
fi

exit 0