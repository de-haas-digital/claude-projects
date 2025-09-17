#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Enforces search quality standards before validation
# Note: All users need quality gates to ensure reliable research methodology

set -euo pipefail


# Set defaults for variables that might not be set
TOOL_NAME="${TOOL_NAME:-Write}"
FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Only trigger for deep-research domain search-to-validate transition
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/deep-research/.*/03-validate/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/03-validate/.*||')
        
        # Only run quality gate if this is the first validation file
        validation_count=$(find "$project_path/03-validate" -name "*.md" 2>/dev/null | wc -l)
        if [[ $validation_count -le 1 ]]; then
            
            # Check search results exist
            search_results_count=$(find "$project_path/02-search/search-results" -name "*.md" 2>/dev/null | wc -l)
            if [[ $search_results_count -eq 0 ]]; then
                echo "❌ No search results found - search phase incomplete"
                echo "💡 Complete search activities before validation"
                echo "📁 Required: Search results in 02-search/search-results/"
                echo "🔍 Document findings, sources, and evidence"
                exit 2
            fi
            
            # Validate citation capture across all search results
            citation_count=0
            if [[ -d "$project_path/02-search/search-results" ]]; then
                citation_count=$(grep -r "\[.*\](" "$project_path/02-search/search-results/" 2>/dev/null | wc -l)
            fi
            
            if [[ $citation_count -lt 5 ]]; then
                echo "⚠️  Insufficient citations captured ($citation_count found)"
                echo "💡 Professional research requires proper source attribution"
                echo "🎯 Recommendation: Add more citations before validation"
                echo "📖 Format: [Source Title](URL) for all claims"
                exit 1
            fi
            
            # Check source evaluation completion
            if [[ ! -f "$project_path/02-search/source-evaluation/credibility-assessment.md" ]]; then
                echo "⚠️  Source credibility assessment missing"
                echo "💡 Evaluate source reliability before validation phase"
                echo "📁 Create: 02-search/source-evaluation/credibility-assessment.md"
                echo "🔍 Include: source authority, bias assessment, reliability metrics"
                exit 1
            fi
            
            # Initialize validation phase directories
            mkdir -p "$project_path/03-validate/fact-checks"
            mkdir -p "$project_path/03-validate/citation-audit"
            mkdir -p "$project_path/03-validate/source-verification"
            
            # Update search logs with quality gate results
            if [[ -f "$project_path/02-search/search-logs.md" ]]; then
                cat >> "$project_path/02-search/search-logs.md" << EOF

## Quality Gate Passed
Date: $(date)
- ✓ Search results documented ($search_results_count files)
- ✓ Citations captured ($citation_count citations)
- ✓ Source evaluation completed
- ✓ Ready for validation phase

EOF
            fi
            
            echo "✓ Search quality gate passed"
            echo "📊 Results: $search_results_count files, $citation_count citations"
            echo "🎯 Ready for systematic validation"
            exit 0
        fi
    fi
fi

exit 0