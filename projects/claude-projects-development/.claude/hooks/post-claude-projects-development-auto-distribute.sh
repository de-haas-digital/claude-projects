#!/bin/bash
# post-claude-projects-development-auto-distribute.sh
# Classification: Development (Private)
# Event: PostToolUse
# Purpose: Domain-specific distribution hook for claude-projects-development assets
# Domain: claude-projects-development
# Performance: 15-20s (complex distribution logic)
# Exit codes: 0=success, 2=block, 1=warning

set -e

# Hook metadata
HOOK_NAME="post-claude-projects-development-auto-distribute"
DOMAIN="claude-projects-development"
TIMEOUT=20

# Performance timeout enforcement (Sprint 56) - with macOS compatibility
timeout_cmd() {
    if command -v timeout >/dev/null 2>&1; then
        timeout "$@"
    elif command -v gtimeout >/dev/null 2>&1; then
        gtimeout "$@"
    else
        # Fallback: just run the command without timeout
        shift 1
        "$@"
    fi
}

timeout_cmd $TIMEOUT bash -c '

# Environment setup
HOOK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$HOOK_DIR/../../.." && pwd)"
DISTRIBUTION_STATE_DIR="/tmp/claude-distribution-state"
FILE_PATH="${FILE_PATH:-}"

# Create state directory
mkdir -p "$DISTRIBUTION_STATE_DIR"

# Logging function
log_hook() {
    echo "[$HOOK_NAME] $1" >&2
}

log_hook "Domain-specific distribution triggered for: $FILE_PATH"

# Check if distribution is needed
should_distribute() {
    local file_path="$1"

    # Skip non-existent files
    if [[ ! -f "$file_path" ]]; then
        return 1
    fi

    # Only distribute claude-projects-development domain files
    if [[ ! "$file_path" =~ claude-projects-development ]]; then
        return 1
    fi

    # Distribution triggers for domain-specific patterns
    local triggers=(
        "claude-projects.*\.md$"           # Domain documentation
        ".*-builder-.*\.md$"               # Builder-specific components
        ".*-development-.*\.sh$"           # Development hooks
        "\.claude/agents/.*builder.*\.md$" # Builder agents
        "\.claude/output-styles/claude-projects-builder\.md$" # Builder output style
        "\.claude/commands/.*development.*\.md$" # Development commands
        "MANIFEST\.md$"                    # MANIFEST updates
        "registry\.json$"                  # Registry updates
        "settings\.json$"                  # Settings changes
    )

    for pattern in "${triggers[@]}"; do
        if [[ "$file_path" =~ $pattern ]]; then
            log_hook "File matches distribution pattern: $pattern"
            return 0
        fi
    done

    return 1
}

# Classify asset for distribution
classify_asset() {
    local file_path="$1"

    # Private assets (stay in development domain only)
    if [[ "$file_path" =~ (builder|development|private) ]]; then
        echo "private"
        return
    fi

    # Universal components (distribute to all domains)
    if [[ "$file_path" =~ universal ]]; then
        echo "universal"
        return
    fi

    # Framework components (public distribution)
    if [[ "$file_path" =~ framework ]]; then
        echo "framework"
        return
    fi

    # Default: development-only
    echo "development"
}

# Validate distribution rules from MANIFEST
validate_manifest_compliance() {
    local file_path="$1"
    local classification="$2"

    local manifest_file="$PROJECT_ROOT/.claude/hooks/MANIFEST.md"

    if [[ ! -f "$manifest_file" ]]; then
        log_hook "WARNING: MANIFEST.md not found at $manifest_file"
        return 1
    fi

    # Check if asset type is allowed for this classification
    case "$classification" in
        "private")
            # Private assets must not appear in public sections
            if grep -q "Public Repository" "$manifest_file" && grep -q "$(basename "$file_path")" "$manifest_file"; then
                log_hook "ERROR: Private asset found in public section: $file_path"
                return 2
            fi
            ;;
        "universal")
            # Universal assets should be in registry
            local registry_file="$PROJECT_ROOT/.claude/hooks/registry.json"
            if [[ -f "$registry_file" ]] && ! grep -q "$(basename "$file_path")" "$registry_file"; then
                log_hook "WARNING: Universal asset not in registry: $file_path"
                return 1
            fi
            ;;
    esac

    return 0
}

