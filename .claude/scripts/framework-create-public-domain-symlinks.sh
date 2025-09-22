#!/bin/bash

# Create symlinks for PUBLIC domain-specific .claude directories
# This script is ONLY for the public repository
# Private domains (claude-projects-development) maintain their own .claude

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
MASTER_CLAUDE="$REPO_ROOT/.claude"

echo "🔗 Creating PUBLIC domain symlinks from master .claude"
echo "Repository root: $REPO_ROOT"
echo ""
echo "⚠️  NOTE: This script is for PUBLIC domains only!"
echo "Private domains (claude-projects-development) maintain separate .claude directories"

# Function to create symlinks for a PUBLIC domain
create_public_domain_symlinks() {
    local domain=$1
    local domain_dir="$REPO_ROOT/projects/$domain/.claude"

    echo ""
    echo "📁 Processing PUBLIC domain: $domain"
    echo "   Domain directory: $domain_dir"

    # Skip if domain project doesn't exist
    if [ ! -d "$REPO_ROOT/projects/$domain" ]; then
        echo "   ⚠️  Domain project not found, skipping"
        return
    fi

    # Create .claude structure
    mkdir -p "$domain_dir"/{agents,hooks,output-styles,commands}

    # Calculate relative path from domain to master
    # From projects/{domain}/.claude to .claude is ../../../.claude
    RELATIVE_MASTER="../../../.claude"

    # Change to domain directory for relative symlink creation
    cd "$domain_dir"

    # Remove existing symlinks (preserve settings.json and CLAUDE.md)
    find agents -type l -delete 2>/dev/null || true
    find hooks -type l -delete 2>/dev/null || true
    find output-styles -type l -delete 2>/dev/null || true
    find commands -type l -delete 2>/dev/null || true

    # Link framework hooks (universal for all public domains)
    echo "   🔗 Linking framework hooks..."
    for hook in "$MASTER_CLAUDE"/hooks/*-framework-*.sh; do
        if [ -f "$hook" ]; then
            hook_name=$(basename "$hook")
            ln -sf "$RELATIVE_MASTER/hooks/$hook_name" "hooks/$hook_name"
        fi
    done

    # Domain-specific linking based on domain
    case "$domain" in
        "deep-research")
            echo "   🔗 Linking research hooks..."
            for hook in "$MASTER_CLAUDE"/hooks/*-research-*.sh; do
                if [ -f "$hook" ]; then
                    hook_name=$(basename "$hook")
                    ln -sf "$RELATIVE_MASTER/hooks/$hook_name" "hooks/$hook_name"
                fi
            done

            echo "   🔗 Linking research agents..."
            for agent in "$MASTER_CLAUDE"/agents/deep-research-*.md "$MASTER_CLAUDE"/agents/deep-research-*.json; do
                if [ -f "$agent" ]; then
                    agent_name=$(basename "$agent")
                    ln -sf "$RELATIVE_MASTER/agents/$agent_name" "agents/$agent_name"
                fi
            done

            echo "   🔗 Linking research output-style..."
            if [ -f "$MASTER_CLAUDE/output-styles/deep-research.md" ]; then
                ln -sf "$RELATIVE_MASTER/output-styles/deep-research.md" "output-styles/deep-research.md"
            fi
            ;;

        "app-prototyping")
            echo "   🔗 Linking prototyping components..."
            # Add prototyping-specific components when they exist
            for hook in "$MASTER_CLAUDE"/hooks/*-prototyping-*.sh; do
                if [ -f "$hook" ]; then
                    hook_name=$(basename "$hook")
                    ln -sf "$RELATIVE_MASTER/hooks/$hook_name" "hooks/$hook_name"
                fi
            done

            for agent in "$MASTER_CLAUDE"/agents/app-prototyping-*.md; do
                if [ -f "$agent" ]; then
                    agent_name=$(basename "$agent")
                    ln -sf "$RELATIVE_MASTER/agents/$agent_name" "agents/$agent_name"
                fi
            done

            if [ -f "$MASTER_CLAUDE/output-styles/app-prototyping-rapid.md" ]; then
                ln -sf "$RELATIVE_MASTER/output-styles/app-prototyping-rapid.md" "output-styles/app-prototyping-rapid.md"
            fi
            ;;

        *)
            echo "   ⚠️  Unknown public domain: $domain"
            ;;
    esac

    # Link universal output-styles (all public domains get this)
    echo "   🔗 Linking universal styles..."
    if [ -f "$MASTER_CLAUDE/output-styles/documentation-writer.md" ]; then
        ln -sf "$RELATIVE_MASTER/output-styles/documentation-writer.md" "output-styles/documentation-writer.md"
    fi

    # Link universal commands (all public domains get these)
    echo "   🔗 Linking universal commands..."
    for cmd in "$MASTER_CLAUDE"/commands/{help,status}.md; do
        if [ -f "$cmd" ]; then
            cmd_name=$(basename "$cmd")
            ln -sf "$RELATIVE_MASTER/commands/$cmd_name" "commands/$cmd_name"
        fi
    done

    # Count created symlinks
    local agent_count=$(find agents -type l 2>/dev/null | wc -l | tr -d ' ')
    local hook_count=$(find hooks -type l 2>/dev/null | wc -l | tr -d ' ')
    local style_count=$(find output-styles -type l 2>/dev/null | wc -l | tr -d ' ')
    local cmd_count=$(find commands -type l 2>/dev/null | wc -l | tr -d ' ')

    echo "   ✅ Created: $agent_count agents, $hook_count hooks, $style_count styles, $cmd_count commands"

    cd - > /dev/null
}

# Function to verify symlinks
verify_symlinks() {
    local domain=$1
    local domain_dir="$REPO_ROOT/projects/$domain/.claude"

    echo ""
    echo "🔍 Verifying symlinks for $domain..."

    if [ ! -d "$domain_dir" ]; then
        echo "   ⚠️  Domain directory not found"
        return
    fi

    # Check for broken symlinks
    local broken=$(find "$domain_dir" -type l ! -exec test -e {} \; -print 2>/dev/null | wc -l | tr -d ' ')

    if [ "$broken" -gt 0 ]; then
        echo "   ⚠️  Found $broken broken symlinks:"
        find "$domain_dir" -type l ! -exec test -e {} \; -print 2>/dev/null
    else
        echo "   ✅ All symlinks valid"
    fi
}

# Main execution
main() {
    # PUBLIC domains only
    local public_domains=("deep-research" "app-prototyping")

    echo ""
    echo "📋 Processing PUBLIC domains: ${public_domains[*]}"
    echo "⚠️  Skipping PRIVATE domains: claude-projects-development"

    for domain in "${public_domains[@]}"; do
        create_public_domain_symlinks "$domain"
    done

    echo ""
    echo "🔍 Verification Phase"

    for domain in "${public_domains[@]}"; do
        if [ -d "$REPO_ROOT/projects/$domain" ]; then
            verify_symlinks "$domain"
        fi
    done

    echo ""
    echo "✅ PUBLIC domain symlink creation complete!"
    echo ""
    echo "📝 Important notes:"
    echo "- This script handles PUBLIC domains only"
    echo "- Private domains (claude-projects-development) maintain separate .claude"
    echo "- Public/Private separation ensures proper security boundaries"
    echo ""
    echo "Next steps:"
    echo "1. Test Claude Code from deep-research directory"
    echo "2. Verify research components are accessible"
    echo "3. Confirm builder components are NOT in public master"
}

# Run if executed directly
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main "$@"
fi