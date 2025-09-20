#!/bin/bash

# MANIFEST Processor - Parse and apply distribution rules from MANIFEST files
# Provides classification and distribution target determination for assets
# Used by distribution engine to respect MANIFEST.md rules

set -e

# Configuration
REPO_ROOT="${HOME}/GitHub/claude-projects"
FRAMEWORK_MANIFEST="$REPO_ROOT/MANIFEST.md"
HOOKS_MANIFEST="$REPO_ROOT/.claude/hooks/MANIFEST.md"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Logging function
log_manifest() {
    local message="$1"
    echo -e "${BLUE}[MANIFEST]${NC} $message"
}

# Parse MANIFEST files for distribution rules
parse_manifest() {
    local manifest_file="$1"

    if [[ ! -f "$manifest_file" ]]; then
        log_manifest "WARNING: MANIFEST file not found: $manifest_file"
        return 1
    fi

    log_manifest "Parsing MANIFEST: $manifest_file"
    return 0
}

# Classify asset based on MANIFEST rules
classify_asset() {
    local asset_path="$1"
    local asset_name=$(basename "$asset_path")
    local asset_dir=$(dirname "$asset_path")

    # Determine asset type
    local asset_type=""
    case "$asset_dir" in
        *"/agents"*) asset_type="agent" ;;
        *"/hooks"*) asset_type="hook" ;;
        *"/output-styles"*) asset_type="output-style" ;;
        *"/commands"*) asset_type="command" ;;
        *) asset_type="unknown" ;;
    esac

    # Apply classification rules based on asset type and naming
    case "$asset_type" in
        "agent")
            classify_agent "$asset_name"
            ;;
        "hook")
            classify_hook "$asset_name"
            ;;
        "output-style")
            classify_output_style "$asset_name"
            ;;
        "command")
            classify_command "$asset_name"
            ;;
        *)
            echo "private"
            ;;
    esac
}

# Classify agents based on MANIFEST rules
classify_agent() {
    local agent_name="$1"

    # Framework/Universal agents (public)
    if [[ "$agent_name" == "framework-"* ]] || [[ "$agent_name" == "universal-"* ]]; then
        echo "public:framework"
        return
    fi

    # Domain-specific agents
    if [[ "$agent_name" == "deep-research-"* ]]; then
        echo "public:deep-research"
        return
    fi

    if [[ "$agent_name" == "app-prototyping-"* ]]; then
        echo "public:app-prototyping"
        return
    fi

    # Private agents (development/builder)
    if [[ "$agent_name" == "claude-projects-"* ]]; then
        echo "private:claude-projects-development"
        return
    fi

    # Default to private
    echo "private:unknown"
}

# Classify hooks based on Sprint 18 naming conventions
classify_hook() {
    local hook_name="$1"

    # Universal hooks (public)
    if [[ "$hook_name" == "universal-"* ]]; then
        echo "public:universal"
        return
    fi

    # Framework hooks (public)
    if [[ "$hook_name" == *"-framework-"* ]] || [[ "$hook_name" == "framework-"* ]]; then
        echo "public:framework"
        return
    fi

    # Research hooks (public)
    if [[ "$hook_name" == *"-research-"* ]]; then
        echo "public:research"
        return
    fi

    # Canvas hooks (public)
    if [[ "$hook_name" == *"-canvas-"* ]]; then
        echo "public:canvas"
        return
    fi

    # Development hooks (private)
    if [[ "$hook_name" == "*-claude-projects-development-"* ]] || [[ "$hook_name" == "claude-projects-development-"* ]]; then
        echo "private:claude-projects-development"
        return
    fi

    # Builder hooks (private)
    if [[ "$hook_name" == "*-builder-"* ]]; then
        echo "private:builder"
        return
    fi

    # Default to private
    echo "private:unknown"
}

# Classify output-styles
classify_output_style() {
    local style_name="$1"

    # Public domain styles
    case "$style_name" in
        "deep-research.md")
            echo "public:deep-research"
            ;;
        "app-prototyping-rapid.md")
            echo "public:app-prototyping"
            ;;
        "documentation-writer.md")
            echo "public:framework"
            ;;
        # Private styles
        "claude-projects-builder.md")
            echo "private:claude-projects-development"
            ;;
        *)
            echo "private:unknown"
            ;;
    esac
}

