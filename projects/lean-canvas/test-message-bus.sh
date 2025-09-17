#!/bin/bash
# test-message-bus.sh - Quick test of message bus from lean-canvas project

set -euo pipefail

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo "🧪 Lean-Canvas Message Bus Test"
echo "================================"

# Function to send research request
send_request() {
  echo -e "\n${YELLOW}📤 Sending research request...${NC}"

  # Create research request
  cat > research-request.json <<EOF
{
  "query": "Test market research query",
  "depth": "quick",
  "focus_areas": ["market_size", "competitors"]
}
EOF

  # Create trigger file
  echo "NEEDS_RESEARCH: Test research needed" > test-research.md

  # Run hook
  if "$HOME/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/post-canvas-request-research.sh"; then
    echo -e "${GREEN}✅ Request sent successfully${NC}"
  else
    EXIT_CODE=$?
    if [[ $EXIT_CODE -eq 2 ]]; then
      echo -e "${GREEN}✅ Phase blocked (expected)${NC}"
    else
      echo -e "${RED}❌ Hook failed with code $EXIT_CODE${NC}"
    fi
  fi
}

# Function to check status
check_status() {
  echo -e "\n${YELLOW}🔍 Checking request status...${NC}"

  if "$HOME/GitHub/claude-projects/projects/lean-canvas/.claude/hooks/pre-canvas-check-research-response.sh"; then
    echo -e "${GREEN}✅ Response received and processed${NC}"
  else
    EXIT_CODE=$?
    if [[ $EXIT_CODE -eq 2 ]]; then
      echo -e "${YELLOW}⏳ Still waiting for response${NC}"
    else
      echo -e "${RED}❌ Check failed with code $EXIT_CODE${NC}"
    fi
  fi
}

# Function to list queue
list_queue() {
  echo -e "\n${YELLOW}📋 Message Bus Status:${NC}"

  echo "Pending messages:"
  ls -la "$HOME/GitHub/claude-projects/.message-bus/queue/pending/" 2>/dev/null | tail -n +2 || echo "  (empty)"

  echo -e "\nActive blockers:"
  ls -la "$HOME/GitHub/claude-projects/.message-bus/locks/" 2>/dev/null | tail -n +2 || echo "  (none)"

  echo -e "\nResponses:"
  ls -la "$HOME/GitHub/claude-projects/.message-bus/responses/" 2>/dev/null | tail -n +2 || echo "  (none)"
}

# Main menu
case "${1:-help}" in
  send)
    send_request
    ;;
  check)
    check_status
    ;;
  status)
    list_queue
    ;;
  test)
    send_request
    sleep 2
    check_status
    list_queue
    ;;
  clean)
    echo "🧹 Cleaning test artifacts..."
    rm -f research-request.json test-research.md .research-request-id
    rm -f 99-research/research-*.json 99-research/market-*.json
    echo -e "${GREEN}✅ Cleaned${NC}"
    ;;
  help|*)
    echo "Usage: $0 [command]"
    echo ""
    echo "Commands:"
    echo "  send   - Send a research request"
    echo "  check  - Check request status"
    echo "  status - Show message bus status"
    echo "  test   - Run full test (send + check + status)"
    echo "  clean  - Clean test artifacts"
    echo "  help   - Show this help"
    ;;
esac