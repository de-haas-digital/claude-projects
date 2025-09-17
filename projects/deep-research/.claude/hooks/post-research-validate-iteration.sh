#!/bin/bash
# Repository: claude-projects
# Category: Framework Quality  
# Purpose: Triggers knowledge base expansion after deep research validation
# Note: All users need iteration logic for knowledge synthesis in deep research methodology

set -euo pipefail


# Set defaults for variables that might not be set
TOOL_NAME="${TOOL_NAME:-Write}"
FILE_PATH="${TOOL_PARAMETERS:-${FILE_PATH:-}}"

# Only trigger for deep-research domain validate-to-iterate transition
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" || "$TOOL_NAME" == "MultiEdit" ]]; then
    if [[ "$FILE_PATH" =~ projects/deep-research/.*/04-iterate/ ]]; then
        project_path=$(echo "$FILE_PATH" | sed -E 's|/04-iterate/.*||')
        
        # Only run on first iteration file to avoid multiple triggers
        iteration_count=$(find "$project_path/04-iterate" -name "*.md" 2>/dev/null | wc -l)
        if [[ $iteration_count -le 1 ]]; then
            
            # Validate fact-checking completion
            fact_checks_count=$(find "$project_path/03-validate/fact-checks" -name "*.md" 2>/dev/null | wc -l)
            if [[ $fact_checks_count -lt 1 ]]; then
                echo "❌ No fact-checks completed - validation phase incomplete"
                echo "💡 Complete fact verification before iteration"
                echo "📁 Required: Fact-check reports in 03-validate/fact-checks/"
                echo "🔍 Verify key claims and findings"
                exit 2
            fi
            
            # Check validation report exists
            if [[ ! -f "$project_path/03-validate/validation-report.md" ]]; then
                echo "❌ Validation report required before iteration"
                echo "💡 Summarize validation findings before knowledge synthesis"
                echo "📁 Create: 03-validate/validation-report.md"
                echo "📋 Include: validated facts, reliable sources, confidence levels"
                exit 2
            fi
            
            # Initialize iteration phase directories
            mkdir -p "$project_path/04-iterate/knowledge-maps"
            mkdir -p "$project_path/04-iterate/synthesis-drafts"
            mkdir -p "$project_path/04-iterate/gap-analysis"
            
            # Create knowledge base expansion trigger
            mkdir -p /tmp/deep-research-state
            cat > /tmp/deep-research-state/KNOWLEDGE_EXPANSION_TRIGGER.json << EOF
{
  "trigger": "post-validate-iteration",
  "timestamp": "$(date -Iseconds)",
  "project_path": "$project_path",
  "validation_results": "$project_path/03-validate/validation-report.md",
  "expansion_target": "$project_path/04-iterate/knowledge-maps",
  "fact_checks_completed": $fact_checks_count
}
EOF
            
            # Update validation report with iteration trigger
            if [[ -f "$project_path/03-validate/validation-report.md" ]]; then
                cat >> "$project_path/03-validate/validation-report.md" << EOF

## Iteration Triggered
Date: $(date)
Status: Validation complete - knowledge expansion initiated
Fact checks completed: $fact_checks_count
Knowledge synthesis ready: Yes

EOF
            fi
            
            # Create initial knowledge synthesis template if needed
            if [[ ! -f "$project_path/04-iterate/synthesis-drafts/initial-synthesis.md" ]]; then
                cat > "$project_path/04-iterate/synthesis-drafts/initial-synthesis.md" << EOF
# Initial Knowledge Synthesis

## Validated Findings
[Summarize key validated facts and findings]

## Knowledge Connections
[Map relationships between findings]

## Synthesis Framework
[Organize knowledge into coherent structure]

## Knowledge Gaps
[Identify areas needing additional research]

## Next Research Cycle
[Plan subsequent investigations if needed]

Generated: $(date)
Fact checks completed: $fact_checks_count
EOF
            fi
            
            echo "✓ Validation complete - knowledge expansion triggered"
            echo "📚 Fact checks completed: $fact_checks_count"
            echo "🧠 Ready for knowledge synthesis and iteration"
            echo "🗺️  Knowledge mapping directories initialized"
            exit 0
        fi
    fi
fi

exit 0