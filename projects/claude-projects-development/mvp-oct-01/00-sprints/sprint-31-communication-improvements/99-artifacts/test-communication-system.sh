#!/bin/bash

# Test Communication System Components
# Sprint 31 - Communication Domain Improvements

set -e

echo "=== Communication Domain System Test ==="
echo
echo "Testing Date: $(date)"
echo "Test Location: projects/communication"
echo

# Color codes for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counters
TESTS=0
PASSED=0
FAILED=0

# Test function
test_component() {
    local test_name="$1"
    local test_command="$2"
    TESTS=$((TESTS + 1))

    echo -n "Testing $test_name... "
    if eval "$test_command" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ PASS${NC}"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}✗ FAIL${NC}"
        FAILED=$((FAILED + 1))
        echo "  Command: $test_command"
    fi
}

# Change to communication domain
cd "$(dirname "$0")/../../../../../communication"

echo "1. Component Structure Tests"
echo "----------------------------"

test_component "Project directory exists" "[ -d . ]"
test_component ".claude directory exists" "[ -d .claude ]"
test_component "docs directory exists" "[ -d docs ]"
test_component "Templates directory exists" "[ -d 01-templates ]"
test_component "MCP configuration exists" "[ -f .mcp.json ]"
test_component "CLAUDE.md exists" "[ -f CLAUDE.md ]"
test_component "README.md exists" "[ -f README.md ]"

echo
echo "2. Agent Tests"
echo "-------------"

test_component "Agents directory exists" "[ -d .claude/agents ]"
test_component "communication-editorial-validator exists" "[ -f .claude/agents/communication-editorial-validator.md ]"
test_component "communication-message-optimizer exists" "[ -f .claude/agents/communication-message-optimizer.md ]"
test_component "communication-readme-architect exists" "[ -f .claude/agents/communication-readme-architect.md ]"
test_component "communication-research-integrator exists" "[ -f .claude/agents/communication-research-integrator.md ]"
test_component "communication-segment-analyzer exists" "[ -f .claude/agents/communication-segment-analyzer.md ]"

# Check YAML frontmatter
test_component "Agents have domain field" "grep -q 'domain: communication' .claude/agents/communication-readme-architect.md"
test_component "Agents have type field" "grep -q 'type: subagent' .claude/agents/communication-readme-architect.md"

echo
echo "3. Hook Tests"
echo "------------"

test_component "Hooks directory exists" "[ -d .claude/hooks ]"
test_component "pre-communication-segment-check exists" "[ -f .claude/hooks/pre-communication-segment-check.sh ]"
test_component "pre-framework-communication-template-selector exists" "[ -f .claude/hooks/pre-framework-communication-template-selector.sh ]"
test_component "post-framework-communication-quality-gate exists" "[ -f .claude/hooks/post-framework-communication-quality-gate.sh ]"
test_component "post-communication-message-bus-relay exists" "[ -f .claude/hooks/post-communication-message-bus-relay.sh ]"

# Check hook permissions
test_component "Hooks are executable" "[ -x .claude/hooks/pre-communication-segment-check.sh ]"

echo
echo "4. Command Tests"
echo "---------------"

test_component "Commands directory exists" "[ -d .claude/commands ]"
test_component "generate-messaging command exists" "[ -f .claude/commands/generate-messaging.md ]"
test_component "message-test command exists" "[ -f .claude/commands/message-test.md ]"
test_component "optimize-content command exists" "[ -f .claude/commands/optimize-content.md ]"
test_component "segment-analyzer command exists" "[ -f .claude/commands/segment-analyzer.md ]"

echo
echo "5. Output Style Tests"
echo "--------------------"

test_component "Output-styles directory exists" "[ -d .claude/output-styles ]"
test_component "communication output-style exists" "[ -f .claude/output-styles/communication.md ]"
test_component "Output-style has YAML frontmatter" "grep -q '^name: communication' .claude/output-styles/communication.md"
test_component "Output-style has domain field" "grep -q 'domain: communication' .claude/output-styles/communication.md"

echo
echo "6. Configuration Tests"
echo "---------------------"

test_component "settings.json exists" "[ -f .claude/settings.json ]"
test_component "settings.local.json exists" "[ -f .claude/settings.local.json ]"
test_component "MCP server configured" "grep -q 'claude-api' .mcp.json"
test_component "Output-style configured" "grep -q 'outputStyle.*communication' .claude/settings.local.json"

echo
echo "7. Integration Tests"
echo "-------------------"

# Check that components aren't in framework location
test_component "No communication hooks in framework" "! ls ../../.claude/hooks/pre-communication-*.sh 2>/dev/null"
test_component "No communication commands in framework" "! ls ../../.claude/commands/*message*.md 2>/dev/null"

# Check documentation structure
test_component "docs directory (not DOCUMENTATION)" "[ -d docs ] && ! [ -d DOCUMENTATION ]"

echo
echo "================================="
echo "Test Results Summary"
echo "================================="
echo -e "Total Tests: $TESTS"
echo -e "Passed: ${GREEN}$PASSED${NC}"
echo -e "Failed: ${RED}$FAILED${NC}"
echo

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ ALL TESTS PASSED!${NC}"
    echo "The communication domain is properly configured."
    exit 0
else
    echo -e "${RED}✗ SOME TESTS FAILED${NC}"
    echo "Please review the failed tests above."
    exit 1
fi