# Classify commands
classify_command() {
    local command_name="$1"

    # Public commands
    case "$command_name" in
        "help.md"|"status.md")
            echo "public:framework"
            ;;
        # Builder commands (private)
        "builder-"*)
            echo "private:claude-projects-development"
            ;;
        *)
            echo "private:unknown"
            ;;
    esac
}

# Get distribution targets based on classification
get_distribution_targets() {
    local classification="$1"

    case "$classification" in
        "public:universal")
            echo "all-domains hub"
            ;;
        "public:framework")
            echo "hub"
            ;;
        "public:deep-research")
            echo "deep-research hub"
            ;;
        "public:app-prototyping")
            echo "app-prototyping hub"
            ;;
        "public:research")
            echo "deep-research hub"
            ;;
        "public:canvas")
            echo "lean-canvas hub"
            ;;
        "private:"*)
            # Extract domain from private classification
            local domain=${classification#private:}
            if [[ "$domain" != "unknown" ]]; then
                echo "$domain"
            else
                echo ""
            fi
            ;;
        *)
            echo ""
            ;;
    esac
}

# Validate asset placement according to MANIFEST
validate_asset_placement() {
    local asset_path="$1"
    local target_location="$2"

    local classification=$(classify_asset "$asset_path")
    local valid_targets=$(get_distribution_targets "$classification")

    if [[ "$valid_targets" == *"$target_location"* ]] || [[ "$valid_targets" == *"all-domains"* ]]; then
        return 0
    else
        log_manifest "Invalid placement: $asset_path -> $target_location"
        log_manifest "Valid targets: $valid_targets"
        return 1
    fi
}

# Check if asset should be distributed publicly
is_public_asset() {
    local asset_path="$1"
    local classification=$(classify_asset "$asset_path")

    if [[ "$classification" == "public:"* ]]; then
        return 0
    else
        return 1
    fi
}

# Check if asset is private/sensitive
is_private_asset() {
    local asset_path="$1"
    local classification=$(classify_asset "$asset_path")

    if [[ "$classification" == "private:"* ]]; then
        return 0
    else
        return 1
    fi
}

# Main command interface
main() {
    local command="$1"
    local asset_path="$2"

    case "$command" in
        "classify")
            if [[ -z "$asset_path" ]]; then
                echo "Usage: $0 classify <asset_path>"
                exit 1
            fi
            classify_asset "$asset_path"
            ;;
        "targets")
            if [[ -z "$asset_path" ]]; then
                echo "Usage: $0 targets <asset_path>"
                exit 1
            fi
            local classification=$(classify_asset "$asset_path")
            get_distribution_targets "$classification"
            ;;
        "validate")
            if [[ -z "$asset_path" ]] || [[ -z "$3" ]]; then
                echo "Usage: $0 validate <asset_path> <target_location>"
                exit 1
            fi
            validate_asset_placement "$asset_path" "$3"
            ;;
        "is-public")
            if [[ -z "$asset_path" ]]; then
                echo "Usage: $0 is-public <asset_path>"
                exit 1
            fi
            is_public_asset "$asset_path"
            ;;
        "is-private")
            if [[ -z "$asset_path" ]]; then
                echo "Usage: $0 is-private <asset_path>"
                exit 1
            fi
            is_private_asset "$asset_path"
            ;;
        "--help"|"help")
            echo "MANIFEST Processor - Asset Classification and Distribution Rules"
            echo ""
            echo "Usage: $0 <command> [arguments]"
            echo ""
            echo "Commands:"
            echo "  classify <asset_path>           Classify asset according to MANIFEST rules"
            echo "  targets <asset_path>            Get distribution targets for asset"
            echo "  validate <asset_path> <target>  Validate asset placement"
            echo "  is-public <asset_path>          Check if asset is public"
            echo "  is-private <asset_path>         Check if asset is private"
            echo "  help                            Show this help"
            ;;
        *)
            echo "Unknown command: $command"
            echo "Use '$0 help' for usage information"
            exit 1
            ;;
    esac
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi