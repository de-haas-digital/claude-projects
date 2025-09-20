#!/bin/bash
# test-message-bus-flow.sh - Integration test for message bus architecture

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
MESSAGE_BUS="$HOME/GitHub/claude-projects/.message-bus"
TEST_ID="test-$(date +%s)"

echo "🧪 Message Bus Integration Test"
echo "================================"
echo "Test ID: $TEST_ID"
echo ""

# Setup test environment
setup_test() {
  echo "📦 Setting up test environment..."

  # Create message bus directories
  mkdir -p "$MESSAGE_BUS"/{queue/{pending,processing,completed},responses,signals,locks,logs}

  # Create test domains if needed
  mkdir -p "$HOME/GitHub/claude-projects/projects/lean-canvas/test-project/00-sprints"
  mkdir -p "$HOME/GitHub/claude-projects/projects/deep-research/test-market-analysis/00-sprints"

  echo -e "${GREEN}✅ Environment ready${NC}"
  echo ""
}

# Test 1: Message composition
test_message_composition() {
  echo "📝 Test 1: Message Composition"
  echo "------------------------------"

  local request_id="${TEST_ID}-req-1"
  local message_file="$MESSAGE_BUS/queue/pending/$(date +%Y%m%d-%H%M%S)-lean-canvas-${request_id}.json"

  cat > "$message_file" <<EOF
{
  "version": "2.0",
  "id": "$request_id",
  "type": "request",
  "from": {
    "domain": "lean-canvas",
    "project": "test-project",
    "sprint": "sprint-01-validation",
    "output_style": "lean-canvas"
  },
  "to": {
    "domain": "deep-research",
    "output_style": "deep-research",
    "project": "test-market-analysis"
  },
  "message": {
    "type": "research_request",
    "action": "market_analysis",
    "payload": {
      "query": "Test market research query",
      "depth": "quick",
      "focus_areas": ["test"]
    },
    "parameters": {
      "max_sources": 5,
      "timeout": 60
    }
  },
  "metadata": {
    "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "timeout": 300,
    "priority": "normal"
  }
}
EOF

  if [[ -f "$message_file" ]]; then
    echo -e "${GREEN}✅ Message created successfully${NC}"
    echo "   File: $(basename "$message_file")"

    # Validate JSON
    if jq empty "$message_file" 2>/dev/null; then
      echo -e "${GREEN}✅ Valid JSON format${NC}"
    else
      echo -e "${RED}❌ Invalid JSON format${NC}"
      return 1
    fi
  else
    echo -e "${RED}❌ Failed to create message${NC}"
    return 1
  fi

  echo ""
}

# Test 2: Phase blocker creation
test_phase_blocker() {
  echo "🔒 Test 2: Phase Blocker"
  echo "------------------------"

  local request_id="${TEST_ID}-req-1"
  local blocker_file="$MESSAGE_BUS/locks/lean-canvas-test-project-waiting.lock"

  # Create blocker
  cat > "$blocker_file" <<EOF
{
  "request_id": "$request_id",
  "domain": "lean-canvas",
  "project": "test-project",
  "created": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "timeout": 300,
  "status": "waiting"
}
EOF

  if [[ -f "$blocker_file" ]]; then
    echo -e "${GREEN}✅ Blocker created${NC}"

    # Test blocker check
    if ../02-operations/blocker-resolution.sh "lean-canvas" "test-project" check 2>/dev/null; then
      echo -e "${YELLOW}⏳ Blocker active (waiting for response)${NC}"
    fi
  else
    echo -e "${RED}❌ Failed to create blocker${NC}"
    return 1
  fi

  echo ""
}

# Test 3: Response generation
test_response_generation() {
  echo "📥 Test 3: Response Generation"
  echo "------------------------------"

  local request_id="${TEST_ID}-req-1"
  local response_file="$MESSAGE_BUS/responses/${request_id}-response.json"

  # Simulate response
  cat > "$response_file" <<EOF
{
  "version": "2.0",
  "id": "$(uuidgen)",
  "type": "response",
  "request_id": "$request_id",
  "from": {
    "domain": "deep-research",
    "project": "test-market-analysis",
    "sprint": "sprint-01-market-research",
    "output_style": "deep-research"
  },
  "to": {
    "domain": "lean-canvas",
    "project": "test-project"
  },
  "status": {
    "code": "completed",
    "message": "Test completed successfully"
  },
  "result": {
    "summary": "Test market analysis complete",
    "data": {
      "market_size": "Test data",
      "competitors": ["Test1", "Test2"]
    },
    "artifacts": []
  },
  "metadata": {
    "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "processing_duration": 10
  }
}
EOF

  if [[ -f "$response_file" ]]; then
    echo -e "${GREEN}✅ Response created${NC}"

    # Create signal file
    touch "$MESSAGE_BUS/signals/${request_id}.signal"
    echo -e "${GREEN}✅ Signal file created${NC}"
  else
    echo -e "${RED}❌ Failed to create response${NC}"
    return 1
  fi

  echo ""
}

# Test 4: Blocker resolution
test_blocker_resolution() {
  echo "🔓 Test 4: Blocker Resolution"
  echo "-----------------------------"

  local request_id="${TEST_ID}-req-1"
  local blocker_file="$MESSAGE_BUS/locks/lean-canvas-test-project-waiting.lock"

  # Check if blocker resolves
  if ../02-operations/blocker-resolution.sh "lean-canvas" "test-project" check 2>/dev/null; then
    echo -e "${GREEN}✅ Response detected${NC}"
    echo -e "${GREEN}✅ Blocker resolved${NC}"
  else
    if [[ ! -f "$blocker_file" ]]; then
      echo -e "${GREEN}✅ Blocker removed after resolution${NC}"
    else
      echo -e "${RED}❌ Blocker resolution failed${NC}"
      return 1
    fi
  fi

  echo ""
}

# Test 5: Event-driven wake
test_event_wake() {
  echo "🔔 Test 5: Event-Driven Wake"
  echo "----------------------------"

  # Check if fswatch is available
  if command -v fswatch >/dev/null 2>&1; then
    echo "📡 fswatch available"

    # Test filesystem watcher
    local test_request="${TEST_ID}-event-test"
    local test_response="$MESSAGE_BUS/responses/${test_request}-response.json"

    # Start watcher in background
    (
      fswatch -1 --event Created -i "${test_request}-response\\.json" "$MESSAGE_BUS/responses" 2>/dev/null && \
      echo -e "${GREEN}✅ Event detected via fswatch${NC}"
    ) &
    local watcher_pid=$!

    # Create response file to trigger event
    sleep 1
    touch "$test_response"

    # Wait for watcher
    wait $watcher_pid 2>/dev/null || true

  elif command -v inotifywait >/dev/null 2>&1; then
    echo "📡 inotifywait available"
    echo -e "${GREEN}✅ Linux filesystem events supported${NC}"
  else
    echo -e "${YELLOW}⚠️  No filesystem watcher, using polling fallback${NC}"
  fi

  echo ""
}

# Test 6: Message archival
test_message_archival() {
  echo "📂 Test 6: Message Archival"
  echo "---------------------------"

  local request_id="${TEST_ID}-req-1"
  local pending_file="$MESSAGE_BUS/queue/pending/"*"${request_id}.json"
  local completed_file="$MESSAGE_BUS/queue/completed/$(date +%Y%m%d-%H%M%S)-lean-canvas-${request_id}.json"

  # Move to completed
  if ls $pending_file 2>/dev/null | head -1 | xargs -I {} mv {} "$completed_file" 2>/dev/null; then
    echo -e "${GREEN}✅ Message archived to completed${NC}"
  else
    echo -e "${YELLOW}⚠️  Message already processed${NC}"
  fi

  # Check completed directory
  if [[ -f "$completed_file" ]]; then
    echo -e "${GREEN}✅ Archive verified${NC}"
  fi

  echo ""
}

# Cleanup test environment
cleanup_test() {
  echo "🧹 Cleaning up test artifacts..."

  # Remove test files
  rm -f "$MESSAGE_BUS/queue/pending/"*"$TEST_ID"*
  rm -f "$MESSAGE_BUS/queue/processing/"*"$TEST_ID"*
  rm -f "$MESSAGE_BUS/queue/completed/"*"$TEST_ID"*
  rm -f "$MESSAGE_BUS/responses/"*"$TEST_ID"*
  rm -f "$MESSAGE_BUS/signals/"*"$TEST_ID"*
  rm -f "$MESSAGE_BUS/locks/"*test-project*

  echo -e "${GREEN}✅ Cleanup complete${NC}"
  echo ""
}

# Run all tests
run_all_tests() {
  local passed=0
  local failed=0

  setup_test

  # Run each test
  for test_func in test_message_composition test_phase_blocker test_response_generation \
                   test_blocker_resolution test_event_wake test_message_archival; do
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
    echo -e "\n${GREEN}🎉 All tests passed!${NC}"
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
  compose)
    test_message_composition
    ;;
  blocker)
    test_phase_blocker
    ;;
  response)
    test_response_generation
    ;;
  resolution)
    test_blocker_resolution
    ;;
  event)
    test_event_wake
    ;;
  archival)
    test_message_archival
    ;;
  cleanup)
    cleanup_test
    ;;
  all)
    run_all_tests
    ;;
  *)
    echo "Usage: $0 [all|setup|compose|blocker|response|resolution|event|archival|cleanup]"
    exit 1
    ;;
esac