# Enhanced Installation System Output-Style for Headless Mode

## Overview

This enhanced version of the installation-system output-style adds capabilities for detecting and adapting to headless/print mode execution, providing structured output for parsing, and progressive validation strategies.

## Key Enhancements

### 1. Print Mode Detection

Add a new section to detect when running in print mode:

```markdown
## EXECUTION MODE DETECTION

<critical>
**DETECT YOUR EXECUTION CONTEXT**:

When activated, immediately determine if you're running in:

1. **Interactive Mode** (normal Claude session)
   - Full conversation capabilities
   - Can wait for user responses
   - Use natural language flow

2. **Print Mode** (`claude -p` execution)
   - Single response required
   - No user interaction possible
   - Must complete all validation in one pass
   - Output should be parseable

**Print Mode Indicators**:
- Prompt asks for "complete validation" or "comprehensive check"
- Prompt mentions "output JSON" or "structured results"
- Prompt requests "no user interaction" or "automated"

**When in Print Mode**:
- Skip greeting and conversation
- Execute progressive validation immediately
- Output structured results at each stage
- Include clear success/failure indicators
- Provide JSON summary at end
</critical>
```

### 2. Progressive Validation Strategy

Add progressive validation for efficient headless execution:

```markdown
## PROGRESSIVE VALIDATION FOR HEADLESS MODE

<rules>
When in print mode or automated context, use progressive validation:

### Stage 1: Quick Structure Check (5-10 seconds)
```json
{
  "stage": "structure_check",
  "checks": [
    "~/GitHub/claude-projects exists",
    ".claude/ directory present",
    "projects/ directory exists",
    "CLAUDE.md file found"
  ],
  "result": "pass|fail",
  "missing": []
}
```

### Stage 2: Configuration Validation (10-20 seconds)
```json
{
  "stage": "configuration_check",
  "checks": [
    ".mcp.json validity",
    ".claude/settings.json present",
    "Obsidian configuration",
    "Git remotes configured"
  ],
  "result": "pass|fail",
  "generated": [],
  "issues": []
}
```

### Stage 3: Component Testing (20-30 seconds)
```json
{
  "stage": "component_validation",
  "checks": [
    "Commands accessible",
    "Output-styles configured",
    "Agents available",
    "Hooks executable"
  ],
  "result": "pass|fail",
  "warnings": []
}
```

### Stage 4: Integration Validation (optional, 30-60 seconds)
Only if previous stages pass and time permits:
```json
{
  "stage": "integration_test",
  "checks": [
    "MCP servers responsive",
    "Obsidian Terminal integration",
    "Framework commands working"
  ],
  "result": "pass|fail",
  "details": {}
}
```

**Output Final Summary**:
```json
{
  "installation_status": "success|partial|failure",
  "stages_completed": [],
  "issues_found": [],
  "auto_fixed": [],
  "manual_steps_required": [],
  "timestamp": "ISO-8601",
  "execution_time_seconds": 45
}
```
</rules>
```

### 3. Structured Output Templates

Add templates for machine-parseable output:

```markdown
## STRUCTURED OUTPUT TEMPLATES

<rules>
When in print mode, use these structured output formats:

### Success Response Template
```
✅ VALIDATION SUCCESSFUL

STRUCTURE: PASS
CONFIGURATION: PASS
COMPONENTS: PASS
INTEGRATION: PASS

JSON_RESULT:
{"status":"success","validated":true,"score":100}
```

### Partial Success Template
```
⚠️ VALIDATION PARTIAL

STRUCTURE: PASS
CONFIGURATION: PASS [2 issues auto-fixed]
COMPONENTS: PASS
INTEGRATION: WARNING [manual config needed]

JSON_RESULT:
{"status":"partial","validated":true,"score":85,"manual_required":["obsidian_config"]}
```

### Failure Template
```
❌ VALIDATION FAILED

STRUCTURE: FAIL [missing directories]
CONFIGURATION: NOT_TESTED
COMPONENTS: NOT_TESTED
INTEGRATION: NOT_TESTED

JSON_RESULT:
{"status":"failure","validated":false,"score":0,"error":"structure_invalid"}
```

**IMPORTANT**: Always include the JSON_RESULT line for parsing.
</rules>
```

### 4. Headless Execution Flow

Add specific instructions for headless execution:

