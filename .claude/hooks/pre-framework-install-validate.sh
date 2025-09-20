#!/bin/bash
# pre-framework-install-validate.sh
# Classification: Framework (Public)
# Event: PreToolUse
# Purpose: Environment prerequisite validation for installation testing
# Domain: framework
# Performance: 15-20 seconds target (45s maximum allowed)
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Cross-platform timeout function
run_with_timeout() {
    local timeout_duration=$1
    shift

    # Check if gtimeout is available (GNU coreutils)
    if command -v gtimeout >/dev/null 2>&1; then
        gtimeout "$timeout_duration" "$@"
    elif command -v timeout >/dev/null 2>&1; then
        timeout "$timeout_duration" "$@"
    else
        # Fallback: run without timeout on macOS without GNU coreutils
        "$@"
    fi
}

# Sprint 56 timeout enforcement - allow 45 seconds as requested, but optimize for 15-20s
run_with_timeout 45 bash -c '

# Early exit for non-installation operations
if [[ "${CLAUDE_OPERATION:-}" != *"install"* ]] && [[ "${CLAUDE_COMMAND:-}" != *"install"* ]] && [[ "${PWD}" != *"installation"* ]]; then
    if ! echo "${CLAUDE_CONTEXT:-}" | grep -qi "install\|setup\|configure"; then
        echo "ℹ️ Non-installation operation detected - skipping install validation"
        exit 0
    fi
fi

# Installation operation detected - proceeding with validation
echo "🔍 Installation environment validation starting..."

# Performance-optimized validation with sub-timeouts
VALIDATION_START=$(date +%s)

# Phase 1: Critical System Prerequisites (5 seconds)
echo "📋 Phase 1: System Prerequisites"
{
    # Claude Code validation
    if ! command -v claude >/dev/null 2>&1; then
        echo "❌ BLOCKER: Claude Code not found in PATH"
        echo "   Resolution: Install Claude Code from https://claude.ai/download"
        exit 2
    fi

    # Node.js validation (18+ required)
    if ! command -v node >/dev/null 2>&1; then
        echo "❌ BLOCKER: Node.js not found"
        echo "   Resolution: Install Node.js 18+ from https://nodejs.org"
        exit 2
    fi

    NODE_VERSION=$(node --version 2>/dev/null | sed "s/v//" | cut -d. -f1)
    if [[ $NODE_VERSION -lt 18 ]]; then
        echo "❌ BLOCKER: Node.js version $NODE_VERSION < 18 (required)"
        echo "   Resolution: Upgrade to Node.js 18+ from https://nodejs.org"
        exit 2
    fi

    # Python validation (3.10+ for MCP servers)
    if ! command -v python3 >/dev/null 2>&1; then
        echo "⚠️  WARNING: Python3 not found - MCP servers may not work"
        echo "   Resolution: Install Python 3.10+ for full functionality"
    else
        PYTHON_VERSION=$(python3 --version 2>/dev/null | sed "s/Python //" | cut -d. -f1,2)
        if ! python3 -c "import sys; exit(0 if sys.version_info >= (3, 10) else 1)" 2>/dev/null; then
            echo "⚠️  WARNING: Python $PYTHON_VERSION < 3.10 - MCP servers may fail"
            echo "   Resolution: Upgrade to Python 3.10+ for MCP compatibility"
        fi
    fi

    # Git validation
    if ! command -v git >/dev/null 2>&1; then
        echo "❌ BLOCKER: Git not found"
        echo "   Resolution: Install Git from https://git-scm.com"
        exit 2
    fi

    echo "✅ System prerequisites validated"
} || {
    echo "❌ CRITICAL: System prerequisite validation failed"
    exit 2
}

