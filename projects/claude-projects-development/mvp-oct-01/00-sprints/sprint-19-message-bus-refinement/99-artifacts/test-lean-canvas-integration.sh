#!/bin/bash
# test-lean-canvas-integration.sh - Test lean-canvas to deep-research message bus flow

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"
LEAN_CANVAS_DIR="$HOME/GitHub/claude-projects/projects/lean-canvas"
TEST_PROJECT="test-startup-$(date +%s)"
TEST_ID="test-$(date +%s)"

echo "🧪 Lean-Canvas Message Bus Integration Test"
echo "==========================================="
echo "Test ID: $TEST_ID"
echo "Test Project: $TEST_PROJECT"
echo ""

# Setup test environment
setup_test() {
  echo "📦 Setting up test environment..."

  # Create message bus structure
  mkdir -p "$MESSAGE_BUS"/{queue/{pending,processing,completed},responses,signals,locks,logs}

  # Create test project in lean-canvas
  mkdir -p "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"
  cd "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"

  # Create research request marker
  cat > research-request.json <<EOF
{
  "query": "Test market research for AI healthcare startup",
  "depth": "comprehensive",
  "focus_areas": ["market_size", "competitors", "regulations"],
  "parameters": {
    "max_sources": 10,
    "confidence_threshold": 0.7
  }
}
EOF

  # Create a file with research trigger
  echo "NEEDS_RESEARCH: Market validation required" > validation-plan.md

  echo -e "${GREEN}✅ Test environment created${NC}"
  echo "   Location: $LEAN_CANVAS_DIR/$TEST_PROJECT"
  echo ""
}

# Test 1: Message sending from lean-canvas
test_message_sending() {
  echo "📤 Test 1: Message Sending from Lean-Canvas"
  echo "-------------------------------------------"

  cd "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"

  # Execute the research request hook
  if [[ -x "$LEAN_CANVAS_DIR/.claude/hooks/post-canvas-request-research.sh" ]]; then
    echo "Executing research request hook..."

    # Run hook and capture exit code
    set +e
    "$LEAN_CANVAS_DIR/.claude/hooks/post-canvas-request-research.sh"
    EXIT_CODE=$?
    set -e

    if [[ $EXIT_CODE -eq 2 ]]; then
      echo -e "${GREEN}✅ Hook blocked phase (exit code 2)${NC}"
    else
      echo -e "${YELLOW}⚠️  Hook exit code: $EXIT_CODE${NC}"
    fi

    # Check if message was created
    if ls "$MESSAGE_BUS/queue/pending/"*lean-canvas* 2>/dev/null | head -1 > /dev/null; then
      echo -e "${GREEN}✅ Message created in pending queue${NC}"

      MESSAGE_FILE=$(ls "$MESSAGE_BUS/queue/pending/"*lean-canvas* | head -1)
      echo "   File: $(basename "$MESSAGE_FILE")"

      # Validate message structure
      if jq -e '.to.domain == "deep-research"' "$MESSAGE_FILE" > /dev/null; then
        echo -e "${GREEN}✅ Message targets deep-research domain${NC}"
      fi

      if jq -e '.from.output_style == "lean-canvas"' "$MESSAGE_FILE" > /dev/null; then
        echo -e "${GREEN}✅ Correct output-style: lean-canvas${NC}"
      fi
    else
      echo -e "${RED}❌ No message found in queue${NC}"
      return 1
    fi
  else
    echo -e "${RED}❌ Research request hook not found${NC}"
    return 1
  fi

  echo ""
}

# Test 2: Phase blocker creation
test_phase_blocker() {
  echo "🔒 Test 2: Phase Blocker Creation"
  echo "---------------------------------"

  BLOCKER_FILE="$MESSAGE_BUS/locks/lean-canvas-${TEST_PROJECT}-waiting.lock"

  if [[ -f "$BLOCKER_FILE" ]]; then
    echo -e "${GREEN}✅ Blocker file created${NC}"
    echo "   Location: $BLOCKER_FILE"

    # Check blocker contents
    REQUEST_ID=$(jq -r '.request_id' "$BLOCKER_FILE")
    DOMAIN=$(jq -r '.domain' "$BLOCKER_FILE")
    PROJECT=$(jq -r '.project' "$BLOCKER_FILE")

    echo "   Request ID: $REQUEST_ID"
    echo "   Domain: $DOMAIN"
    echo "   Project: $PROJECT"

    if [[ "$DOMAIN" == "lean-canvas" && "$PROJECT" == "$TEST_PROJECT" ]]; then
      echo -e "${GREEN}✅ Blocker has correct metadata${NC}"
    else
      echo -e "${YELLOW}⚠️  Blocker metadata mismatch${NC}"
    fi

    # Save request ID for later tests
    echo "$REQUEST_ID" > /tmp/test-request-id
  else
    echo -e "${RED}❌ Blocker file not created${NC}"
    return 1
  fi

  echo ""
}

