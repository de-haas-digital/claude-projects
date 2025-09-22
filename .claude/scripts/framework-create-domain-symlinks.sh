#!/bin/bash

# Create symlinks from domain .claude directories to root hub
# This allows each domain to access the components it needs from the hub

set -e

REPO_ROOT="/Users/stephan/GitHub/claude-projects"
HUB_CLAUDE="$REPO_ROOT/.claude"

echo "🔗 Creating domain symlinks to root hub"
echo "Hub: $HUB_CLAUDE"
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

    # Clean existing symlinks
    echo "   Cleaning old symlinks..."
    find agents hooks output-styles commands -type l -delete 2>/dev/null || true

    case "$domain" in
        "deep-research")
            echo "   🔗 Creating research domain symlinks..."

            # Agents
            cd agents
            for agent in "$HUB_CLAUDE"/agents/deep-research-*.md "$HUB_CLAUDE"/agents/deep-research-*.json; do
                [ -f "$agent" ] && ln -sf "../../../../.claude/agents/$(basename "$agent")" .
            done
            cd ..

            # Hooks
            cd hooks
            for hook in "$HUB_CLAUDE"/hooks/*-framework-*.sh "$HUB_CLAUDE"/hooks/*-research-*.sh; do
                [ -f "$hook" ] && ln -sf "../../../../.claude/hooks/$(basename "$hook")" .
            done
            cd ..

            # Output-styles
            cd output-styles
            [ -f "$HUB_CLAUDE/output-styles/deep-research.md" ] && \
                ln -sf "../../../../.claude/output-styles/deep-research.md" .
            [ -f "$HUB_CLAUDE/output-styles/documentation-writer.md" ] && \
                ln -sf "../../../../.claude/output-styles/documentation-writer.md" .
            cd ..
            ;;

        "app-prototyping")
            echo "   🔗 Creating prototyping domain symlinks..."

            # Agents
            cd agents
            for agent in "$HUB_CLAUDE"/agents/app-prototyping-*.md; do
                [ -f "$agent" ] && ln -sf "../../../../.claude/agents/$(basename "$agent")" .
            done
            cd ..

            # Hooks
            cd hooks
            for hook in "$HUB_CLAUDE"/hooks/*-framework-*.sh "$HUB_CLAUDE"/hooks/*-prototyping-*.sh; do
                [ -f "$hook" ] && ln -sf "../../../../.claude/hooks/$(basename "$hook")" .
            done
            cd ..

            # Output-styles
            cd output-styles
            [ -f "$HUB_CLAUDE/output-styles/app-prototyping-rapid.md" ] && \
                ln -sf "../../../../.claude/output-styles/app-prototyping-rapid.md" .
            [ -f "$HUB_CLAUDE/output-styles/documentation-writer.md" ] && \
                ln -sf "../../../../.claude/output-styles/documentation-writer.md" .
            cd ..
            ;;

        *)
            echo "   ⚠️  Unknown domain: $domain"
            return
            ;;
    esac

    # Universal commands (all domains)
    cd commands
    for cmd in "$HUB_CLAUDE"/commands/{help,status}.md; do
        [ -f "$cmd" ] && ln -sf "../../../../.claude/commands/$(basename "$cmd")" .
    done
    cd ..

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
}

# Main execution
main() {
    # Public domains that need symlinks to hub
    local domains=("deep-research" "app-prototyping")

    echo "📋 Creating symlinks for public domains"
    echo ""

    for domain in "${domains[@]}"; do
        create_domain_symlinks "$domain"
        verify_domain_symlinks "$domain"
        echo ""
    done

    echo "✅ Domain symlink creation complete!"
    echo ""
    echo "📝 Note:"
    echo "- Public domains now have symlinks to hub components"
    echo "- Development domain uses its source directly (no symlinks needed)"
    echo ""
    echo "Next: Test Claude Code from each domain directory"
}

# Run if executed directly
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main "$@"
fi