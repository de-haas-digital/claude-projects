#!/bin/bash

# Performance Validation Script
# Sprint 11: CLAUDE.md Optimization
# Purpose: Validate performance improvements and functionality after migration

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Get the framework root directory
FRAMEWORK_ROOT="$HOME/GitHub/claude-projects"
if [ ! -d "$FRAMEWORK_ROOT" ]; then
    echo -e "${RED}Error: Framework root not found at $FRAMEWORK_ROOT${NC}"
    exit 1
fi

cd "$FRAMEWORK_ROOT"

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${BLUE}   CLAUDE.md Performance Validation${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo

# Initialize counters
TESTS_PASSED=0
TESTS_FAILED=0
TESTS_WARNING=0

# Function to run a test
run_test() {
    local test_name=$1
    local test_command=$2
    local expected_result=$3

    echo -n "  $test_name... "

    if eval "$test_command"; then
        echo -e "${GREEN}✓ PASS${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
        return 0
    else
        if [ "$expected_result" = "warning" ]; then
            echo -e "${YELLOW}⚠ WARNING${NC}"
            TESTS_WARNING=$((TESTS_WARNING + 1))
            return 1
        else
            echo -e "${RED}✗ FAIL${NC}"
            TESTS_FAILED=$((TESTS_FAILED + 1))
            return 1
        fi
    fi
}

# Section 1: File Size Analysis
echo -e "${CYAN}1. File Size Analysis${NC}"
echo "─────────────────────────────────"

# Check master CLAUDE.md
if [ -f "CLAUDE.md" ]; then
    MASTER_LINES=$(wc -l < CLAUDE.md)
    MASTER_SIZE=$(du -h CLAUDE.md | cut -f1)
    echo "  Master CLAUDE.md: $MASTER_LINES lines ($MASTER_SIZE)"

    # Check if optimized (should be around 275 lines)
    if [ "$MASTER_LINES" -lt 300 ]; then
        echo -e "  ${GREEN}✓ Optimized size achieved${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    elif [ "$MASTER_LINES" -lt 400 ]; then
        echo -e "  ${YELLOW}⚠ Partially optimized${NC}"
        TESTS_WARNING=$((TESTS_WARNING + 1))
    else
        echo -e "  ${RED}✗ Not optimized (>400 lines)${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
else
    echo -e "  ${RED}✗ Master CLAUDE.md not found${NC}"
    TESTS_FAILED=$((TESTS_FAILED + 1))
fi

# Check domain configurations
echo
echo "  Domain configurations:"
TOTAL_DOMAIN_LINES=0
for domain_path in projects/*/; do
    if [ -d "$domain_path" ]; then
        domain_name=$(basename "$domain_path")

        if [ -f "$domain_path/CLAUDE.md" ]; then
            domain_lines=$(wc -l < "$domain_path/CLAUDE.md")
            TOTAL_DOMAIN_LINES=$((TOTAL_DOMAIN_LINES + domain_lines))

            if [ "$domain_lines" -le 10 ]; then
                echo -e "    $domain_name: ${GREEN}$domain_lines lines ✓${NC}"
            elif [ "$domain_lines" -le 30 ]; then
                echo -e "    $domain_name: ${YELLOW}$domain_lines lines ⚠${NC}"
            else
                echo -e "    $domain_name: ${RED}$domain_lines lines ✗${NC}"
            fi
        fi
    fi
done

# Total reduction calculation
if [ -f "CLAUDE.md" ]; then
    TOTAL_LINES=$((MASTER_LINES + TOTAL_DOMAIN_LINES))
    echo
    echo "  Total configuration lines: $TOTAL_LINES"

    if [ "$TOTAL_LINES" -lt 350 ]; then
        echo -e "  ${GREEN}✓ Target reduction achieved (<350 lines)${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    else
        echo -e "  ${YELLOW}⚠ Partial reduction ($TOTAL_LINES lines)${NC}"
        TESTS_WARNING=$((TESTS_WARNING + 1))
    fi
fi

# Section 2: Version Detection
echo
echo -e "${CYAN}2. Version Detection${NC}"
echo "─────────────────────────────────"

# Check master version
if [ -f "CLAUDE.md" ]; then
    if grep -q "**Version**: 4.0" CLAUDE.md; then
        echo -e "  Master version: ${GREEN}4.0 ✓${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    elif grep -q "Framework Version:" CLAUDE.md; then
        VERSION=$(grep "Framework Version:" CLAUDE.md | cut -d: -f2 | xargs)
        echo -e "  Master version: ${YELLOW}$VERSION (legacy)${NC}"
        TESTS_WARNING=$((TESTS_WARNING + 1))
    else
        echo -e "  Master version: ${RED}Unknown ✗${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
fi

# Check domain versions
for domain_path in projects/*/; do
    if [ -f "$domain_path/CLAUDE.md" ]; then
        domain_name=$(basename "$domain_path")

        if grep -q "**Version**: 4.0" "$domain_path/CLAUDE.md"; then
            echo -e "  $domain_name version: ${GREEN}4.0 ✓${NC}"
        else
            echo -e "  $domain_name version: ${YELLOW}Legacy${NC}"
        fi
    fi
done

# Section 3: Structure Validation
echo
echo -e "${CYAN}3. Structure Validation${NC}"
echo "─────────────────────────────────"

run_test "Master CLAUDE.md exists" "[ -f 'CLAUDE.md' ]"
run_test "Projects directory exists" "[ -d 'projects' ]"
run_test ".claude directory exists" "[ -d '.claude' ]"
run_test "At least one domain configured" "[ $(find projects -name 'CLAUDE.md' | wc -l) -gt 0 ]"

# Check for STATUS.md files (new format)
STATUS_COUNT=$(find projects -name "STATUS.md" -type f | wc -l)
if [ "$STATUS_COUNT" -gt 0 ]; then
    echo -e "  Found $STATUS_COUNT STATUS.md file(s): ${GREEN}New format detected ✓${NC}"
    TESTS_PASSED=$((TESTS_PASSED + 1))
else
    echo -e "  No STATUS.md files found: ${YELLOW}Legacy format${NC}"
    TESTS_WARNING=$((TESTS_WARNING + 1))
fi

# Section 4: Content Validation
echo
echo -e "${CYAN}4. Content Validation${NC}"
echo "─────────────────────────────────"

# Check for required sections in master
if [ -f "CLAUDE.md" ]; then
    run_test "Core Architecture section" "grep -q '## Core Architecture\\|## .* Architecture' CLAUDE.md"
    run_test "Project Structure section" "grep -q '## Project Structure\\|## .* Project' CLAUDE.md"
    run_test "Domain Registry section" "grep -q '## .* Domain' CLAUDE.md"
    run_test "Standards section" "grep -q '## .* Standard' CLAUDE.md"
fi

# Section 5: Performance Metrics
echo
echo -e "${CYAN}5. Performance Metrics${NC}"
echo "─────────────────────────────────"

# Simple load time test using time command
if [ -f "CLAUDE.md" ]; then
    echo -n "  Testing file read performance... "

    # Time reading the file 100 times
    START=$(date +%s%N)
    for i in {1..100}; do
        cat CLAUDE.md > /dev/null 2>&1
    done
    END=$(date +%s%N)

    # Calculate average time in milliseconds
    ELAPSED=$(( (END - START) / 1000000 ))
    AVG_TIME=$(( ELAPSED / 100 ))

    if [ "$AVG_TIME" -lt 5 ]; then
        echo -e "${GREEN}$AVG_TIME ms average ✓${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    elif [ "$AVG_TIME" -lt 10 ]; then
        echo -e "${YELLOW}$AVG_TIME ms average ⚠${NC}"
        TESTS_WARNING=$((TESTS_WARNING + 1))
    else
        echo -e "${RED}$AVG_TIME ms average ✗${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
fi

# Section 6: Functionality Tests
echo
echo -e "${CYAN}6. Functionality Tests${NC}"
echo "─────────────────────────────────"

# Check hook directories
run_test "Framework hooks directory" "[ -d '.claude/hooks' ]"
run_test "Hook files exist" "[ $(find .claude/hooks -name '*.sh' | wc -l) -gt 0 ]"

# Check agents directory
run_test "Agents directory exists" "[ -d '.claude/agents' ]"
run_test "Agent files exist" "[ $(find .claude/agents -name '*.md' | wc -l) -gt 0 ]"

# Check output-styles
run_test "Output-styles directory" "[ -d '.claude/output-styles' ]"
run_test "Style files exist" "[ $(find .claude/output-styles -name '*.md' | wc -l) -gt 0 ]"

# Check commands
run_test "Commands directory exists" "[ -d '.claude/commands' ]"

# Summary Report
echo
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${BLUE}           Validation Summary${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo

# Calculate total tests
TOTAL_TESTS=$((TESTS_PASSED + TESTS_FAILED + TESTS_WARNING))

# Display results with colors
echo -e "  ${GREEN}Passed:${NC}  $TESTS_PASSED / $TOTAL_TESTS"
echo -e "  ${YELLOW}Warning:${NC} $TESTS_WARNING / $TOTAL_TESTS"
echo -e "  ${RED}Failed:${NC}  $TESTS_FAILED / $TOTAL_TESTS"
echo

# Overall status
if [ "$TESTS_FAILED" -eq 0 ]; then
    if [ "$TESTS_WARNING" -eq 0 ]; then
        echo -e "${GREEN}✓ All tests passed! Migration successful.${NC}"
        EXIT_CODE=0
    else
        echo -e "${YELLOW}⚠ Migration complete with warnings.${NC}"
        echo "  Review warnings above for potential issues."
        EXIT_CODE=0
    fi
else
    echo -e "${RED}✗ Migration validation failed!${NC}"
    echo "  $TESTS_FAILED critical test(s) failed."
    echo "  Review errors above and consider rollback."
    EXIT_CODE=1
fi

echo
echo "Report generated: $(date)"
echo

exit $EXIT_CODE