# Test 3: Response checking
test_response_checking() {
  echo "🔍 Test 3: Response Checking"
  echo "----------------------------"

  cd "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"

  # Execute the response check hook
  if [[ -x "$LEAN_CANVAS_DIR/.claude/hooks/pre-canvas-check-research-response.sh" ]]; then
    echo "Executing response check hook..."

    set +e
    "$LEAN_CANVAS_DIR/.claude/hooks/pre-canvas-check-research-response.sh"
    EXIT_CODE=$?
    set -e

    if [[ $EXIT_CODE -eq 2 ]]; then
      echo -e "${GREEN}✅ Still waiting (exit code 2)${NC}"
      echo "   Response not yet available"
    elif [[ $EXIT_CODE -eq 0 ]]; then
      echo -e "${YELLOW}⚠️  Hook thinks response is ready${NC}"
    else
      echo -e "${RED}❌ Unexpected exit code: $EXIT_CODE${NC}"
    fi
  else
    echo -e "${RED}❌ Response check hook not found${NC}"
    return 1
  fi

  echo ""
}

# Test 4: Simulate response and integration
test_response_integration() {
  echo "📥 Test 4: Response Integration"
  echo "-------------------------------"

  if [[ ! -f /tmp/test-request-id ]]; then
    echo -e "${YELLOW}⚠️  No request ID from previous test${NC}"
    REQUEST_ID="${TEST_ID}-sim"
  else
    REQUEST_ID=$(cat /tmp/test-request-id)
  fi

  echo "Simulating deep-research response..."

  # Create simulated response
  RESPONSE_FILE="$MESSAGE_BUS/responses/${REQUEST_ID}-response.json"
  cat > "$RESPONSE_FILE" <<EOF
{
  "version": "2.0",
  "id": "$(uuidgen)",
  "type": "response",
  "request_id": "$REQUEST_ID",
  "from": {
    "domain": "deep-research",
    "project": "${TEST_PROJECT}-research",
    "sprint": "sprint-01-market-analysis",
    "output_style": "deep-research"
  },
  "to": {
    "domain": "lean-canvas",
    "project": "$TEST_PROJECT"
  },
  "status": {
    "code": "completed",
    "message": "Test research completed"
  },
  "result": {
    "summary": "Test market analysis complete",
    "data": {
      "market_size": "\$10B by 2025",
      "growth_rate": "25% CAGR",
      "key_competitors": ["TestCorp", "SampleInc"],
      "regulatory_status": "FDA approval required"
    },
    "artifacts": [
      "market-analysis.md",
      "competitor-matrix.json"
    ]
  },
  "metadata": {
    "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "processing_duration": 120
  }
}
EOF

  echo -e "${GREEN}✅ Response created${NC}"

  # Create signal file for event-driven wake
  touch "$MESSAGE_BUS/signals/${REQUEST_ID}.signal"
  echo -e "${GREEN}✅ Signal file created${NC}"

  # Now check if response is processed
  cd "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"

  set +e
  "$LEAN_CANVAS_DIR/.claude/hooks/pre-canvas-check-research-response.sh"
  EXIT_CODE=$?
  set -e

  if [[ $EXIT_CODE -eq 0 ]]; then
    echo -e "${GREEN}✅ Response processed successfully${NC}"

    # Check if results were saved
    if [[ -f "99-research/research-response.json" ]]; then
      echo -e "${GREEN}✅ Response saved to 99-research/${NC}"
    fi

    if [[ -f "99-research/market-analysis.json" ]]; then
      echo -e "${GREEN}✅ Market data extracted${NC}"
    fi

    # Check if blocker was removed
    BLOCKER_FILE="$MESSAGE_BUS/locks/lean-canvas-${TEST_PROJECT}-waiting.lock"
    if [[ ! -f "$BLOCKER_FILE" ]]; then
      echo -e "${GREEN}✅ Blocker removed after response${NC}"
    else
      echo -e "${YELLOW}⚠️  Blocker still exists${NC}"
    fi
  else
    echo -e "${RED}❌ Response processing failed (exit: $EXIT_CODE)${NC}"
  fi

  echo ""
}

