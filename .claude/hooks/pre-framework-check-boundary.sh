#!/bin/bash
# Pre-Domain Boundary Check Hook
# Analyzes user requests for domain context to enable smart switching recommendations

set -e

# Create context directory if it doesn't exist
mkdir -p /tmp/claude-context

# Hook metadata
HOOK_NAME="pre-domain-boundary-check"
HOOK_EVENT="${HOOK_EVENT:-PreToolUse}"
TOOL_NAME="${TOOL_NAME:-unknown}"

# Get user's request context (from environment variables set by Claude Code)
USER_REQUEST="${USER_MESSAGE:-}"
if [[ -z "$USER_REQUEST" ]]; then
    # Try alternative sources
    USER_REQUEST="${1:-}"
fi

# Enhanced domain detection with context generation
analyze_domain_context() {
    local content="$1"
    local content_lower=$(echo "$content" | tr '[:upper:]' '[:lower:]')
    
    # Initialize context variables
    local detected_patterns=()
    local reasoning=()
    local suggested_domain=""
    local confidence="low"
    
    # App Prototyping Detection
    if [[ "$content_lower" =~ projects/app-prototyping/ ]] || \
       [[ "$content_lower" =~ task.*app ]] || \
       [[ "$content_lower" =~ prototype ]] || \
       [[ "$content_lower" =~ build.*app ]] || \
       [[ "$content_lower" =~ web.*app ]] || \
       [[ "$content_lower" =~ front.*end ]] || \
       [[ "$content_lower" =~ react|vue|angular|svelte ]] || \
       [[ "$content_lower" =~ html|css|javascript ]] || \
       [[ "$content_lower" =~ rapid.*develop ]]; then
        
        detected_patterns+=("app-prototyping")
        reasoning+=("Detected app development or prototyping patterns")
        suggested_domain="app-prototyping-rapid"
        confidence="high"
    fi
    
    # Deep Research Detection  
    if [[ "$content_lower" =~ projects/deep-research/ ]] || \
       [[ "$content_lower" =~ research ]] || \
       [[ "$content_lower" =~ study ]] || \
       [[ "$content_lower" =~ analyze.*comprehensive ]] || \
       [[ "$content_lower" =~ knowledge.*base ]] || \
       [[ "$content_lower" =~ citation ]] || \
       [[ "$content_lower" =~ fact.*check ]] || \
       [[ "$content_lower" =~ literature.*review ]] || \
       [[ "$content_lower" =~ academic ]] || \
       [[ "$content_lower" =~ systematic.*review ]]; then
        
        detected_patterns+=("deep-research")
        reasoning+=("Detected research or academic analysis patterns")
        suggested_domain="deep-research"
        confidence="high"
    fi
    
    # Framework Development Detection
    if [[ "$content_lower" =~ projects/claude-projects-development/ ]] || \
       [[ "$content_lower" =~ output.*style ]] || \
       [[ "$content_lower" =~ build.*architecture ]] || \
       [[ "$content_lower" =~ create.*domain ]] || \
       [[ "$content_lower" =~ subagent ]] || \
       [[ "$content_lower" =~ hook.*management ]] || \
       [[ "$content_lower" =~ framework.*develop ]] || \
       [[ "$content_lower" =~ meta.*architecture ]] || \
       [[ "$content_lower" =~ methodology ]] || \
       [[ "$content_lower" =~ workflow.*build ]]; then
        
        detected_patterns+=("claude-projects-development")  
        reasoning+=("Detected framework development or meta-architecture patterns")
        suggested_domain="claude-projects-builder"
        confidence="high"
    fi
    
    # Handle multiple domain detections (reduce confidence)
    if [[ ${#detected_patterns[@]} -gt 1 ]]; then
        confidence="medium"
        reasoning+=("Multiple domains detected - manual verification recommended")
    fi
    
    # Output context as JSON
    cat << EOF
{
  "detected_patterns": [$(printf '"%s",' "${detected_patterns[@]}" | sed 's/,$//')],
  "suggested_domain": "$suggested_domain",
  "confidence": "$confidence",
  "reasoning": [$(printf '"%s",' "${reasoning[@]}" | sed 's/,$//')]
}
EOF
}

# Skip if no request to analyze
if [[ -z "$USER_REQUEST" ]]; then
    exit 0
fi

# Generate domain context analysis
CONTEXT_JSON=$(analyze_domain_context "$USER_REQUEST")

# Save context to file for output-styles to use
CONTEXT_FILE="/tmp/claude-context/domain-context.json"
echo "$CONTEXT_JSON" > "$CONTEXT_FILE"

# Save original request for reference
echo "$USER_REQUEST" > "/tmp/claude-context/original-request.txt"

# Log analysis for debugging (if verbose mode)
if [[ "${VERBOSE:-}" == "1" ]]; then
    echo "Domain Context Analysis:" >&2
    echo "$CONTEXT_JSON" >&2
fi

# Always allow the request to proceed (hook provides context, doesn't block)
exit 0