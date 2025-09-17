---
name: guardian:validate
allowed-tools: Task, Read, Grep
description: |
  Guardian cascade validation command - automatically triggers validation-specialist
  for files that require validation after changes.
  
  This command is designed to be triggered by hooks when critical files change.

parameters:
  - name: file_path
    description: Path to the file that needs validation
    required: true
    example: ".claude/agents/citation-manager.md"
  - name: component_type
    description: Type of component (output-style|agent|hook|config)
    required: false
    default: auto-detect
  - name: validation_scope
    description: Scope of validation to perform
    required: false
    default: full
---

# Guardian Validation Command

Automatically triggers validation-specialist when critical framework files are modified.

## Purpose

This command bridges the gap between hooks (bash scripts) and agents (Task tool).
When a hook detects a critical file change, it can trigger this command, which
then invokes the validation-specialist agent.

## Workflow

1. Hook detects critical file change
2. Hook triggers this command with file path
3. Command invokes validation-specialist
4. Validation results stored in ops/validation/
5. Next stage hooks can read validation results

## Usage from Hooks

Hooks can trigger this command by:
1. Writing a command request file
2. Using exit codes to signal command execution needed
3. Returning JSON with command invocation request

## Implementation

When invoked, this command:
1. Reads the guardian state if available
2. Determines component type if not specified
3. Invokes validation-specialist with appropriate parameters
4. Stores results for next cascade stage

```bash
# Example hook usage:
echo "COMMAND_REQUIRED: guardian:validate --file_path=$FILE_PATH" > /tmp/guardian-state/command.txt
```