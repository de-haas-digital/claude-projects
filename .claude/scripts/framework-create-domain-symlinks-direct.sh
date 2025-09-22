#!/bin/bash

# Create symlinks from domain .claude directories DIRECTLY to development source
# This bypasses the root .claude entirely - all components live in domains

set -e

REPO_ROOT="/Users/stephan/GitHub/claude-projects"
DEV_SOURCE="$REPO_ROOT/projects/claude-projects-development/.claude"

echo "🔗 Creating domain symlinks directly to development source"
echo "Source: $DEV_SOURCE"
echo ""

# Function to create symlinks for a domain
create_domain_symlinks() {
    local domain=$1
    local domain_claude="$REPO_ROOT/projects/$domain/.claude"

    echo "📁 Processing domain: $domain"

    # Check if domain exists
    if [ ! -d "$REPO_ROOT/projects/$domain" ]; then
        echo "   ⚠️  Domain directory not found, skipping"
        return
    fi

    # Create .claude structure
    mkdir -p "$domain_claude"/{agents,hooks,output-styles,commands}

    # Change to domain .claude for relative symlink creation
    cd "$domain_claude"

    # Clean existing symlinks and files
    echo "   Cleaning old symlinks and files..."
    find agents hooks output-styles commands -type l -delete 2>/dev/null || true
    # Remove any actual files that shouldn't be there
    find agents -name "*.md" -type f -delete 2>/dev/null || true
    find hooks -name "*.sh" -type f -delete 2>/dev/null || true
    find output-styles -name "*.md" -type f -delete 2>/dev/null || true

    # Calculate relative path from domain to development source
    # From projects/{domain}/.claude to projects/claude-projects-development/.claude
    RELATIVE_SOURCE="../../claude-projects-development/.claude"

    case "$domain" in
        "deep-research")
            echo "   🔗 Creating research domain symlinks..."

            # Agents - only research agents
            cd agents
            for agent in "$DEV_SOURCE"/agents/deep-research-*.md "$DEV_SOURCE"/agents/deep-research-*.json; do
                [ -f "$agent" ] && ln -sf "$RELATIVE_SOURCE/agents/$(basename "$agent")" .
            done
            cd ..

            # Hooks - framework and research
            cd hooks
            for hook in "$DEV_SOURCE"/hooks/*-framework-*.sh "$DEV_SOURCE"/hooks/*-research-*.sh; do
                [ -f "$hook" ] && ln -sf "$RELATIVE_SOURCE/hooks/$(basename "$hook")" .
            done
            cd ..

            # Output-styles
            cd output-styles
            [ -f "$DEV_SOURCE/output-styles/deep-research.md" ] && \
                ln -sf "$RELATIVE_SOURCE/output-styles/deep-research.md" .
            [ -f "$DEV_SOURCE/output-styles/documentation-writer.md" ] && \
                ln -sf "$RELATIVE_SOURCE/output-styles/documentation-writer.md" .
            cd ..

            # Commands - link all universal commands
            cd commands
            for cmd in "$DEV_SOURCE"/commands/*.md; do
                [ -f "$cmd" ] && ln -sf "$RELATIVE_SOURCE/commands/$(basename "$cmd")" .
            done
            cd ..
            ;;

        "app-prototyping")
            echo "   🔗 Creating prototyping domain symlinks..."

            # Agents - only prototyping agents
            cd agents
            for agent in "$DEV_SOURCE"/agents/app-prototyping-*.md; do
                [ -f "$agent" ] && ln -sf "$RELATIVE_SOURCE/agents/$(basename "$agent")" .
            done
            cd ..

            # Hooks - framework and prototyping
            cd hooks
            for hook in "$DEV_SOURCE"/hooks/*-framework-*.sh "$DEV_SOURCE"/hooks/*-prototyping-*.sh; do
                [ -f "$hook" ] && ln -sf "$RELATIVE_SOURCE/hooks/$(basename "$hook")" .
            done
            cd ..

            # Output-styles
            cd output-styles
            [ -f "$DEV_SOURCE/output-styles/app-prototyping-rapid.md" ] && \
                ln -sf "$RELATIVE_SOURCE/output-styles/app-prototyping-rapid.md" .
            [ -f "$DEV_SOURCE/output-styles/documentation-writer.md" ] && \
                ln -sf "$RELATIVE_SOURCE/output-styles/documentation-writer.md" .
            cd ..

            # Commands - link all universal commands
            cd commands
            for cmd in "$DEV_SOURCE"/commands/*.md; do
                [ -f "$cmd" ] && ln -sf "$RELATIVE_SOURCE/commands/$(basename "$cmd")" .
            done
            cd ..
            ;;

        *)
            echo "   ⚠️  Unknown domain: $domain"
            return
            ;;
    esac

    # Count symlinks
    local agent_count=$(find agents -type l 2>/dev/null | wc -l | tr -d ' ')
    local hook_count=$(find hooks -type l 2>/dev/null | wc -l | tr -d ' ')
    local style_count=$(find output-styles -type l 2>/dev/null | wc -l | tr -d ' ')
    local cmd_count=$(find commands -type l 2>/dev/null | wc -l | tr -d ' ')

    echo "   ✅ Created: $agent_count agents, $hook_count hooks, $style_count styles, $cmd_count commands"
}

# Function to verify symlinks
verify_domain_symlinks() {
    local domain=$1
    local domain_claude="$REPO_ROOT/projects/$domain/.claude"

    if [ ! -d "$domain_claude" ]; then
        return
    fi

    echo "   🔍 Verifying symlinks..."
    local broken=$(find "$domain_claude" -type l ! -exec test -e {} \; 2>/dev/null | wc -l | tr -d ' ')

    if [ "$broken" -gt 0 ]; then
        echo "   ⚠️  Found $broken broken symlinks"
        find "$domain_claude" -type l ! -exec test -e {} \; 2>/dev/null | head -5
    else
        echo "   ✅ All symlinks valid"
    fi

    # Check for unwanted components
    local private_count=$(find "$domain_claude/agents" -name "claude-projects-*.md" 2>/dev/null | wc -l | tr -d ' ')
    if [ "$private_count" -gt 0 ]; then
        echo "   ⚠️  Found $private_count private components that shouldn't be here"
    fi
}

# Main execution
main() {
    # Public domains that need symlinks to development source
    local domains=("deep-research" "app-prototyping")

    echo "📋 Creating direct symlinks to development source"
    echo "⚠️  Note: Root .claude/ is now bypassed completely"
    echo ""

    for domain in "${domains[@]}"; do
        create_domain_symlinks "$domain"
        verify_domain_symlinks "$domain"
        echo ""
    done

    echo "✅ Direct domain symlink creation complete!"
    echo ""
    echo "📝 New architecture:"
    echo "- Development source: Contains ALL components"
    echo "- Root .claude: Empty (only scripts/structure)"
    echo "- Domain .claude: Symlinks directly to development source"
    echo ""
    echo "Next: Test Claude Code from each domain directory"
}

# Run if executed directly
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main "$@"
fi