# Test 5: Event-driven wake mechanism
test_event_wake() {
  echo "🔔 Test 5: Event-Driven Wake Mechanism"
  echo "--------------------------------------"

  # Test if event mechanisms are available
  if command -v fswatch >/dev/null 2>&1; then
    echo -e "${GREEN}✅ fswatch available (macOS)${NC}"

    # Quick test of fswatch
    TEST_WATCH_DIR="/tmp/test-watch-$$"
    mkdir -p "$TEST_WATCH_DIR"

    (
      timeout 2 fswatch -1 --event Created "$TEST_WATCH_DIR" 2>/dev/null &
      WATCH_PID=$!
      sleep 0.5
      touch "$TEST_WATCH_DIR/test-file"
      wait $WATCH_PID 2>/dev/null
    ) && echo -e "${GREEN}✅ Filesystem events working${NC}" || echo -e "${YELLOW}⚠️  Filesystem events timeout${NC}"

    rm -rf "$TEST_WATCH_DIR"
  elif command -v inotifywait >/dev/null 2>&1; then
    echo -e "${GREEN}✅ inotifywait available (Linux)${NC}"
  else
    echo -e "${YELLOW}⚠️  No filesystem watcher - using polling${NC}"
  fi

  # Test signal file mechanism
  echo "Testing signal file mechanism..."
  if [[ -d "$MESSAGE_BUS/signals" ]]; then
    TEST_SIGNAL="$MESSAGE_BUS/signals/test-signal-$$.signal"
    touch "$TEST_SIGNAL"
    if [[ -f "$TEST_SIGNAL" ]]; then
      echo -e "${GREEN}✅ Signal files working${NC}"
      rm -f "$TEST_SIGNAL"
    fi
  fi

  echo ""
}

# Test 6: Commands
test_commands() {
  echo "🔧 Test 6: Lean-Canvas Commands"
  echo "-------------------------------"

  cd "$LEAN_CANVAS_DIR/$TEST_PROJECT/00-sprints/sprint-01-validation"

  # Test check-research command
  if [[ -f "$LEAN_CANVAS_DIR/.claude/commands/check-research.md" ]]; then
    echo -e "${GREEN}✅ /check-research command exists${NC}"
  else
    echo -e "${RED}❌ /check-research command missing${NC}"
  fi

  # Test request-research command
  if [[ -f "$LEAN_CANVAS_DIR/.claude/commands/request-research.md" ]]; then
    echo -e "${GREEN}✅ /request-research command exists${NC}"
  else
    echo -e "${RED}❌ /request-research command missing${NC}"
  fi

  echo ""
}

# Cleanup test environment
cleanup_test() {
  echo "🧹 Cleaning up test environment..."

  # Remove test project
  rm -rf "$LEAN_CANVAS_DIR/$TEST_PROJECT"

  # Remove test messages
  rm -f "$MESSAGE_BUS/queue/pending/"*test*
  rm -f "$MESSAGE_BUS/queue/processing/"*test*
  rm -f "$MESSAGE_BUS/queue/completed/"*test*
  rm -f "$MESSAGE_BUS/responses/"*test*
  rm -f "$MESSAGE_BUS/signals/"*test*
  rm -f "$MESSAGE_BUS/locks/"*test*
  rm -f /tmp/test-request-id

  echo -e "${GREEN}✅ Cleanup complete${NC}"
  echo ""
}

# Run all tests
run_all_tests() {
  local passed=0
  local failed=0

  setup_test

  # Run each test
  for test_func in test_message_sending test_phase_blocker test_response_checking \
                   test_response_integration test_event_wake test_commands; do
    if $test_func; then
      ((passed++))
    else
      ((failed++))
      echo -e "${RED}Test failed: $test_func${NC}"
    fi
  done

  cleanup_test

  # Summary
  echo "📊 Test Summary"
  echo "==============="
  echo -e "Passed: ${GREEN}$passed${NC}"
  echo -e "Failed: ${RED}$failed${NC}"

  if [[ $failed -eq 0 ]]; then
    echo -e "\n${GREEN}🎉 All lean-canvas integration tests passed!${NC}"
    return 0
  else
    echo -e "\n${RED}❌ Some tests failed${NC}"
    return 1
  fi
}

# Main execution
case "${1:-all}" in
  setup)
    setup_test
    ;;
  send)
    test_message_sending
    ;;
  blocker)
    test_phase_blocker
    ;;
  check)
    test_response_checking
    ;;
  integrate)
    test_response_integration
    ;;
  event)
    test_event_wake
    ;;
  commands)
    test_commands
    ;;
  cleanup)
    cleanup_test
    ;;
  all)
    run_all_tests
    ;;
  *)
    echo "Usage: $0 [all|setup|send|blocker|check|integrate|event|commands|cleanup]"
    exit 1
    ;;
esac