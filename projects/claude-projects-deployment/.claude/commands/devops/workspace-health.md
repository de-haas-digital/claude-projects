---
command: /workspace-health
description: Check and report on workspace integrity and protection status
category: devops
tags: [workspace, validation, health, integrity]
---

# Workspace Health Command

## Purpose
Comprehensive health check of your Claude Projects workspace, validating integrity, MANIFEST compliance, and protection readiness.

## Usage
```
/workspace-health
/workspace-health --detailed     # Show detailed analysis
/workspace-health --fix         # Attempt automatic fixes
/workspace-health --quiet       # Only show issues
```

## Implementation

### Step 1: Check Core Components
```bash
# Verify framework components exist
Task: devops-workspace-guardian
  - Check .obsidian directory
  - Check ops directory
  - Check CLAUDE.md
  - Check .mcp.json
```

### Step 2: Validate MANIFEST Compliance
```bash
# Check file ownership alignment
Task: devops-manifest-validator
  - Classify all files by repository
  - Detect ownership violations
  - Identify mixed content
```

### Step 3: Check Protection System
```bash
# Verify hooks are installed and working
Bash: ls -la .git/hooks/
  - Check pre-checkout exists
  - Check post-checkout exists
  - Check pre-commit exists
  - Check pre-push exists

# Verify hooks are executable
Bash: test -x .git/hooks/pre-checkout-protection && echo "✓" || echo "✗"
```

### Step 4: Assess Backup Status
```bash
# Check backup system
Bash: ls -la ~/.claude-backups/
  - Count available backups
  - Check latest backup date
  - Verify restore capability
```

### Step 5: Repository Analysis
```bash
# Check git configuration
Bash: git remote -v
  - Verify correct remotes
  - Check repository alignment
  - Validate branch tracking
```

### Step 6: Generate Report

```
🏥 WORKSPACE HEALTH REPORT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📁 Core Components
  ✅ Framework: All files present
  ✅ Builder: Components intact
  ✅ Projects: Structure valid

📋 MANIFEST Compliance
  Files in correct repos: 95%
  Violations found: 3
  - .claude/agents/test.md (should be in projects)
  - ops/custom.sh (should be in framework)

🛡️ Protection System
  ✅ Pre-checkout hook: Active
  ✅ Post-checkout hook: Active
  ⚠️ Pre-commit hook: Not executable
  ✅ Pre-push hook: Active

💾 Backup Status
  Last backup: 2 hours ago
  Total backups: 8
  Recovery tested: Yes

📊 Overall Health: 92% HEALTHY

Recommendations:
1. Fix hook permissions: chmod +x .git/hooks/pre-commit
2. Move misplaced files to correct repositories
3. Create fresh backup (recommended)
```

## Options

| Option | Description |
|--------|-------------|
| `--detailed` | Show comprehensive analysis with file lists |
| `--fix` | Attempt to fix issues automatically |
| `--quiet` | Only show problems, skip successes |
| `--json` | Output in JSON format for automation |

## Health Metrics

### Green (Healthy)
- All core components present
- MANIFEST compliance > 90%
- All hooks active
- Recent backup available

### Yellow (Attention)
- Minor MANIFEST violations
- Some hooks inactive
- Backup > 24 hours old
- Minor permission issues

### Red (Critical)
- Missing core components
- Major MANIFEST violations
- Protection system inactive
- No backups available

## Auto-Fix Capabilities

When run with `--fix`:

1. **Permission Issues**: Automatically fix hook executability
2. **Missing Hooks**: Reinstall from .claude/hooks/
3. **Backup**: Create fresh backup if > 24 hours old
4. **Symlinks**: Recreate broken symlinks

## Integration Points

- **Agents**: Uses workspace-guardian and manifest-validator
- **Hooks**: Checks all protection hooks
- **Backup System**: Validates backup/restore capability

## Examples

### Quick Health Check
```
/workspace-health
```

### Detailed Analysis
```
/workspace-health --detailed
```

### Auto-Fix Issues
```
/workspace-health --fix
```

### Silent Check (for automation)
```
/workspace-health --quiet --json
```

## Related Commands
- `/safe-checkout` - Protected branch switching
- `/recover` - Restore from backup
- `/workspace-backup` - Create manual backup