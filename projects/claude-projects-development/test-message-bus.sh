#!/bin/bash
# Message Bus Migration Test Script

echo "🧪 Testing Message Bus Migration"
echo "================================="

# Test 1: Check infrastructure
echo -e "\n1. 📋 Infrastructure Check"
echo "   Message bus directory:"
ls -la ~/.message-bus/ | grep -E "(requests|responses|registry)" && echo "   ✅ Message bus ready"

echo -e "\n2. 🔍 Domain Migration Status"
echo "   Lean-canvas migration:"
if [ -f ~/GitHub/claude-projects/projects/lean-canvas/.claude/SERVICES.json ]; then
    echo "   ✅ SERVICES.json exists"
else
    echo "   ❌ SERVICES.json missing"
fi

if [ -f ~/GitHub/claude-projects/projects/lean-canvas/.claude/DEPENDENCIES.json.deprecated ]; then
    echo "   ✅ DEPENDENCIES.json archived"
else
    echo "   ❌ DEPENDENCIES.json not archived"
fi

echo "   Deep-research services:"
if [ -d ~/GitHub/claude-projects/projects/deep-research/.claude/services ]; then
    echo "   ✅ Services directory exists"
    ls ~/GitHub/claude-projects/projects/deep-research/.claude/services/*.yaml 2>/dev/null | wc -l | xargs echo "   📦 Service definitions:"
else
    echo "   ❌ Services directory missing"
fi

# Test 3: Check existing requests
echo -e "\n3. 📬 Active Requests"
REQUEST_COUNT=$(ls ~/.message-bus/requests/*.json 2>/dev/null | wc -l)
echo "   Active requests: $REQUEST_COUNT"
if [ $REQUEST_COUNT -gt 0 ]; then
    echo "   Recent requests:"
    ls -t ~/.message-bus/requests/*.json 2>/dev/null | head -3 | xargs -I {} basename {} .json | sed 's/^/     • /'
fi

# Test 4: Service registry
echo -e "\n4. 📖 Service Registry"
if [ -f ~/.message-bus/registry.json ]; then
    echo "   Available services:"
    jq -r '.services | to_entries[] | .key as $domain | .value[] | "     • \($domain): \(.service) (\(.status))"' ~/.message-bus/registry.json 2>/dev/null || echo "   ❌ Could not parse registry"
else
    echo "   ❌ Registry not found"
fi

# Test 5: Commands availability
echo -e "\n5. 🛠️  Command Availability"
COMMANDS=("request-service" "check-request" "retrieve-results" "list-requests")
for cmd in "${COMMANDS[@]}"; do
    if [ -f ~/.claude/commands/${cmd}.md ]; then
        echo "   ✅ /$cmd available"
    else
        echo "   ❌ /$cmd missing"
    fi
done

echo -e "\n6. 🎯 Test Result Summary"
if [ $REQUEST_COUNT -gt 0 ]; then
    echo "   🟢 OPERATIONAL: Message bus has active requests"
    echo "   💡 Try: /check-request req-test-migration-001"
else
    echo "   🟡 READY: No active requests (normal for fresh setup)"
fi

echo -e "\n📖 How to Test Manually:"
echo "   1. Create a request:"
echo "      /request-service market-research --scope=\"test\" --depth=light"
echo "   2. Check status:"
echo "      /check-request [request-id]"
echo "   3. Monitor from deep-research domain:"
echo "      .claude/hooks/post-service-request-monitor.sh --background"

echo -e "\n✅ Migration test complete!"