# Create distribution commands
create_distribution_commands() {
    local file_path="$1"
    local classification="$2"
    local timestamp="$(date +%s)"

    case "$classification" in
        "private")
            # Private assets stay in development domain only
            cat > "$DISTRIBUTION_STATE_DIR/distribute-private-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "source_file": "$file_path",
  "classification": "private",
  "target_domains": ["claude-projects-development"],
  "action": "validate_private_boundary",
  "validation": "ensure_not_in_public_registry",
  "priority": "high"
}
EOF
            log_hook "Created private asset validation command"
            ;;

        "universal")
            # Universal assets distribute to all domains
            cat > "$DISTRIBUTION_STATE_DIR/distribute-universal-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "source_file": "$file_path",
  "classification": "universal",
  "target_domains": ["*"],
  "action": "distribute_universal",
  "validation": "check_registry_compliance",
  "priority": "high",
  "distribution_engine": "universal-auto-distribute"
}
EOF
            log_hook "Created universal distribution command"
            ;;

        "framework")
            # Framework assets distribute to public domains
            cat > "$DISTRIBUTION_STATE_DIR/distribute-framework-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "source_file": "$file_path",
  "classification": "framework",
  "target_domains": ["framework", "deep-research", "lean-canvas"],
  "action": "distribute_framework",
  "validation": "check_public_compatibility",
  "priority": "medium"
}
EOF
            log_hook "Created framework distribution command"
            ;;

        "development")
            # Development-only assets
            cat > "$DISTRIBUTION_STATE_DIR/distribute-development-${timestamp}.json" << EOF
{
  "hook": "$HOOK_NAME",
  "timestamp": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
  "source_file": "$file_path",
  "classification": "development",
  "target_domains": ["claude-projects-development"],
  "action": "validate_development_only",
  "validation": "ensure_private_repository",
  "priority": "low"
}
EOF
            log_hook "Created development-only validation command"
            ;;
    esac
}

# Check for competitive advantage exposure
check_competitive_exposure() {
    local file_path="$1"

    # Patterns that should NEVER be distributed publicly
    local competitive_patterns=(
        "proprietary"
        "internal.*only"
        "competitive.*advantage"
        "business.*logic"
        "private.*method"
        "claude-projects-builder.*methodology"
        "development.*strategy"
    )

    if [[ -f "$file_path" ]]; then
        for pattern in "${competitive_patterns[@]}"; do
            if grep -qi "$pattern" "$file_path"; then
                log_hook "CRITICAL: Competitive advantage content detected in: $file_path"
                log_hook "BLOCKING: File contains: $pattern"
                return 2
            fi
        done
    fi

    return 0
}

# Update distribution state tracking
update_distribution_state() {
    local file_path="$1"
    local classification="$2"
    local action="$3"

    local state_file="$DISTRIBUTION_STATE_DIR/distribution-state.json"
    local timestamp="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"

    # Create or update state file
    if [[ ! -f "$state_file" ]]; then
        echo "{\"distributions\": []}" > "$state_file"
    fi

    # Check if jq is available, if not, use a simple append method
    if command -v jq >/dev/null 2>&1; then
        # Add distribution record using jq
        local temp_file="$DISTRIBUTION_STATE_DIR/temp-state.json"
        jq --arg timestamp "$timestamp" \
           --arg file "$file_path" \
           --arg classification "$classification" \
           --arg action "$action" \
           --arg domain "$DOMAIN" \
           ".distributions += [{
             \"timestamp\": \$timestamp,
             \"file\": \$file,
             \"classification\": \$classification,
             \"action\": \$action,
             \"domain\": \$domain,
             \"hook\": \"$HOOK_NAME\"
           }]" "$state_file" > "$temp_file" && mv "$temp_file" "$state_file"
    else
        # Fallback: simple text append
        echo "[$timestamp] $HOOK_NAME: $action for $file_path (classification: $classification, domain: $DOMAIN)" >> "$DISTRIBUTION_STATE_DIR/distribution-log.txt"
    fi

    log_hook "Updated distribution state: $action for $file_path"
}

