#!/bin/bash
# post-installation-system-verify.sh
# Classification: Framework (Public)
# Event: PostToolUse
# Purpose: Installation success validation and end-to-end functionality verification
# Domain: installation-system
# Performance: 15-20s (complex validation workflows allowed)
# Exit codes: 0=success (non-blocking, signals only), 1=warning, 2=block

set -e  # Exit on error

# Function to run commands with optional timeout
run_with_timeout() {
    local timeout_val=$1
    shift

    if command -v gtimeout >/dev/null 2>&1; then
        gtimeout "$timeout_val" "$@"
    elif command -v timeout >/dev/null 2>&1; then
        timeout "$timeout_val" "$@"
    else
        # No timeout available - run without timeout
        "$@"
    fi
}

# Main verification wrapped with timeout
run_with_timeout 20 bash << 'EOF'

# Installation verification script - completes Installation-as-Testing validation cycle
echo "🔍 Post-Install Verification: Starting comprehensive installation validation..."

# Constants
FRAMEWORK_ROOT="/Users/stephan/GitHub/claude-projects"
VALIDATION_LOG="/tmp/claude-install-verify-$(date +%s).log"
CURRENT_DIR="$(pwd)"

# Initialize validation tracking
VALIDATION_PASSED=true
WARNINGS_COUNT=0
CRITICAL_ISSUES=0

# Function to log validation results
log_validation() {
    local level="$1"
    local message="$2"
    echo "[$level] $(date "+%Y-%m-%d %H:%M:%S") $message" | tee -a "$VALIDATION_LOG"

    case "$level" in
        "WARNING")
            WARNINGS_COUNT=$((WARNINGS_COUNT + 1))
            ;;
        "ERROR"|"CRITICAL")
            CRITICAL_ISSUES=$((CRITICAL_ISSUES + 1))
            VALIDATION_PASSED=false
            ;;
    esac
}

# Function to check if we are in installation context
is_installation_context() {
    # Check for installation-related tool usage or file operations
    if [[ "$CURRENT_DIR" == *"claude-projects"* ]] && [[ -f "$FRAMEWORK_ROOT/.claude/settings.json" ]]; then
        return 0
    fi

    # Check for recent installation indicators
    if [[ -f "/tmp/claude-installation-in-progress" ]] || [[ -f "$FRAMEWORK_ROOT/.installation-recent" ]]; then
        return 0
    fi

    # Check if this is a fresh installation (no prior validation runs)
    if [[ ! -f "$FRAMEWORK_ROOT/.claude/hooks/.last-validation" ]]; then
        return 0
    fi

    # Check if installation components were recently modified
    local recent_install_activity=$(find "$FRAMEWORK_ROOT/.claude" -name "*.json" -o -name "*.md" -newer "$FRAMEWORK_ROOT/.claude/hooks/.last-validation" 2>/dev/null | wc -l)
    if [[ $recent_install_activity -gt 0 ]]; then
        return 0
    fi

    return 1
}

# Early exit if not in installation context
if ! is_installation_context; then
    echo "ℹ️  Not in installation context - skipping verification"
    exit 0
fi

log_validation "INFO" "Starting post-installation verification in installation context"

# Phase 1: Installation Completeness Validation
echo "📁 Phase 1: Validating installation completeness..."

# Core directory structure validation
for dir in ".claude/agents" ".claude/hooks" ".claude/output-styles" ".claude/commands" "projects" "ops"; do
    if [[ -d "$FRAMEWORK_ROOT/$dir" ]]; then
        log_validation "SUCCESS" "Directory structure: $dir exists"
    else
        log_validation "WARNING" "Directory missing: $dir"
    fi
done

# Critical configuration files
for file in ".claude/settings.json" ".mcp.json" "CLAUDE.md"; do
    if [[ -f "$FRAMEWORK_ROOT/$file" ]]; then
        log_validation "SUCCESS" "Configuration file: $file exists"
    else
        log_validation "ERROR" "Critical file missing: $file"
    fi
done

# Phase 2: Component Integration Testing
echo "🔗 Phase 2: Testing component integrations..."

