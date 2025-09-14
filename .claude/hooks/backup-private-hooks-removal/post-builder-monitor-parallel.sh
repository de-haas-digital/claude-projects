#!/bin/bash
# post-cpb-parallel-monitor.sh
# Classification: Builder Lifecycle
# Event: PostToolUse
# Purpose: Monitor parallel task execution and ensure batching rules are followed
# Exit codes: 0=success (monitoring only, never blocks)

set -e

# Initialize metrics directory
METRICS_DIR="/tmp/claude-parallel-metrics"
mkdir -p "$METRICS_DIR"

# Get current timestamp
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
SESSION_LOG="$METRICS_DIR/session-$(date +%Y%m%d).log"

# Check if current output-style is claude-projects-builder
CURRENT_STYLE=""
if [ -f "/tmp/current-output-style.txt" ]; then
    CURRENT_STYLE=$(cat /tmp/current-output-style.txt 2>/dev/null || echo "")
fi

# Exit early if not using claude-projects-builder
if [[ "$CURRENT_STYLE" != "claude-projects-builder" ]]; then
    echo "[$TIMESTAMP] Not claude-projects-builder context, skipping parallel monitoring" >> "$SESSION_LOG"
    exit 0
fi

echo "[$TIMESTAMP] === CPB Parallel Execution Monitor ===" >> "$SESSION_LOG"

# Extract tool usage information from environment
TOOL_NAME="${TOOL_NAME:-}"
TOOL_PARAMETERS="${TOOL_PARAMETERS:-}"

# Log tool usage
echo "[$TIMESTAMP] Tool: $TOOL_NAME" >> "$SESSION_LOG"

