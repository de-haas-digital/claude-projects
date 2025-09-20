#!/bin/bash

# Distribution script: Copies PUBLIC components from development source to root hub
# Private components (claude-projects-*, *-builder-*) stay in development only

set -e

# Paths
SOURCE_DIR="/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude"
HUB_DIR="/Users/stephan/GitHub/claude-projects/.claude"

echo "🚀 Distributing public components from development source to root hub"
echo "Source: $SOURCE_DIR"
echo "Hub: $HUB_DIR"
echo ""

# Ensure hub directories exist
mkdir -p "$HUB_DIR"/{agents,hooks,output-styles,commands}

# Function to distribute components
distribute_components() {
    echo "📦 Distributing components..."

    # Clean hub directories first (preserve settings files)
    echo "   Cleaning hub directories..."
    rm -f "$HUB_DIR"/agents/*.md "$HUB_DIR"/agents/*.json 2>/dev/null || true
    rm -f "$HUB_DIR"/hooks/*.sh 2>/dev/null || true
    rm -f "$HUB_DIR"/output-styles/*.md 2>/dev/null || true
    rm -f "$HUB_DIR"/commands/*.md 2>/dev/null || true

    # Copy PUBLIC agents (NOT claude-projects-*)
    echo "   📄 Copying public agents..."
    for agent in "$SOURCE_DIR"/agents/deep-research-*.md "$SOURCE_DIR"/agents/deep-research-*.json "$SOURCE_DIR"/agents/app-prototyping-*.md; do
        if [ -f "$agent" ]; then
            cp "$agent" "$HUB_DIR/agents/"
            echo "      ✓ $(basename "$agent")"
        fi
    done

    # Copy PUBLIC hooks (framework and research, NOT builder)
    echo "   🔗 Copying public hooks..."
    for hook in "$SOURCE_DIR"/hooks/*-framework-*.sh "$SOURCE_DIR"/hooks/*-research-*.sh "$SOURCE_DIR"/hooks/*-prototyping-*.sh; do
        if [ -f "$hook" ]; then
            cp "$hook" "$HUB_DIR/hooks/"
            echo "      ✓ $(basename "$hook")"
        fi
    done

    # Copy PUBLIC output-styles (NOT claude-projects-builder)
    echo "   🎨 Copying public output-styles..."
    for style in "$SOURCE_DIR"/output-styles/deep-research.md "$SOURCE_DIR"/output-styles/app-prototyping-rapid.md "$SOURCE_DIR"/output-styles/documentation-writer.md; do
        if [ -f "$style" ]; then
            cp "$style" "$HUB_DIR/output-styles/"
            echo "      ✓ $(basename "$style")"
        fi
    done

    # Copy PUBLIC commands (NOT builder-*)
    echo "   📋 Copying public commands..."
    for cmd in "$SOURCE_DIR"/commands/help.md "$SOURCE_DIR"/commands/status.md; do
        if [ -f "$cmd" ]; then
            cp "$cmd" "$HUB_DIR/commands/"
            echo "      ✓ $(basename "$cmd")"
        fi
    done
}

# Function to verify distribution
verify_distribution() {
    echo ""
    echo "🔍 Verifying distribution..."

    # Count components
    local agent_count=$(find "$HUB_DIR/agents" -name "*.md" -o -name "*.json" 2>/dev/null | wc -l | tr -d ' ')
    local hook_count=$(find "$HUB_DIR/hooks" -name "*.sh" 2>/dev/null | wc -l | tr -d ' ')
    local style_count=$(find "$HUB_DIR/output-styles" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
    local cmd_count=$(find "$HUB_DIR/commands" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')

    echo "   Hub contains:"
    echo "   - $agent_count agents"
    echo "   - $hook_count hooks"
    echo "   - $style_count output-styles"
    echo "   - $cmd_count commands"

    # Check for private components (should be none)
    local private_agents=$(find "$HUB_DIR/agents" -name "claude-projects-*" 2>/dev/null | wc -l | tr -d ' ')
    local private_hooks=$(find "$HUB_DIR/hooks" -name "*-builder-*" 2>/dev/null | wc -l | tr -d ' ')
    local private_styles=$(find "$HUB_DIR/output-styles" -name "claude-projects-*" 2>/dev/null | wc -l | tr -d ' ')

    if [ "$private_agents" -gt 0 ] || [ "$private_hooks" -gt 0 ] || [ "$private_styles" -gt 0 ]; then
        echo "   ⚠️  WARNING: Found private components in hub!"
        echo "      Private agents: $private_agents"
        echo "      Private hooks: $private_hooks"
        echo "      Private styles: $private_styles"
        return 1
    else
        echo "   ✅ No private components in hub (correct)"
    fi
}

# Main execution
main() {
    distribute_components
    verify_distribution

    echo ""
    echo "✅ Distribution complete!"
    echo ""
    echo "📝 Next steps:"
    echo "1. Run create-domain-symlinks.sh to link domains to hub"
    echo "2. Test Claude Code from each domain"
    echo "3. Verify components are accessible"
}

# Run if executed directly
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main "$@"
fi