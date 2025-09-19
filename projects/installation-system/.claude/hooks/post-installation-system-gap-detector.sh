#!/bin/bash
# post-installation-system-gap-detector.sh
# Classification: Domain (Private)
# Event: PostToolUse
# Purpose: Real-time installation gap analysis after tool execution
# Domain: installation-system
# Performance: 10-20s (domain tier)
# Exit codes: 0=success, 1=warning (gaps detected), 2=block (critical gaps)

set -e  # Exit on error

# Sprint 56 performance enforcement - Domain tier (10-20s)
# Using SECONDS for cross-platform compatibility
SECONDS=0

# Only proceed if pre-hook detected installation context
if [[ "$GAP_DETECTOR_CONTEXT" == "installation-workflow" ]]; then

    echo "🔍 [POST-GAP-DETECTOR] Analyzing tool execution results for documentation gaps"

    GAPS_DETECTED=0
    CRITICAL_GAPS=0

    # Analyze tool execution results for gap indicators
    case "$GAP_DETECTOR_TOOL" in
        "Read")
            # Check if user tried to read non-existent installation files
            if [[ "$CLAUDE_TOOL_EXIT_CODE" != "0" ]] && [[ "$CLAUDE_TOOL_STDERR" =~ (not found|does not exist|No such file) ]]; then
                if [[ "$CLAUDE_TOOL_ARGS" =~ (README|INSTALL|setup|config|\.md) ]]; then
                    echo "⚠️  [POST-GAP-DETECTOR] Gap: Missing expected installation documentation"
                    echo "📝 [POST-GAP-DETECTOR] File attempted: $CLAUDE_TOOL_ARGS"
                    echo "💡 [POST-GAP-DETECTOR] Recommendation: Create missing installation guide"
                    GAPS_DETECTED=$((GAPS_DETECTED + 1))
                fi
            fi

            # Check for configuration template issues
            if [[ "$CLAUDE_TOOL_STDOUT" =~ (\{\{.*\}\}|PLACEHOLDER|TODO|FIXME) ]]; then
                echo "⚠️  [POST-GAP-DETECTOR] Gap: Configuration template not properly configured"
                echo "💡 [POST-GAP-DETECTOR] Recommendation: Update template with actual values"
                GAPS_DETECTED=$((GAPS_DETECTED + 1))
            fi
            ;;

        "Write"|"Edit")
            # Check for installation file modifications without validation
            if [[ "$CLAUDE_TOOL_ARGS" =~ (\.json|config|setup) ]] && [[ "$CLAUDE_TOOL_EXIT_CODE" == "0" ]]; then
                echo "✅ [POST-GAP-DETECTOR] Installation configuration updated successfully"

                # Check if validation was performed
                if [[ ! "$CLAUDE_TOOL_STDOUT" =~ (valid|test|check) ]]; then
                    echo "⚠️  [POST-GAP-DETECTOR] Gap: Configuration change without validation step"
                    echo "💡 [POST-GAP-DETECTOR] Recommendation: Add validation checkpoint"
                    GAPS_DETECTED=$((GAPS_DETECTED + 1))
                fi
            fi
            ;;

        "Bash")
            # Analyze bash command results for installation issues
            if [[ "$CLAUDE_TOOL_EXIT_CODE" != "0" ]]; then
                # Check for common installation failure patterns
                if [[ "$CLAUDE_TOOL_STDERR" =~ (permission denied|command not found|No such file|cannot access) ]]; then
                    echo "🚨 [POST-GAP-DETECTOR] Critical Gap: Installation command failed"
                    echo "❌ [POST-GAP-DETECTOR] Error: $CLAUDE_TOOL_STDERR"
                    echo "💡 [POST-GAP-DETECTOR] Recommendation: Add prerequisite validation and clear error handling"
                    CRITICAL_GAPS=$((CRITICAL_GAPS + 1))
                fi
            fi

            # Check for successful installation without verification
            if [[ "$CLAUDE_TOOL_EXIT_CODE" == "0" ]] && [[ "$CLAUDE_TOOL_ARGS" =~ (install|setup|config) ]]; then
                echo "✅ [POST-GAP-DETECTOR] Installation command completed successfully"

                # Look for verification steps
                if [[ ! "$CLAUDE_TOOL_STDOUT" =~ (success|complete|ready|working) ]]; then
                    echo "⚠️  [POST-GAP-DETECTOR] Gap: Installation success not clearly indicated"
                    echo "💡 [POST-GAP-DETECTOR] Recommendation: Add clear success confirmation"
                    GAPS_DETECTED=$((GAPS_DETECTED + 1))
                fi
            fi
            ;;

        "Glob"|"Grep")
            # Check for search patterns indicating missing documentation
            if [[ "$CLAUDE_TOOL_EXIT_CODE" == "0" ]] && [[ -z "$CLAUDE_TOOL_STDOUT" ]]; then
                if [[ "$CLAUDE_TOOL_ARGS" =~ (install|setup|config|README) ]]; then
                    echo "⚠️  [POST-GAP-DETECTOR] Gap: Search for installation documentation returned no results"
                    echo "💡 [POST-GAP-DETECTOR] Recommendation: Create missing documentation or improve discoverability"
                    GAPS_DETECTED=$((GAPS_DETECTED + 1))
                fi
            fi
            ;;
    esac

    # Integration gap detection - check for cross-component issues
    if [[ -f ".obsidian/plugins/terminal/data.json" ]]; then
        # Check Terminal plugin configuration
        if grep -q "{{" ".obsidian/plugins/terminal/data.json" 2>/dev/null; then
            echo "⚠️  [POST-GAP-DETECTOR] Integration Gap: Obsidian Terminal plugin not properly configured"
            echo "💡 [POST-GAP-DETECTOR] Recommendation: Complete Terminal plugin template configuration"
            GAPS_DETECTED=$((GAPS_DETECTED + 1))
        fi
    fi

    # MCP server integration gap detection
    if [[ -f ".mcp.json" ]] && [[ "$GAP_DETECTOR_TOOL" == "Read" ]]; then
        if [[ "$CLAUDE_TOOL_STDOUT" =~ ("apiKey": "",|"server": "",) ]]; then
            echo "⚠️  [POST-GAP-DETECTOR] Integration Gap: MCP server configuration incomplete"
            echo "💡 [POST-GAP-DETECTOR] Recommendation: Complete MCP server setup (see MCP-SETUP.md)"
            GAPS_DETECTED=$((GAPS_DETECTED + 1))
        fi
    fi

    # Performance check - warn if approaching domain tier limit (20s)
    if [[ $SECONDS -gt 15 ]]; then
        echo "⚠️  [POST-GAP-DETECTOR] Performance warning: Approaching domain tier limit (${SECONDS}s)"
    fi

    # Continuous improvement feedback integration
    echo "📊 [POST-GAP-DETECTOR] Gap Analysis Summary:"
    echo "   • Gaps detected: $GAPS_DETECTED"
    echo "   • Critical gaps: $CRITICAL_GAPS"
    echo "   • Tool analyzed: $GAP_DETECTOR_TOOL"
    echo "   • Context: installation-system workflow"
    echo "   • Performance: ${SECONDS}s (domain tier limit: 20s)"

    # Clean up environment variables
    unset GAP_DETECTOR_CONTEXT GAP_DETECTOR_TOOL GAP_DETECTOR_TIMESTAMP

    # Exit with appropriate code
    if [[ "$CRITICAL_GAPS" -gt 0 ]]; then
        echo "🚨 [POST-GAP-DETECTOR] Critical gaps require immediate attention"
        echo "💡 [POST-GAP-DETECTOR] Consider activating installation-system-gap-detector agent for detailed analysis"
        exit 2  # Block for critical gaps
    elif [[ "$GAPS_DETECTED" -gt 0 ]]; then
        echo "⚠️  [POST-GAP-DETECTOR] Documentation gaps detected - improvement opportunities available"
        echo "💡 [POST-GAP-DETECTOR] Consider reviewing installation workflow documentation"
        exit 1  # Warning for non-critical gaps
    else
        echo "✅ [POST-GAP-DETECTOR] No documentation gaps detected in this workflow"
    fi
fi

# Default success if not in installation context
exit 0