#!/bin/bash

# Test script to verify component visibility from each domain

echo "🧪 Testing Component Visibility from Each Domain"
echo "================================================"
echo ""

test_domain() {
    local domain=$1
    local domain_path=$2

    echo "📁 Testing domain: $domain"
    echo "   Path: $domain_path"

    if [ ! -d "$domain_path" ]; then
        echo "   ⚠️  Domain not found"
        return
    fi

    cd "$domain_path"

    # Count components
    local agents=$(find .claude/agents -name "*.md" -o -name "*.json" 2>/dev/null | wc -l | tr -d ' ')
    local hooks=$(find .claude/hooks -name "*.sh" 2>/dev/null | wc -l | tr -d ' ')
    local styles=$(find .claude/output-styles -name "*.md" 2>/dev/null | wc -l | tr -d ' ')

    echo "   📊 Component counts:"
    echo "      Agents: $agents"
    echo "      Hooks: $hooks"
    echo "      Output-styles: $styles"

    # Check for expected components
    echo "   🔍 Checking expected components:"

    case "$domain" in
        "deep-research")
            # Should have research agents
            if ls .claude/agents/deep-research-*.md >/dev/null 2>&1; then
                echo "      ✅ Research agents found"
            else
                echo "      ❌ Research agents missing"
            fi

            # Should have framework hooks
            if ls .claude/hooks/*-framework-*.sh >/dev/null 2>&1; then
                echo "      ✅ Framework hooks found"
            else
                echo "      ❌ Framework hooks missing"
            fi

            # Should have research hooks
            if ls .claude/hooks/*-research-*.sh >/dev/null 2>&1; then
                echo "      ✅ Research hooks found"
            else
                echo "      ❌ Research hooks missing"
            fi

            # Should have deep-research style
            if [ -f ".claude/output-styles/deep-research.md" ]; then
                echo "      ✅ Research output-style found"
            else
                echo "      ❌ Research output-style missing"
            fi

            # Should NOT have builder components
            if ls .claude/agents/claude-projects-*.md >/dev/null 2>&1; then
                echo "      ❌ PROBLEM: Builder agents found (should not be here)"
            else
                echo "      ✅ No builder agents (correct)"
            fi
            ;;

        "claude-projects-development")
            # Should have builder agents
            if ls .claude/agents/claude-projects-*.md >/dev/null 2>&1; then
                echo "      ✅ Builder agents found"
            else
                echo "      ❌ Builder agents missing"
            fi

            # Should have framework hooks
            if ls .claude/hooks/*-framework-*.sh >/dev/null 2>&1; then
                echo "      ✅ Framework hooks found"
            else
                echo "      ❌ Framework hooks missing"
            fi

            # Should have builder style
            if [ -f ".claude/output-styles/claude-projects-builder.md" ]; then
                echo "      ✅ Builder output-style found"
            else
                echo "      ❌ Builder output-style missing"
            fi

            # Should also have research components (master source)
            if ls .claude/agents/deep-research-*.md >/dev/null 2>&1; then
                echo "      ✅ Research agents in master (correct)"
            else
                echo "      ⚠️  Research agents not in master"
            fi
            ;;
    esac

    echo ""
}

# Test each domain
test_domain "deep-research" "/Users/stephan/GitHub/claude-projects/projects/deep-research"
test_domain "claude-projects-development" "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development"

echo "✅ Component visibility test complete!"