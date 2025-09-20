#!/bin/bash
# Fixed version of post-service-request-monitor.sh
# Adds user notification since headless mode doesn't exist

# ... [previous code remains same until line 85] ...

    # Since headless Claude Code doesn't exist, notify user
    echo "🚀 Service request ready for: $service"
    echo ""
    echo "📋 REQUEST NEEDS MANUAL EXECUTION:"
    echo "────────────────────────────────────"
    echo "Request ID: $request_id"
    echo "Service: $service"
    echo "From: $(jq -r '.requester.domain' "$request_file")"
    echo ""
    echo "To execute this request, run:"
    echo "  /request-service execute $request_id"
    echo ""
    echo "Or paste this prompt:"
    echo "────────────────────────────────────"
    cat <<PROMPT
Process message bus request $request_id:
- Service: $service
- Payload: $(jq -c '.payload' "$request_file")
- Write response to: .message-bus/responses/$request_id.json
PROMPT
    echo "────────────────────────────────────"

    # Create execution file for command to pick up
    local exec_file="$MESSAGE_BUS/execution/$request_id.exec"
    mkdir -p "$MESSAGE_BUS/execution"

    cat > "$exec_file" <<EOF
{
  "request_id": "$request_id",
  "request_file": "$request_file",
  "service": "$service",
  "provider": "$provider",
  "claimed_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "status": "ready_for_execution"
}
EOF

    echo "📝 Execution file created: $exec_file"
    echo ""
    echo "⚠️  Note: Headless Claude Code execution not yet implemented"
    echo "   This request requires manual processing"