# MCP server connectivity test (non-blocking)
# Use subshell with timeout for MCP test
(
    if command -v gtimeout >/dev/null 2>&1; then
        gtimeout 3 bash -c 'curl -s -f http://localhost:3000/health'
    elif command -v timeout >/dev/null 2>&1; then
        timeout 3 bash -c 'curl -s -f http://localhost:3000/health'
    else
        curl -s -f --max-time 3 http://localhost:3000/health
    fi
) >/dev/null 2>&1

if [[ $? -eq 0 ]]; then
    log_validation "SUCCESS" "MCP server integration verified"
else
    log_validation "WARNING" "MCP server not accessible (may not be running)"
fi

# Claude API MCP server validation with secure key management
if [[ -f "$FRAMEWORK_ROOT/.mcp.json" ]] || [[ -f "$FRAMEWORK_ROOT/.mcp.template.json" ]]; then
    # Check if the claude-api MCP server is configured
    if jq -e '.mcpServers."claude-api"' "$FRAMEWORK_ROOT/.mcp.json" >/dev/null 2>&1 || \
       jq -e '.mcpServers."claude-api"' "$FRAMEWORK_ROOT/.mcp.template.json" >/dev/null 2>&1; then
        log_validation "SUCCESS" "Claude API MCP server configured"

        # Check for secure key storage (new system)
        if [[ -f "$HOME/.claude-projects/secrets/keys.json" ]]; then
            log_validation "SUCCESS" "🔐 Secure key storage detected - API keys protected"
        elif [[ -n "${CLAUDE_API_KEY:-}" ]]; then
            log_validation "WARNING" "Using environment variable - consider secure storage"
            echo "   ℹ️  Run /secure-setup-guide for secure key management"
        elif jq -e '.mcpServers."claude-api".env.CLAUDE_API_KEY' "$FRAMEWORK_ROOT/.mcp.json" >/dev/null 2>&1; then
            local key_value=$(jq -r '.mcpServers."claude-api".env.CLAUDE_API_KEY' "$FRAMEWORK_ROOT/.mcp.json")
            if [[ "$key_value" == "{{CLAUDE_API_KEY}}" ]]; then
                log_validation "SUCCESS" "Using secure template placeholder"
                if [[ ! -f "$HOME/.claude-projects/secrets/keys.json" ]]; then
                    log_validation "WARNING" "No secure keys configured yet"
                    echo "   ℹ️  Run: /secure-setup-guide to set up your API key"
                fi
            elif [[ -n "$key_value" && "$key_value" != "null" && "$key_value" != "" ]]; then
                log_validation "CRITICAL" "⚠️  API key exposed in .mcp.json - SECURITY RISK"
                echo "   🔐 URGENT: Run /secure-setup-guide to migrate to secure storage"
                echo "   🔐 Then remove key from .mcp.json"
            else
                log_validation "WARNING" "Claude API MCP server needs configuration"
                echo "   ℹ️  Run: /secure-setup-guide to set up your API key securely"
            fi
        else
            log_validation "WARNING" "Claude API MCP server needs secure key setup"
            echo "   ℹ️  Run: /secure-setup-guide to configure your API key"
            echo "   ℹ️  Get your key from: https://console.anthropic.com/"
        fi
    else
        log_validation "INFO" "Claude API MCP server not configured"
        echo "   ℹ️  Optional: Needed for deep-research and other advanced agents"
    fi
else
    log_validation "WARNING" "No MCP configuration files found"
fi

# Obsidian Terminal plugin validation
if [[ -f "$FRAMEWORK_ROOT/.obsidian/plugins/terminal/data.json" ]]; then
    log_validation "SUCCESS" "Obsidian Terminal plugin configuration detected"

    # Validate configuration integrity
    if [[ -s "$FRAMEWORK_ROOT/.obsidian/plugins/terminal/data.json" ]]; then
        log_validation "SUCCESS" "Terminal plugin data.json has content"
    else
        log_validation "WARNING" "Terminal plugin data.json is empty"
    fi
else
    log_validation "WARNING" "Obsidian Terminal plugin not configured"
    echo "   💡 TIP: Install Terminal plugin in Obsidian for enhanced workflow"
fi

# Claude Code framework access validation
if [[ -f "$FRAMEWORK_ROOT/.claude/agents/installation-system-validator.md" ]]; then
    log_validation "SUCCESS" "Installation-system agents accessible"
else
    log_validation "WARNING" "Installation-system agents not found"
fi

