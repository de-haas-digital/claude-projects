# Enhanced /install-headless Command Implementation

## Implementation Overview

This document provides the enhanced implementation for the /install-headless command that leverages print mode validation for single-session installation completion.

## Core Implementation

### Command Execution Flow

When Claude receives `/install-headless`, the system should:

```python
def execute_install_headless(args):
    """
    Main entry point for headless installation with print mode validation
    """

    # Parse command arguments
    config = parse_headless_arguments(args)

    # Phase 1: Repository Installation
    installation_result = install_repositories(config)

    if not installation_result.success:
        return handle_repository_failure(installation_result)

    # Phase 2: Print Mode Validation
    validation_result = execute_print_mode_validation(
        installation_path=installation_result.path,
        config=config
    )

    # Phase 3: Result Processing
    return process_validation_results(validation_result, config)
```

### Print Mode Validation Implementation

```python
import subprocess
import os
import json
import time

def execute_print_mode_validation(installation_path, config):
    """
    Execute validation using Claude's print mode with full tool access
    """

    # Define required tools for installation validation
    REQUIRED_TOOLS = [
        "Read",      # Read configuration files
        "Bash",      # Execute system commands
        "Grep",      # Search for patterns
        "Glob",      # Find files by pattern
        "Write",     # Generate configurations
        "Task",      # Invoke validation agents
        "TodoWrite", # Track progress
        "WebFetch",  # Fetch online resources
        "WebSearch"  # Search for solutions
    ]

    # Build command with progressive validation strategy
    validation_strategy = config.get('validation_strategy', 'progressive')

    if validation_strategy == 'progressive':
        return execute_progressive_validation(installation_path, config)
    else:
        return execute_comprehensive_validation(installation_path, config)

def execute_progressive_validation(installation_path, config):
    """
    Progressive validation: start simple, escalate as needed
    """

    stages = [
        {
            "name": "quick_structure_check",
            "tools": ["Bash", "Glob"],
            "timeout": 60,
            "prompt": """
            Perform a quick structural validation of the Claude Projects Framework at ~/GitHub/claude-projects.
            Check that these directories exist:
            - .claude/ (with agents, hooks, output-styles, commands subdirectories)
            - projects/
            - CLAUDE.md
            Output a simple JSON with: {"structure_valid": true/false, "missing": []}
            """,
            "critical": True
        },
        {
            "name": "configuration_validation",
            "tools": ["Read", "Bash", "Write", "Glob"],
            "timeout": 120,
            "prompt": """
            Check and generate missing configurations for Claude Projects Framework:
            1. Verify .mcp.json exists and is valid
            2. Check .claude/settings.json
            3. Verify Obsidian Terminal configuration if applicable
            4. Generate any missing configurations
            Output JSON: {"configs_valid": true/false, "generated": [], "issues": []}
            """,
            "critical": True
        },
        {
            "name": "component_validation",
            "tools": ["Read", "Bash", "Grep", "Glob", "Task", "TodoWrite"],
            "timeout": 180,
            "prompt": """
            Validate framework components and functionality:
            1. Test that key commands are accessible
            2. Verify output-styles are properly configured
            3. Check that agents are available
            4. Run basic integration tests
            Output JSON: {"components_valid": true/false, "test_results": {}, "warnings": []}
            """,
            "critical": False
        },
        {
            "name": "comprehensive_validation",
            "tools": REQUIRED_TOOLS,
            "timeout": 300,
            "prompt": """
            Run comprehensive installation validation using the installation-system agents.
            Execute full validation suite and provide detailed results.
            Include performance metrics and any improvement suggestions.
            Output structured JSON with complete validation report.
            """,
            "critical": False
        }
    ]

    overall_results = {
        "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ"),
        "validation_strategy": "progressive",
        "stages": {},
        "overall_status": "success"
    }

    for stage in stages:
        result = execute_validation_stage(
            installation_path=installation_path,
            stage=stage,
            config=config
        )

        overall_results["stages"][stage["name"]] = result

        if not result["success"] and stage.get("critical", False):
            overall_results["overall_status"] = "failure"
            overall_results["failure_stage"] = stage["name"]
            break
        elif not result["success"]:
            overall_results["overall_status"] = "partial"

    return overall_results

def execute_validation_stage(installation_path, stage, config):
    """
    Execute a single validation stage with print mode
    """

    # Change to installation-system directory for validation
    working_dir = os.path.join(installation_path, "projects/installation-system")

    # Build command
    tools_list = " ".join(stage["tools"])
    cmd = [
        'claude', '-p',
        '--allowed-tools', tools_list,
        '--output-format', 'text'
    ]

    # Execute with timeout
    try:
        result = subprocess.run(
            cmd,
            input=stage["prompt"],
            capture_output=True,
            text=True,
            timeout=stage["timeout"],
            cwd=working_dir
        )

        # Parse result
        return parse_stage_result(result.stdout, stage["name"])

    except subprocess.TimeoutExpired:
        return {
            "success": False,
            "stage": stage["name"],
            "error": "timeout",
            "message": f"Stage {stage['name']} exceeded {stage['timeout']}s timeout"
        }
    except Exception as e:
        return {
            "success": False,
            "stage": stage["name"],
            "error": "exception",
            "message": str(e)
        }

def parse_stage_result(output, stage_name):
    """
    Parse validation stage output to extract structured results
    """

    # Try to extract JSON from output
    import re
    json_pattern = r'\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}'
    json_matches = re.findall(json_pattern, output)

    if json_matches:
        try:
            # Use the last JSON block found (most likely the result)
            result_data = json.loads(json_matches[-1])
            return {
                "success": True,
                "stage": stage_name,
                "data": result_data,
                "raw_output": output
            }
        except json.JSONDecodeError:
            pass

    # Fallback to text analysis
    success_indicators = ["✅", "success", "valid", "complete", "ready"]
    failure_indicators = ["❌", "error", "fail", "missing", "invalid"]

    output_lower = output.lower()
    success_count = sum(1 for indicator in success_indicators if indicator in output_lower)
    failure_count = sum(1 for indicator in failure_indicators if indicator in output_lower)

    return {
        "success": success_count > failure_count,
        "stage": stage_name,
        "raw_output": output,
        "indicators": {
            "success": success_count,
            "failure": failure_count
        }
    }
```

