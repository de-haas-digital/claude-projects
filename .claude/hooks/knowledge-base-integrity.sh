#!/bin/bash
# Repository: claude-projects  
# Category: Framework Quality
# Purpose: Maintains hierarchical knowledge structure integrity in deep research
# Note: All users need knowledge base consistency for effective research synthesis

set -euo pipefail

FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Guard against missing FILE_PATH
if [[ -z "$FILE_PATH" ]]; then 
    exit 0
fi

# Only monitor deep-research knowledge base files
if [[ ! "$FILE_PATH" =~ projects/deep-research/.*/04-iterate/knowledge-maps/.* ]]; then 
    exit 0
fi

# Skip if file doesn't exist or isn't readable
if [[ ! -f "$FILE_PATH" || ! -r "$FILE_PATH" ]]; then
    exit 0
fi

project_path=$(echo "$FILE_PATH" | sed -E 's|/04-iterate/.*||')
knowledge_maps_dir="$project_path/04-iterate/knowledge-maps"

# Check for bidirectional links
outbound_links=0
inbound_references=0
filename=$(basename "$FILE_PATH" .md)

# Count outbound links in current file
if [[ -r "$FILE_PATH" ]]; then
    outbound_links=$(grep -o "\[\[.*\]\]" "$FILE_PATH" 2>/dev/null | wc -l)
fi

# Count inbound references from other files
if [[ -d "$knowledge_maps_dir" ]]; then
    inbound_references=$(grep -r "\[\[$filename\]\]" "$knowledge_maps_dir/" 2>/dev/null | wc -l)
fi

# Check for orphaned knowledge nodes
if [[ $outbound_links -gt 0 && $inbound_references -eq 0 ]]; then
    echo "ℹ️  New knowledge node created: $(basename "$FILE_PATH")"
    echo "🔗 Consider linking from related concepts"
    echo "🧠 Outbound links: $outbound_links | Inbound references: $inbound_references"
    
    # Add link suggestion without modifying content
    cat >> "$FILE_PATH" << EOF

<!-- KNOWLEDGE BASE INTEGRATION -->
<!-- Consider creating bidirectional links with related concepts -->
<!-- This node has $outbound_links outbound links and $inbound_references inbound references -->
<!-- Suggested: Review related knowledge nodes for potential connections -->
EOF
fi

# Validate knowledge map structure
if [[ -f "$FILE_PATH" ]]; then
    # Check for essential knowledge structure elements
    has_summary=false
    has_connections=false
    has_sources=false
    
    if grep -qi "^#.*summary\|^##.*summary\|^###.*summary" "$FILE_PATH" 2>/dev/null; then
        has_summary=true
    fi
    
    if grep -qi "connect\|link\|relate\|\[\[.*\]\]" "$FILE_PATH" 2>/dev/null; then
        has_connections=true
    fi
    
    if grep -qi "source\|reference\|citation\|\[.*\](" "$FILE_PATH" 2>/dev/null; then
        has_sources=true
    fi
    
    # Provide guidance for knowledge structure
    if [[ $has_summary == false || $has_connections == false || $has_sources == false ]]; then
        echo "💡 Knowledge structure suggestions for $(basename "$FILE_PATH"):"
        [[ $has_summary == false ]] && echo "   📝 Add summary section for key insights"
        [[ $has_connections == false ]] && echo "   🔗 Link to related knowledge nodes"
        [[ $has_sources == false ]] && echo "   📚 Include source references"
        
        exit 1
    fi
fi

# Count total knowledge nodes for context
if [[ -d "$knowledge_maps_dir" ]]; then
    total_nodes=$(find "$knowledge_maps_dir" -name "*.md" 2>/dev/null | wc -l)
    if [[ $total_nodes -gt 10 ]]; then
        echo "✓ Rich knowledge base: $total_nodes nodes"
        echo "🗺️  Consider creating index or map of knowledge domains"
    fi
fi

exit 0