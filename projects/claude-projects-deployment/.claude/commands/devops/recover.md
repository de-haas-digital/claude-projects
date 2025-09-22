---
command: /recover
description: Restore workspace from backups or git history
category: devops
tags: [recovery, backup, restore, emergency]
---

# Workspace Recovery Command

## Purpose
Restore lost files, fix broken workspace states, and recover from git operation disasters using multiple recovery strategies.

## Usage
```
/recover                           # Interactive recovery wizard
/recover --latest                  # Restore from latest backup
/recover --from <backup-id>        # Restore specific backup
/recover --file <path>             # Recover specific file
/recover --git-history <file>      # Recover from git history
/recover --emergency               # Full emergency recovery
```

## Implementation

### Step 1: Assess Damage
```bash
# Determine what needs recovery
Task: devops-recovery-specialist
  - Scan for missing files
  - Check MANIFEST compliance
  - Identify broken states
  - List recovery options
```

### Step 2: Recovery Strategy Selection

#### Strategy A: Latest Backup (Default)
```bash
# Use most recent backup
Bash: ~/.claude-backups/latest/restore.sh
  - Restore all backed up files
  - Preserve current changes where possible
  - Report what was restored
```

#### Strategy B: Specific Backup
```bash
# List available backups
Bash: ls -la ~/.claude-backups/

# Restore from selected backup
Bash: ~/.claude-backups/<backup-id>/restore.sh
```

#### Strategy C: Git History Recovery
```bash
# Search git history for lost file
Task: devops-recovery-specialist
  - Search all branches
  - Search reflog
  - Find last known good version
  - Restore file
```

#### Strategy D: Emergency Recovery
```bash
# Full workspace reconstruction
Task: devops-recovery-specialist
  - Restore from multiple sources
  - Rebuild .obsidian from template
  - Recreate ops structure
  - Restore hooks and scripts
  - Validate final state
```

### Step 3: Selective Recovery
```
If user wants specific files:
  - Show file picker
  - Preview file contents
  - Confirm restoration
  - Restore selected files only
```

### Step 4: Post-Recovery Validation
```bash
# Verify recovery success
Task: devops-workspace-guardian
  - Check restored files integrity
  - Validate MANIFEST compliance
  - Test hook functionality
  - Report recovery status
```

### Step 5: Create Fresh Backup
```bash
# Backup recovered state
Bash: .claude/hooks/workspace-backup.sh
  - Create new backup point
  - Mark as recovery checkpoint
```

## Recovery Strategies

### 1. Quick Recovery (< 1 minute)
- Latest backup restoration
- Automated validation
- No user interaction needed

### 2. Selective Recovery (< 5 minutes)
- Choose specific files/directories
- Preview before restore
- Merge with current state

### 3. Deep Recovery (< 10 minutes)
- Search git history
- Multiple source reconstruction
- Manual validation

### 4. Emergency Recovery (< 15 minutes)
- Complete workspace rebuild
- All sources utilized
- Full validation suite

## Recovery Sources

| Source | Speed | Completeness | Use When |
|--------|-------|--------------|----------|
| Latest Backup | Fast | High | First choice |
| Specific Backup | Fast | High | Known good state |
| Git History | Medium | Variable | File in git |
| Git Reflog | Slow | Variable | Recent loss |
| Template | Fast | Basic | Structure lost |

## Interactive Mode

When run without options, presents menu:

```
🚑 WORKSPACE RECOVERY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Current Issues Detected:
  ❌ Missing: .obsidian/workspace.json
  ❌ Missing: ops/setup/install.sh
  ⚠️ Modified: .claude/settings.json

Recovery Options:
  1. Restore from latest backup (2 hours ago)
  2. Restore from specific backup
  3. Recover specific files only
  4. Search git history
  5. Emergency full recovery
  6. Cancel

Choose option (1-6): _
```

## Options

| Option | Description |
|--------|-------------|
| `--latest` | Use most recent backup |
| `--from <id>` | Use specific backup |
| `--file <path>` | Recover single file |
| `--git-history` | Search git for file |
| `--emergency` | Full reconstruction |
| `--dry-run` | Preview without restoring |
| `--force` | Skip confirmations |

## Examples

### Quick Recovery
```
/recover --latest
```

### Recover Specific File
```
/recover --file .obsidian/workspace.json
```

### Emergency Recovery
```
/recover --emergency
```

### Interactive Recovery
```
/recover
```

## Error Handling

- **No backups available** → Try git history recovery
- **Git history not found** → Use templates
- **Recovery fails** → Provide manual instructions
- **Validation fails** → Show specific issues

## Post-Recovery Checklist

After recovery completes:
1. ✓ Run `/workspace-health` to verify
2. ✓ Check git status for changes
3. ✓ Test critical functionality
4. ✓ Create fresh backup
5. ✓ Document what was recovered

## Integration Points

- **Agents**: Uses recovery-specialist as primary agent
- **Validation**: Uses workspace-guardian for verification
- **Backups**: Integrates with backup system
- **Git**: Leverages git history and reflog

## Related Commands
- `/workspace-health` - Check workspace status
- `/workspace-backup` - Create backup
- `/safe-checkout` - Prevent future issues