### Result Processing and User Guidance

```python
def process_validation_results(validation_result, config):
    """
    Process validation results and provide appropriate user guidance
    """

    output_format = config.get('output_format', 'text')

    if validation_result['overall_status'] == 'success':
        return format_success_response(validation_result, output_format)
    elif validation_result['overall_status'] == 'partial':
        return format_partial_success_response(validation_result, output_format)
    else:
        return format_failure_response(validation_result, output_format)

def format_success_response(validation_result, output_format):
    """
    Format successful installation response
    """

    if output_format == 'json':
        return json.dumps({
            "status": "success",
            "timestamp": validation_result['timestamp'],
            "validation_results": validation_result['stages'],
            "message": "Installation validated successfully",
            "next_steps": [
                "Restart Claude Code to activate all features",
                "Navigate to ~/GitHub/claude-projects",
                "Run /help to see available commands"
            ]
        }, indent=2)

    else:  # text format
        return f"""
✅ Installation validated successfully!

Installation Summary
━━━━━━━━━━━━━━━━━━━
• Framework: ✅ Installed
• Configuration: ✅ Valid
• Components: ✅ Available
• Integration: ✅ Ready

🎉 Your Claude Projects Framework is ready!

Next steps:
1. Restart Claude Code to activate all features
2. Navigate to ~/GitHub/claude-projects
3. Try: /help to see available commands
"""

def format_partial_success_response(validation_result, output_format):
    """
    Format partial success response with warnings
    """

    # Identify what succeeded and what needs attention
    successful_stages = []
    failed_stages = []

    for stage_name, stage_result in validation_result['stages'].items():
        if stage_result.get('success'):
            successful_stages.append(stage_name)
        else:
            failed_stages.append(stage_name)

    if output_format == 'json':
        return json.dumps({
            "status": "partial_success",
            "timestamp": validation_result['timestamp'],
            "successful_stages": successful_stages,
            "failed_stages": failed_stages,
            "validation_results": validation_result['stages'],
            "message": "Installation completed with some issues",
            "manual_steps_required": generate_manual_steps(failed_stages)
        }, indent=2)

    else:  # text format
        return f"""
⚠️ Installation completed with minor issues:

✅ Successful:
{format_list(successful_stages)}

⚠️ Needs attention:
{format_list(failed_stages)}

The framework is functional but some features may require additional setup.

To complete configuration:
1. cd ~/GitHub/claude-projects/projects/installation-system
2. claude
3. Follow the installation assistant's guidance
"""

def format_failure_response(validation_result, output_format):
    """
    Format failure response with recovery guidance
    """

    failure_stage = validation_result.get('failure_stage', 'unknown')

    if output_format == 'json':
        return json.dumps({
            "status": "failure",
            "timestamp": validation_result['timestamp'],
            "failure_stage": failure_stage,
            "validation_results": validation_result['stages'],
            "message": f"Installation validation failed at {failure_stage}",
            "recovery_steps": generate_recovery_steps(failure_stage)
        }, indent=2)

    else:  # text format
        return f"""
❌ Installation validation failed at: {failure_stage}

The framework repositories have been cloned but require manual configuration.

To complete installation:
1. cd ~/GitHub/claude-projects/projects/installation-system
2. claude
3. The installation assistant will help resolve the issues

Common solutions:
• If structure check failed: Verify clone completed successfully
• If configuration failed: Check file permissions
• If timeout occurred: System may be slower, try manual validation
"""
```

