#!/bin/bash
# post-write-trigger-validation.sh
# Triggers validation-specialist subagent after creating framework artifacts
# Returns JSON to request subagent invocation

set -euo pipefail

# Get the file that was just written
FILE_PATH="${FILE_PATH:-}"
TOOL_NAME="${TOOL_NAME:-}"

# Only trigger for Write operations on framework files
if [[ "$TOOL_NAME" != "Write" ]]; then
    exit 0
fi

# Function to request validation
request_validation() {
    local target="$1"
    local validation_type="$2"
    local subagent="${3:-validation-specialist}"
    
    # Determine domain from target for report naming
    local domain
    if [[ "$target" == *"projects/"* ]]; then
        # Extract domain from path: projects/{domain}/...
        domain=$(echo "$target" | sed -n 's|.*projects/\([^/]*\)/.*|\1|p')
    else
        # Framework files (.claude/...) 
        domain="framework"
    fi
    
    # All validation reports go to ops/validation
    local date_dir="ops/validation/history/$(date +%Y%m%d)"
    local timestamp=$(date +%H%M%S)
    local artifact_name=$(basename "$target" .md)
    local report_location="$date_dir/${timestamp}-${domain}-${artifact_name}.md"
    
    cat <<EOF
{
  "action": "invoke_subagent",
  "subagent": "$subagent",
  "task": "Task: $subagent",
  "deliverable_location": "$report_location",
  "instructions": "Validate $validation_type for $target. Check quality, completeness, and best practices. Find the file at $target using Read.",
  "priority": "high",
  "message": "🔍 Triggering automatic $validation_type validation for $(basename $target)"
}
EOF
    exit 0
}

# Check what type of file was created and trigger appropriate validation
case "$FILE_PATH" in
    *".claude/output-styles/"*.md)
        echo "🎯 Output style created - triggering quality validation"
        request_validation "$FILE_PATH" "output-style quality" "validation-specialist"
        ;;
        
    *".claude/agents/"*.md)
        echo "🤖 Subagent created - triggering specification validation"
        request_validation "$FILE_PATH" "subagent specification" "validation-specialist"
        ;;
        
    *".claude/commands/"*.md)
        echo "⚡ Command created - triggering orchestration validation"
        request_validation "$FILE_PATH" "command orchestration" "validation-specialist"
        ;;
        
    *"/projects/fintech/"*".md")
        echo "💰 Fintech file created - triggering compliance validation"
        request_validation "$FILE_PATH" "PCI DSS compliance" "compliance-validator"
        ;;
        
    *"/payment"*|*"/transaction"*|*"/card"*)
        echo "💳 Payment-related file - triggering security validation"
        request_validation "$FILE_PATH" "payment security" "compliance-validator"
        ;;
        
    *)
        # No validation needed for other files
        exit 0
        ;;
esac