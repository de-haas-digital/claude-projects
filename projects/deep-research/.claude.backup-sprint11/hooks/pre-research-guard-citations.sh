#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality
# Purpose: Monitors citation standards during deep research searches
# Note: All users need proper citations for reliable research methodology

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Guard against missing FILE_PATH
if [[ -z "$FILE_PATH" ]]; then 
    exit 0
fi

# Only monitor deep-research search results
if [[ ! "$FILE_PATH" =~ projects/deep-research/.*/02-search/search-results/.* ]]; then 
    exit 0
fi

# Skip if file doesn't exist or isn't readable
if [[ ! -f "$FILE_PATH" || ! -r "$FILE_PATH" ]]; then
    exit 0
fi

# Initialize citation tracking variables  
uncited_claims=0
total_claims=0
citation_count=0

# Look for claim indicators without citations
while IFS= read -r line; do
    if [[ "$line" =~ (claims?|states?|reports?|according\ to|research\ shows|studies\ indicate|experts\ believe|data\ suggests) ]]; then
        ((total_claims++))
        if [[ ! "$line" =~ \[.*\]\( ]]; then
            ((uncited_claims++))
        fi
    fi
done < "$FILE_PATH"

# Check citation quality
citation_count=$(grep -c "\[.*\](" "$FILE_PATH" 2>/dev/null || echo "0")
citation_count=$(echo "$citation_count" | tr -d '\n\r ')

if [[ $uncited_claims -gt 2 ]]; then
    echo "⚠️  Citation standards violation in $(basename "$FILE_PATH")"
    echo "🔍 Uncited claims detected: $uncited_claims"
    echo "💡 Professional research requires source attribution"
    echo "📖 Format: [Source Title](URL) for all factual claims"
    
    # Add citation reminder to file
    cat >> "$FILE_PATH" << EOF

<!-- CITATION REMINDER -->
<!-- Professional citation standards require source attribution -->
<!-- Uncited claims detected: $uncited_claims -->
<!-- Total citations: $citation_count -->
<!-- Format: [Source Title](URL) -->
EOF
    
    exit 1
fi

# Positive feedback for good citation practices
if [[ $citation_count -ge 5 && $uncited_claims -eq 0 ]]; then
    echo "✓ Excellent citation practices in $(basename "$FILE_PATH")"
    echo "📚 Citations: $citation_count | Uncited claims: $uncited_claims"
fi

exit 0