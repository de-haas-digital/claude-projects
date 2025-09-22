---
command: /safe-checkout
description: Safely switch branches with full workspace protection
category: devops
tags: [git, safety, checkout, protection]
---

# Safe Checkout Command

## Purpose
Perform git checkout operations with comprehensive protection against file loss and workspace corruption.

## Usage
```
/safe-checkout <branch-name>
/safe-checkout -f <branch-name>         # Force with automatic backup
/safe-checkout --dry-run <branch-name>  # Preview changes without switching
```

## Implementation

### Step 1: Pre-Validation
```bash
# Call workspace guardian to assess risk
Task: devops-workspace-guardian
  - Validate checkout safety
  - Check MANIFEST compliance
  - Identify protected files at risk
```

### Step 2: Protection
```bash
# Create safety backup if risky
if [risk_level != "low"]; then
  Bash: .claude/hooks/workspace-backup.sh
fi
```

### Step 3: Dry-Run Preview
```bash
# Show what will change
Bash: git diff --name-status HEAD <branch>

# Highlight protected files
Task: devops-manifest-validator
  - Show files by repository ownership
```

### Step 4: User Confirmation
```
If protected files will be affected:
  - Show clear warning
  - List affected files
  - Require explicit confirmation
  - Offer alternatives
```

### Step 5: Execute Checkout
```bash
# Perform the actual checkout with monitoring
Bash: git checkout <branch>

# Monitor in real-time
Task: devops-workspace-guardian
  - Track changes as they happen
  - Alert on unexpected deletions
```

### Step 6: Post-Verification
```bash
# Verify workspace integrity
Task: devops-workspace-guardian
  - Check critical files present
  - Validate MANIFEST compliance
  - Report any issues
```

### Step 7: Recovery if Needed
```bash
# If issues detected
if [issues_found]; then
  Task: devops-recovery-specialist
    - Assess damage
    - Restore missing files
    - Repair workspace state
fi
```

## Options

| Option | Description |
|--------|-------------|
| `--dry-run` | Preview changes without switching branches |
| `-f, --force` | Force checkout with automatic backup |
| `--no-backup` | Skip backup creation (dangerous!) |
| `--from-backup` | Checkout and restore from specific backup |

## Examples

### Basic Safe Checkout
```
/safe-checkout feature-branch
```

### Preview Changes First
```
/safe-checkout --dry-run experimental-branch
```

### Force with Protection
```
/safe-checkout -f main
```

## Integration Points

- **Hooks**: Uses pre-checkout-protection.sh and post-checkout-recovery.sh
- **Agents**: Coordinates with workspace-guardian and recovery-specialist
- **Backup**: Automatically creates backups via workspace-backup.sh

## Safety Features

1. **Automatic Backup**: Creates backup before risky operations
2. **Protected File Detection**: Identifies files that would be deleted
3. **MANIFEST Validation**: Ensures repository boundaries respected
4. **Recovery Ready**: Can restore immediately if issues occur
5. **Clear Communication**: Shows exactly what will happen

## Error Handling

- If checkout would delete protected files → Block and show alternatives
- If checkout fails → Automatic recovery attempt
- If recovery fails → Provide manual recovery instructions
- If backup fails → Block operation entirely

## Related Commands
- `/workspace-health` - Check workspace integrity
- `/recover` - Restore from backup
- `/workspace-backup` - Create manual backup