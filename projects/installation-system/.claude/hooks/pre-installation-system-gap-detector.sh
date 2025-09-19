#!/bin/bash
# pre-installation-system-gap-detector.sh
# Classification: Domain (Private)
# Event: PreToolUse
# Purpose: Real-time installation gap detection during tool preparation
# Domain: installation-system
# Performance: 10-20s (domain tier)
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Sprint 56 performance enforcement - Domain tier (10-20s)
# Using SECONDS for cross-platform compatibility
SECONDS=0

# Check if we're in an installation context
if [[ "$CLAUDE_TOOL" =~ ^(Read|Write|Bash|Glob|Grep)$ ]] && [[ -f ".claude/agents/installation-system-gap-detector.md" ]]; then

    # Detect installation-related file access patterns
    if [[ "$*" =~ (README|INSTALL|setup|install|config|\.md|\.json)$ ]] ||
       [[ "$PWD" =~ (\.claude|\.obsidian|plugins|terminal) ]] ||
       [[ "$*" =~ (mcp|server|plugin|terminal) ]]; then

        echo "📋 [PRE-GAP-DETECTOR] Installation context detected"
        echo "🔍 [PRE-GAP-DETECTOR] Monitoring for potential documentation gaps"
        echo "⚡ [PRE-GAP-DETECTOR] Tool: $CLAUDE_TOOL, Context: installation workflow"

        # Check for common gap indicators in the working context
        if [[ -d ".claude/hooks" ]]; then
            # Check for MANIFEST consistency
            if [[ -f ".claude/hooks/MANIFEST.md" ]]; then
                MANIFEST_COUNT=$(grep -c "\.sh$" .claude/hooks/MANIFEST.md 2>/dev/null || echo "0")
                FILESYSTEM_COUNT=$(find .claude/hooks -name "*.sh" 2>/dev/null | wc -l | tr -d " ")

                if [[ "$MANIFEST_COUNT" != "$FILESYSTEM_COUNT" ]]; then
                    echo "⚠️  [PRE-GAP-DETECTOR] MANIFEST inconsistency detected ($MANIFEST_COUNT vs $FILESYSTEM_COUNT)"
                    echo "💡 [PRE-GAP-DETECTOR] Potential gap: Hook distribution documentation may be outdated"
                fi
            fi
        fi

        # Check for installation prerequisite documentation
        if [[ "$CLAUDE_TOOL" == "Bash" ]] && [[ "$*" =~ (install|setup|config) ]]; then
            echo "🔧 [PRE-GAP-DETECTOR] Installation command detected, validating prerequisites"

            # Common installation gap patterns
            if [[ ! -f "README.md" ]] && [[ ! -f "INSTALL.md" ]] && [[ ! -f "MCP-SETUP.md" ]]; then
                echo "⚠️  [PRE-GAP-DETECTOR] Gap: No installation documentation found"
            fi
        fi

        # Set environment variables for post-hook analysis
        export GAP_DETECTOR_CONTEXT="installation-workflow"
        export GAP_DETECTOR_TOOL="$CLAUDE_TOOL"
        export GAP_DETECTOR_TIMESTAMP="$(date +%s)"

        echo "✓ [PRE-GAP-DETECTOR] Pre-tool gap monitoring active"

        # Performance check - warn if approaching domain tier limit (20s)
        if [[ $SECONDS -gt 15 ]]; then
            echo "⚠️  [PRE-GAP-DETECTOR] Performance warning: Approaching domain tier limit (${SECONDS}s)"
        fi
    fi
fi

# Always exit successfully to allow tool execution
exit 0