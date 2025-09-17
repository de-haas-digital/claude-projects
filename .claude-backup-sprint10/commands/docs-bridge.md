---
name: docs:bridge
description: Execute documentation commands triggered by hooks (Hook-to-Command Bridge)
type: bridge
category: automation
---

# Documentation Command Bridge

## Purpose
This command serves as the bridge between hooks and documentation generation commands, following the Hook-to-Agent Cascade Pattern established in the claude-projects architecture.

## Hook-to-Command Bridge Pattern

```mermaid
graph LR
    A[File Change] --> B[Documentation Hook]
    B --> C[Signal File Created]
    C --> D[docs:bridge Command]
    D --> E[Architecture-Aware Command Execution]
    E --> F[Documentation Updated]
```

## Command Definition

```yaml
name: docs:bridge
description: Execute documentation commands from hook signals
bridge_pattern: hook_to_command
signal_directory: /tmp/claude-docs-signals/

workflow:
  phase_1_signal_detection:
    - scan_signal_directory
    - validate_signal_files
    - prioritize_by_urgency
    
  phase_2_command_parsing:
    - parse_signal_json
    - validate_command_syntax
    - determine_execution_context
    
  phase_3_architecture_validation:
    - verify_repository_context
    - validate_architecture_compliance
    - confirm_command_appropriateness
    
  phase_4_command_execution:
    - execute_documentation_command
    - monitor_execution_status
    - handle_errors_and_retries
    
  phase_5_cleanup:
    - archive_completed_signals
    - log_execution_results
    - trigger_next_phase_if_needed

execution_modes:
  - manual: "docs:bridge --execute --signal=<file>"
  - batch: "docs:bridge --execute-all --priority=high"
  - automatic: "docs:bridge --daemon --watch-signals"
```

## Signal File Format

### Standard Signal Structure
```json
{
  "hook": "post-write-trigger-docs-update",
  "timestamp": "2025-09-11T15:30:00Z", 
  "trigger_file": "/path/to/changed/file.md",
  "repository_type": "development|framework|user_workspace",
  "command": "docs:development --section=architecture --update",
  "reason": "Architecture change requires documentation update",
  "priority": "high|medium|low"
}
```

### Architecture Sync Signal
```json
{
  "hook": "post-architecture-docs-sync",
  "timestamp": "2025-09-11T15:30:00Z",
  "trigger_file": "/path/to/adr-004.md",
  "repository_target": "development",
  "command": "docs:development --section=architecture --adr-sync", 
  "reason": "ADR change requires cross-repository documentation sync",
  "priority": "high",
  "cross_repository": true
}
```

## Command Execution Logic

### Repository-Aware Execution
```bash
#!/bin/bash
# docs:bridge execution logic

execute_documentation_command() {
    local signal_file="$1"
    local command=$(jq -r '.command' "$signal_file")
    local repo_type=$(jq -r '.repository_type' "$signal_file")
    local priority=$(jq -r '.priority' "$signal_file")
    
    # Validate architecture compliance
    case "$repo_type" in
        "development")
            if [[ ! "$command" =~ ^docs:development ]]; then
                echo "ERROR: Invalid command for development repository: $command"
                return 1
            fi
            ;;
        "framework") 
            if [[ ! "$command" =~ ^docs:framework ]]; then
                echo "ERROR: Invalid command for framework repository: $command"
                return 1
            fi
            ;;
        "user_workspace")
            if [[ ! "$command" =~ ^workspace: ]]; then
                echo "ERROR: Invalid command for user workspace: $command" 
                return 1
            fi
            ;;
    esac
    
    # Execute command via Task tool
    echo "Executing: $command"
    # This would invoke the actual command execution
}
```

## Usage Examples

### Manual Execution
```bash
# Execute specific signal file
docs:bridge --execute --signal=/tmp/claude-docs-signals/docs-update-1631367000.json

# Execute all high priority signals
docs:bridge --execute-all --priority=high

# Execute all pending signals
docs:bridge --execute-all
```

### Automated Execution
```bash
# Run as daemon watching for new signals
docs:bridge --daemon --interval=30s

# Execute and monitor
docs:bridge --execute-all --monitor --timeout=300s
```

### Integration with Existing Workflow
```bash  
# Called from hooks (already created signal)
docs:bridge --execute --latest

# Called from commands (manual trigger)
docs:bridge --trigger --command="docs:framework --update" --reason="Manual update"
```

## Bridge Implementation

### Signal Processing Pipeline
1. **Signal Discovery**: Scan signal directory for new files
2. **Validation**: Parse JSON and validate command syntax
3. **Prioritization**: Order by priority and timestamp
4. **Architecture Check**: Ensure command matches repository type
5. **Execution**: Execute documentation command via appropriate method
6. **Cleanup**: Archive completed signals and log results

### Error Handling
- **Invalid Signals**: Log error and move to error directory
- **Command Failures**: Retry with exponential backoff
- **Architecture Violations**: Block execution and alert
- **Resource Limits**: Queue signals for later execution

### Monitoring and Logging
```bash
# Signal processing log
echo "$(date): Processing signal from hook: $hook_name"
echo "$(date): Command: $command"  
echo "$(date): Repository: $repo_type"
echo "$(date): Execution result: $status"
```

## Integration with Architecture

### Repository Type Validation
- **Development Repository**: Only `docs:development` commands allowed
- **Framework Repository**: Only `docs:framework` commands allowed  
- **User Workspace**: Only `workspace:` commands allowed
- **Cross-Repository**: Special handling for architecture sync

### Architecture-Aware Command Routing
```yaml
routing_rules:
  development_repository:
    - "docs:development --section=architecture"
    - "docs:development --section=methodology" 
    - "docs:development --update"
    
  framework_repository:
    - "docs:framework --section=getting-started"
    - "docs:framework --section=components"
    - "docs:framework --update"
    
  user_workspace:
    - "workspace:init --refresh"
    - "workspace:validate --structure"
```

## Security and Safety

### Command Validation
- Only predefined documentation commands allowed
- Repository type must match command type  
- No arbitrary command execution
- Signal source validation required

### Signal Integrity
- JSON schema validation for all signals
- Timestamp verification for signal freshness
- Hook source authentication
- Command parameter sanitization

## Success Metrics

### Automation Metrics
- Signal processing time: < 30 seconds
- Command execution success rate: > 95%
- Architecture compliance: 100%
- Error recovery time: < 60 seconds

### Documentation Quality  
- Documentation currency: Updated within 1 hour of changes
- Cross-repository consistency: 100% sync success
- Command execution reliability: > 99% uptime

---

**Integration**: Hook-to-Command Bridge Pattern
**Architecture**: Sprint 38 Documentation Architecture
**Purpose**: Automated documentation generation via hooks