# Integration with universal distribution engine
trigger_universal_engine() {
    local file_path="$1"
    local classification="$2"

    # Only trigger for universal components
    if [[ "$classification" == "universal" ]]; then
        local universal_hook="$PROJECT_ROOT/.claude/hooks/universal-auto-distribute.sh"

        if [[ -x "$universal_hook" ]]; then
            log_hook "Triggering universal distribution engine"
            FILE_PATH="$file_path" "$universal_hook" || {
                log_hook "WARNING: Universal distribution engine failed"
                return 1
            }
        else
            log_hook "WARNING: Universal distribution engine not found: $universal_hook"
            return 1
        fi
    fi

    return 0
}

# Main execution
main() {
    if [[ -z "$FILE_PATH" ]]; then
        log_hook "No FILE_PATH provided, skipping"
        exit 0
    fi

    # Check if distribution is needed
    if ! should_distribute "$FILE_PATH"; then
        log_hook "File does not require distribution: $FILE_PATH"
        exit 0
    fi

    log_hook "Processing file for distribution: $FILE_PATH"

    # Classify the asset
    CLASSIFICATION=$(classify_asset "$FILE_PATH")
    log_hook "Asset classification: $CLASSIFICATION"

    # Check for competitive advantage exposure
    if ! check_competitive_exposure "$FILE_PATH"; then
        case $? in
            2)
                log_hook "CRITICAL: Competitive advantage exposure detected"
                update_distribution_state "$FILE_PATH" "$CLASSIFICATION" "blocked_competitive_exposure"
                exit 2
                ;;
        esac
    fi

    # Validate against MANIFEST rules
    if ! validate_manifest_compliance "$FILE_PATH" "$CLASSIFICATION"; then
        case $? in
            1)
                log_hook "WARNING: MANIFEST compliance issue"
                update_distribution_state "$FILE_PATH" "$CLASSIFICATION" "warning_manifest_compliance"
                ;;
            2)
                log_hook "ERROR: MANIFEST rule violation"
                update_distribution_state "$FILE_PATH" "$CLASSIFICATION" "blocked_manifest_violation"
                exit 2
                ;;
        esac
    fi

    # Create distribution commands
    create_distribution_commands "$FILE_PATH" "$CLASSIFICATION"

    # Update state tracking
    update_distribution_state "$FILE_PATH" "$CLASSIFICATION" "distribution_commands_created"

    # Trigger universal engine if needed
    if ! trigger_universal_engine "$FILE_PATH" "$CLASSIFICATION"; then
        log_hook "WARNING: Universal engine integration failed"
        update_distribution_state "$FILE_PATH" "$CLASSIFICATION" "warning_universal_engine_failed"
    fi

    log_hook "Domain-specific distribution processing complete"
    log_hook "Classification: $CLASSIFICATION"
    log_hook "Distribution commands created in: $DISTRIBUTION_STATE_DIR/"

    # Success indicators
    if [[ "$CLASSIFICATION" == "private" ]]; then
        log_hook "SUCCESS: Private asset validated for development-only distribution"
    elif [[ "$CLASSIFICATION" == "universal" ]]; then
        log_hook "SUCCESS: Universal asset prepared for cross-domain distribution"
    fi
}

# Execute main function
main "$@"

' # End of timeout block

exit 0