# Detect if Task tool was used with parallel patterns
if [[ "$TOOL_NAME" == "Task" ]]; then
    echo "[$TIMESTAMP] Task tool detected, analyzing parameters..." >> "$SESSION_LOG"

    # Check for parallel work patterns in tool parameters
    PARALLEL_INDICATORS=(
        "validation"
        "validate"
        "test"
        "quality"
        "check"
        "analyze"
        "build"
        "create"
        "generate"
    )

    BATCH_INDICATORS=(
        "multiple"
        "batch"
        "parallel"
        "chain"
        "several"
        "various"
        "all"
    )

    # Count potential parallel operations
    PARALLEL_COUNT=0
    BATCH_DETECTED=false

    for indicator in "${PARALLEL_INDICATORS[@]}"; do
        if [[ "$TOOL_PARAMETERS" == *"$indicator"* ]]; then
            ((PARALLEL_COUNT++))
        fi
    done

    for indicator in "${BATCH_INDICATORS[@]}"; do
        if [[ "$TOOL_PARAMETERS" == *"$indicator"* ]]; then
            BATCH_DETECTED=true
            break
        fi
    done

    # Track execution patterns
    EXECUTION_LOG="$METRICS_DIR/execution-patterns.log"

    # Check for sequential vs parallel execution
    RECENT_TASKS=$(grep -c "Tool: Task" "$SESSION_LOG" 2>/dev/null || echo "0")
    LAST_MINUTE_TASKS=$(grep "$(date -u +%Y-%m-%dT%H:%M)" "$SESSION_LOG" | grep -c "Tool: Task" 2>/dev/null || echo "0")

    echo "[$TIMESTAMP] Recent tasks: $RECENT_TASKS, Last minute: $LAST_MINUTE_TASKS" >> "$SESSION_LOG"
    echo "[$TIMESTAMP] Parallel indicators: $PARALLEL_COUNT, Batch detected: $BATCH_DETECTED" >> "$SESSION_LOG"

    # Detect potential optimization opportunities
    if [[ $PARALLEL_COUNT -gt 1 && $LAST_MINUTE_TASKS -eq 1 && $BATCH_DETECTED == false ]]; then
        echo "[$TIMESTAMP] ⚠️ OPTIMIZATION OPPORTUNITY: Sequential execution detected" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] Pattern: Multiple similar operations executed sequentially" >> "$SESSION_LOG"
        echo "" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] === PARALLEL EXECUTION GUIDANCE ===" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] For better performance, execute similar operations in parallel:" >> "$SESSION_LOG"
        echo "[$TIMESTAMP]" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] RECOMMENDED PATTERN:" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] Task(subagent_type=\"agent1\", prompt=\"operation1\")" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] Task(subagent_type=\"agent2\", prompt=\"operation2\")" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] Task(subagent_type=\"agent3\", prompt=\"operation3\")" >> "$SESSION_LOG"
        echo "[$TIMESTAMP]" >> "$SESSION_LOG"
        echo "[$TIMESTAMP] BATCHING FORMULA: (total_items + 4) / 5 = number of batches" >> "$SESSION_LOG"

        # Log to stderr for Claude to see (non-blocking feedback)
        echo "⚠️ Parallel Execution Optimization Available" >&2
        echo "Consider batching similar operations for better performance." >&2
        echo "See: $SESSION_LOG for detailed guidance" >&2
    fi

    # Track successful parallel patterns
    if [[ $LAST_MINUTE_TASKS -gt 1 ]]; then
        echo "[$TIMESTAMP] ✓ PARALLEL EXECUTION: $LAST_MINUTE_TASKS tasks in parallel" >> "$SESSION_LOG"

        # Calculate batching efficiency
        if [[ $LAST_MINUTE_TASKS -gt 0 ]]; then
            OPTIMAL_BATCHES=$(( (LAST_MINUTE_TASKS + 4) / 5 ))
            echo "[$TIMESTAMP] Optimal batches for $LAST_MINUTE_TASKS items: $OPTIMAL_BATCHES" >> "$SESSION_LOG"

            if [[ $LAST_MINUTE_TASKS -le 5 ]]; then
                echo "[$TIMESTAMP] ✓ OPTIMAL: Single batch execution" >> "$SESSION_LOG"
            else
                ACTUAL_BATCHES=$(( (LAST_MINUTE_TASKS + 4) / 5 ))
                echo "[$TIMESTAMP] Consider splitting into $ACTUAL_BATCHES batches of ~5 items each" >> "$SESSION_LOG"
            fi
        fi
    fi

    # Update execution pattern metrics
    cat >> "$EXECUTION_LOG" << EOF
$TIMESTAMP,Task,$LAST_MINUTE_TASKS,$PARALLEL_COUNT,$BATCH_DETECTED
EOF

else
    # Non-Task tools: brief logging
    echo "[$TIMESTAMP] Non-Task tool: $TOOL_NAME" >> "$SESSION_LOG"
fi

# Generate daily summary if it's the first run of the day
DAILY_SUMMARY="$METRICS_DIR/daily-summary-$(date +%Y%m%d).md"
if [[ ! -f "$DAILY_SUMMARY" ]]; then
    cat > "$DAILY_SUMMARY" << EOF
# Claude Projects Builder - Parallel Execution Summary
## Date: $(date +%Y-%m-%d)

### Execution Patterns
- Total Task executions: 0
- Parallel batches detected: 0
- Sequential opportunities: 0
- Optimization suggestions: 0

### Performance Metrics
- Average tasks per batch: 0
- Optimal vs actual batching ratio: 0%

### Recommendations
*Analysis will update as execution patterns are detected*

---
*Generated by post-cpb-parallel-monitor.sh*
EOF
    echo "[$TIMESTAMP] Created daily summary: $DAILY_SUMMARY" >> "$SESSION_LOG"
fi

# Clean up old logs (keep last 7 days)
find "$METRICS_DIR" -name "session-*.log" -mtime +7 -delete 2>/dev/null || true
find "$METRICS_DIR" -name "daily-summary-*.md" -mtime +7 -delete 2>/dev/null || true

echo "[$TIMESTAMP] Parallel monitoring complete" >> "$SESSION_LOG"
exit 0