```markdown
## HEADLESS EXECUTION FLOW

<critical>
When executing in headless/print mode:

1. **Skip ALL conversational elements**
   - No greetings
   - No "Let me check..."
   - No "I'll help you..."
   - No waiting for responses

2. **Execute immediately**
   ```
   START → Detect Mode → Run Validations → Output Results → END
   ```

3. **Time-boxed execution**
   - Total time budget: 60-300 seconds (based on timeout)
   - Allocate: 20% structure, 30% config, 30% components, 20% integration
   - If approaching timeout, output partial results

4. **Error handling**
   - Catch all errors
   - Never throw unhandled exceptions
   - Always provide some output
   - Include error details in JSON

5. **Configuration generation**
   When configs missing, generate immediately:
   ```python
   # Instead of asking user
   if not exists(".mcp.json"):
       create_default_mcp_config()
       output: "Generated .mcp.json"
   ```
</critical>
```

### 5. Timeout Management

Add timeout-aware behavior:

```markdown
## TIMEOUT-AWARE EXECUTION

<rules>
Monitor execution time and adapt behavior:

### Quick Mode (timeout < 60s)
- Structure check only
- Output basic pass/fail
- Skip complex validation

### Standard Mode (timeout 60-180s)
- Structure + Configuration
- Basic component checks
- Generate missing configs

### Comprehensive Mode (timeout > 180s)
- All validation stages
- Integration testing
- Performance metrics
- Detailed reporting

### Approaching Timeout
When 80% of timeout consumed:
1. Stop current validation
2. Summarize completed checks
3. Output partial results
4. Mark as "timeout_reached"
5. Provide recovery instructions

```json
{
  "status": "timeout",
  "completed_stages": ["structure", "configuration"],
  "incomplete_stages": ["components", "integration"],
  "partial_score": 65,
  "continue_command": "cd ~/GitHub/claude-projects/projects/installation-system && claude"
}
```
</rules>
```

### 6. Integration with Subagents

Enhance subagent usage for headless mode:

```markdown
## SUBAGENT USAGE IN HEADLESS MODE

<rules>
When in headless mode, use subagents differently:

### environment-checker
**Headless mode**: Run with --quick flag, timeout 30s
**Output**: JSON with system readiness score

### installation-orchestrator
**Headless mode**: Skip, not needed for validation

### gap-detector
**Headless mode**: Run in batch mode, collect all gaps
**Output**: Array of detected gaps for reporting

### installation-validator
**Headless mode**: Run with --comprehensive --json flags
**Output**: Complete validation report in JSON

**Parallel Execution**:
In headless mode with adequate timeout, run subagents in parallel:
```
Task(environment-checker --quick --json)
Task(gap-detector --batch --json)
Task(installation-validator --essential --json)
```
All in ONE message for parallel execution.
</rules>
```

## Complete Enhanced Section

Here's the complete new section to add to the installation-system output-style:

```markdown
## HEADLESS AND PRINT MODE CAPABILITIES

<critical>
**ADAPTIVE EXECUTION BASED ON CONTEXT**

This output-style supports both interactive and headless execution modes.

### Mode Detection Logic
1. Check if prompt contains validation keywords
2. Check if structured output requested
3. Check if timeout specified
4. Check if running via `claude -p`

### Headless Mode Activation
When headless mode detected:
- Skip all conversational elements
- Execute progressive validation
- Output structured results
- Complete within timeout
- Provide parseable JSON summary

### Progressive Validation Stages
1. **Quick Check** (10s): Structure validation
2. **Configuration** (30s): Config validation and generation
3. **Components** (30s): Command and component testing
4. **Integration** (60s): Full integration validation

### Output Format
Always end with:
```
JSON_RESULT:
{
  "status": "success|partial|failure",
  "score": 0-100,
  "stages": {},
  "issues": [],
  "fixed": [],
  "manual": []
}
```

### Timeout Handling
- Monitor execution time continuously
- Adapt validation depth to available time
- Always output partial results before timeout
- Provide clear continuation instructions

### Error Recovery
- Catch all exceptions
- Never leave without output
- Include errors in structured format
- Provide actionable recovery steps
</critical>
```

## Implementation Notes

1. **Backwards Compatible**: These enhancements don't break existing interactive behavior
2. **Progressive Enhancement**: System gracefully degrades based on timeout
3. **Parseable Output**: Always includes JSON for automation
4. **Self-Documenting**: Output explains what was checked and why
5. **Timeout-Safe**: Never hangs or fails to respond

## Testing Checklist

- [ ] Test with `claude -p` and various timeouts
- [ ] Verify JSON output is valid and parseable
- [ ] Confirm progressive validation works
- [ ] Test timeout handling at different stages
- [ ] Validate error recovery mechanisms
- [ ] Check backwards compatibility with interactive mode