### Timeout Handling

```python
def handle_timeout_gracefully(stage_name, elapsed_time):
    """
    Provide helpful guidance when validation times out
    """

    if elapsed_time < 60:
        # Very quick timeout suggests system issue
        return {
            "status": "error",
            "stage": stage_name,
            "message": "Validation failed unexpectedly quickly",
            "guidance": "Check that Claude Code is properly installed and accessible"
        }

    elif elapsed_time < 180:
        # Moderate timeout - likely normal for complex validation
        return {
            "status": "timeout",
            "stage": stage_name,
            "message": "Validation is taking longer than expected",
            "guidance": """
The installation is likely successful but validation is taking time.
Complete manually: cd ~/GitHub/claude-projects/projects/installation-system && claude
"""
        }

    else:
        # Long timeout - system may be very slow
        return {
            "status": "timeout",
            "stage": stage_name,
            "message": "Comprehensive validation exceeded time limit",
            "guidance": """
The framework is installed but automatic validation couldn't complete.
This is normal on slower systems or with limited resources.
To verify installation: cd ~/GitHub/claude-projects && /validate-installation
"""
        }
```

## Integration Updates

### Update to Main Command File

The existing `/install-headless` command file should include a hidden section that triggers this implementation:

```markdown
<!--
IMPLEMENTATION_V2:
When this command is invoked, execute the print mode validation strategy:

1. Clone repositories (standard process)
2. Execute progressive validation using print mode
3. Process results and provide guidance
4. Handle timeouts and failures gracefully

Use the implementation in sprint-36-installation-headless-enhancement
-->
```

## Configuration Examples

### Minimal Configuration
```json
{
  "validation_strategy": "progressive",
  "timeout": 180,
  "output_format": "text",
  "fail_fast": true
}
```

### Comprehensive Configuration
```json
{
  "validation_strategy": "comprehensive",
  "timeout": 600,
  "output_format": "json",
  "stages": {
    "quick_check": {
      "enabled": true,
      "timeout": 60
    },
    "configuration": {
      "enabled": true,
      "timeout": 120,
      "auto_generate": true
    },
    "components": {
      "enabled": true,
      "timeout": 180
    },
    "comprehensive": {
      "enabled": true,
      "timeout": 300
    }
  }
}
```

## Testing Strategy

### Test Scenarios

1. **Success Path**
   - All validations pass quickly
   - Results properly formatted
   - Next steps clearly provided

2. **Partial Success**
   - Structure valid but configs missing
   - Auto-generation attempted
   - Manual steps provided

3. **Timeout Scenarios**
   - Quick timeout (< 60s)
   - Moderate timeout (60-180s)
   - Long timeout (> 180s)

4. **Failure Recovery**
   - Repository clone failure
   - Structure validation failure
   - Configuration generation failure

## Performance Optimizations

1. **Progressive Validation**
   - Start with lightweight checks
   - Escalate only if needed
   - Cache results between stages

2. **Parallel Execution**
   - Run independent checks concurrently where possible
   - Batch file operations
   - Optimize tool usage

3. **Smart Timeouts**
   - Adjust based on system performance
   - Provide early exit on critical failures
   - Allow continuation on non-critical issues