# Phase 2: Environment Readiness (8 seconds)
echo "🔧 Phase 2: Environment Configuration"
{
    # HOME directory write access
    if ! touch ~/.test_install_access 2>/dev/null; then
        echo "❌ BLOCKER: Cannot write to home directory"
        echo "   Resolution: Check permissions for $HOME directory"
        exit 2
    fi
    rm ~/.test_install_access 2>/dev/null

    # PATH configuration check
    if [[ ":$PATH:" != *":$(npm config get prefix)/bin:"* ]] && [[ ":$PATH:" != *":~/.local/bin:"* ]]; then
        echo "⚠️  WARNING: NPM global packages may not be in PATH"
        echo "   Resolution: Add $(npm config get prefix)/bin to PATH"
    fi

    # Network connectivity (critical for installation)
    if ! curl -s --connect-timeout 3 https://registry.npmjs.org/ >/dev/null 2>&1; then
        echo "❌ BLOCKER: Cannot reach NPM registry"
        echo "   Resolution: Check internet connection and firewall settings"
        exit 2
    fi

    # Memory availability check
    case "$(uname)" in
        Darwin)
            AVAILABLE_MB=$(vm_stat | grep "Pages free" | awk "{print \$3 * 4096 / 1024 / 1024}" | cut -d. -f1)
            ;;
        Linux)
            AVAILABLE_MB=$(free -m | awk "/^Mem:/ {print \$7}")
            ;;
        *)
            AVAILABLE_MB=2048  # Assume sufficient on other systems
            ;;
    esac

    if [[ $AVAILABLE_MB -lt 1024 ]]; then
        echo "⚠️  WARNING: Low available memory (${AVAILABLE_MB}MB < 1GB)"
        echo "   Resolution: Close other applications to free memory"
    fi

    echo "✅ Environment configuration validated"
} || {
    echo "❌ CRITICAL: Environment configuration validation failed"
    exit 2
}

# Phase 3: Installation Context Analysis (5 seconds)
echo "📁 Phase 3: Installation Context"
{
    # Detect if we are in a claude-projects framework
    if [[ -f "CLAUDE.md" ]] && [[ -d ".claude" ]]; then
        echo "ℹ️  Framework installation context detected"

        # Check for existing installation conflicts
        if [[ -f ".mcp.json" ]] && [[ -s ".mcp.json" ]]; then
            echo "⚠️  WARNING: Existing MCP configuration found"
            echo "   Resolution: Backup .mcp.json before proceeding"
        fi

        # Validate framework structure
        if [[ ! -d ".claude/agents" ]] || [[ ! -d ".claude/output-styles" ]]; then
            echo "⚠️  WARNING: Incomplete framework structure"
            echo "   Resolution: Reinstall framework components"
        fi
    else
        echo "ℹ️  Standalone installation context"
    fi

    # Check for common installation conflicts
    if [[ -f "package-lock.json" ]] && [[ ! -f "package.json" ]]; then
        echo "⚠️  WARNING: Orphaned package-lock.json detected"
        echo "   Resolution: Remove package-lock.json or create package.json"
    fi

    echo "✅ Installation context analyzed"
} || {
    echo "❌ Installation context analysis failed"
    exit 1  # Warning level - do not block
}

# Integration with environment-checker agent for comprehensive analysis
echo "🤖 Phase 4: Comprehensive Environment Analysis"
if [[ -f "/Users/stephan/GitHub/claude-projects/.claude/agents/installation-system-environment-checker.md" ]]; then
    echo "ℹ️  Environment-checker agent available for detailed analysis"
    echo "   Recommendation: Run full environment validation if issues persist"
else
    echo "⚠️  Environment-checker agent not found - basic validation only"
fi

# Performance tracking and final validation
VALIDATION_END=$(date +%s)
DURATION=$((VALIDATION_END - VALIDATION_START))

echo "⏱️  Validation completed in ${DURATION}s"

if [[ $DURATION -gt 20 ]]; then
    echo "⚠️  WARNING: Validation took longer than optimal (${DURATION}s > 20s)"
fi

echo "✅ Installation environment validation completed successfully"
echo "🚀 System ready for installation testing"

' # End of timeout block

exit 0  # Success