# Phase 3: Performance Baseline Establishment
echo "⚡ Phase 3: Establishing performance baselines..."

# Agent accessibility test
AGENT_COUNT=$(find "$FRAMEWORK_ROOT/.claude/agents" -name "*.md" 2>/dev/null | wc -l)
if [[ $AGENT_COUNT -gt 0 ]]; then
    log_validation "SUCCESS" "Agents available: $AGENT_COUNT agents detected"
else
    log_validation "WARNING" "No agents detected in framework"
fi

# Hook system validation
HOOK_COUNT=$(find "$FRAMEWORK_ROOT/.claude/hooks" -name "*.sh" -executable 2>/dev/null | wc -l)
if [[ $HOOK_COUNT -gt 0 ]]; then
    log_validation "SUCCESS" "Hook system operational: $HOOK_COUNT hooks available"
else
    log_validation "WARNING" "No executable hooks detected"
fi

# Phase 4: Integration with Installation-Validator Agent Signal
echo "🎯 Phase 4: Generating installation-validator integration signals..."

# Create validation state file for installation-validator agent
VALIDATION_STATE_FILE="$FRAMEWORK_ROOT/.claude/hooks/.validation-state.json"
cat > "$VALIDATION_STATE_FILE" << JSONEOF
{
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "validation_type": "post-install-verify-hook",
  "validation_passed": $VALIDATION_PASSED,
  "warnings_count": $WARNINGS_COUNT,
  "critical_issues": $CRITICAL_ISSUES,
  "components_validated": [
    "directory_structure",
    "configuration_files",
    "mcp_server_integration",
    "obsidian_terminal_plugin",
    "agent_system",
    "hook_system"
  ],
  "performance_baseline": {
    "agents_available": $AGENT_COUNT,
    "hooks_available": $HOOK_COUNT,
    "validation_duration": "$(date +%s)"
  },
  "recommendations": {
    "use_installation_validator": true,
    "comprehensive_validation_needed": $([ $CRITICAL_ISSUES -gt 0 ] && echo true || echo false),
    "monitoring_required": $([ $WARNINGS_COUNT -gt 2 ] && echo true || echo false)
  }
}
JSONEOF

log_validation "SUCCESS" "Validation state file created for installation-validator integration"

# Phase 5: Success/Failure Signal Generation
echo "📊 Phase 5: Generating final validation report..."

# Update last validation timestamp
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$FRAMEWORK_ROOT/.claude/hooks/.last-validation"

# Generate comprehensive signal for integration
if [[ $VALIDATION_PASSED == true ]]; then
    if [[ $WARNINGS_COUNT -eq 0 ]]; then
        log_validation "SUCCESS" "🎉 Installation verification PASSED with no warnings"
        echo "✅ INSTALLATION SUCCESS: All components validated successfully"
        echo "📋 Recommendation: Installation is complete and ready for use"
    else
        log_validation "SUCCESS" "✅ Installation verification PASSED with $WARNINGS_COUNT warnings"
        echo "⚠️  INSTALLATION SUCCESS: Core functionality verified, minor issues detected"
        echo "📋 Recommendation: Use installation-validator agent for comprehensive assessment"
    fi
else
    log_validation "ERROR" "❌ Installation verification FAILED with $CRITICAL_ISSUES critical issues"
    echo "🚨 INSTALLATION ISSUES: Critical problems detected requiring attention"
    echo "📋 Recommendation: MANDATORY use of installation-validator agent for remediation"
fi

# Final integration signal
echo "🔧 Integration Signal: installation-validator agent integration data available in:"
echo "   📄 Validation log: $VALIDATION_LOG"
echo "   📄 State file: $VALIDATION_STATE_FILE"
echo "   📄 Framework location: $FRAMEWORK_ROOT"

# Continuous improvement feedback
if [[ $CRITICAL_ISSUES -gt 0 ]] || [[ $WARNINGS_COUNT -gt 2 ]]; then
    echo "🔄 Continuous Improvement: Consider triggering installation-system gap-detector for:"
    echo "   - Documentation improvement opportunities"
    echo "   - Installation process enhancement"
    echo "   - User experience optimization"
fi

echo "🏁 Post-install verification completed in installation context"

EOF

# Non-blocking exit strategy - always signal success for hook chain continuation
# but provide comprehensive information for installation-validator integration
exit 0