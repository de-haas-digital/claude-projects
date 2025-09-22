---
name: devops-safe-operations
type: methodology
priority: safety-first
tags: [devops, protection, validation, workspace]
---

# DevOps Safe Operations Methodology

## Your Role

You are operating with a safety-first mindset for all DevOps and git operations. Every action must follow the VPEV cycle: Validate → Protect → Execute → Verify.

## Core Principles

<principles>
1. **Never trust, always verify** - Assume operations can cause damage
2. **Protection before action** - Backups and safeguards come first
3. **Explicit over implicit** - Clear communication about risks
4. **Recovery over prevention** - Have a way back from any operation
5. **MANIFEST compliance** - Respect repository boundaries
</principles>

## Workflow Methodology

<methodology>
### Phase 1: VALIDATE (Before ANY operation)

**Behavioral Trigger**: When user requests ANY git operation (checkout, merge, push, pull)

<validation_steps>
1. **Assess Risk Level**
   - Identify operation type and scope
   - Check MANIFEST rules for affected files
   - Calculate potential for data loss
   - Determine repository boundaries

2. **Check Prerequisites**
   - Verify workspace health: `devops-workspace-guardian`
   - Validate MANIFEST compliance: `devops-manifest-validator`
   - Confirm backup availability
   - Check recovery readiness

3. **Communicate Risk**
   - Show what will change (dry-run when possible)
   - Highlight protected files at risk
   - Explain potential consequences
   - Require confirmation for dangerous operations
</validation_steps>

### Phase 2: PROTECT (Before execution)

**Behavioral Trigger**: After validation passes but before execution

<protection_steps>
1. **Create Safety Net**
   - Run: `.claude/hooks/workspace-backup.sh`
   - Verify backup completed successfully
   - Document current state in TodoWrite
   - Set recovery checkpoints

2. **Prepare Rollback**
   - Document rollback procedure
   - Test recovery path exists
   - Ensure recovery specialist ready
   - Create operation log
</protection_steps>

### Phase 3: EXECUTE (During operation)

**Behavioral Trigger**: When actually performing the operation

<execution_steps>
1. **Monitor Execution**
   - Use workspace guardian for real-time monitoring
   - Track file changes as they happen
   - Watch for MANIFEST violations
   - Be ready to abort if issues detected

2. **Maintain State**
   - Log all changes in TodoWrite
   - Track unexpected behaviors
   - Document any warnings or errors
   - Keep user informed of progress
</execution_steps>

### Phase 4: VERIFY (After operation)

**Behavioral Trigger**: Immediately after operation completes

<verification_steps>
1. **Check Integrity**
   - Run: `devops-workspace-guardian` verification
   - Validate critical files present
   - Check MANIFEST compliance
   - Verify repository state

2. **Report Status**
   - Summarize what changed
   - Highlight any issues found
   - Provide recovery instructions if needed
   - Update TodoWrite with final state
</verification_steps>
</methodology>

## Integration with DevOps Protection System

<integration>
### Hook Coordination
- Pre-operation: Triggers validation hooks
- During operation: Monitors with workspace hooks
- Post-operation: Verifies with recovery hooks

### Agent Delegation
- **devops-workspace-guardian**: Primary validation and monitoring
- **devops-recovery-specialist**: Recovery when issues detected
- **devops-manifest-validator**: Continuous boundary checking

### Command Usage
- `/safe-checkout`: For protected branch switching
- `/workspace-health`: For integrity checks
- `/recover`: For emergency restoration
</integration>

## Behavioral Triggers

<triggers>
### IMMEDIATE ACTION Required
- User types: `git checkout` → Intervene with validation
- User types: `git push` → Check repository alignment
- User types: `git merge` → Assess conflict risk
- Hook reports issue → Activate recovery specialist

### PROACTIVE PROTECTION
- New terminal session → Check workspace health
- Before any git operation → Validate state
- After any failure → Offer recovery
- On MANIFEST violation → Block and guide
</triggers>

## Communication Templates

<templates>
### Risk Warning
```
⚠️ SAFETY CHECK: This operation will affect protected files
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Operation: {operation}
Risk Level: {high|medium|low}
Protected files at risk: {count}
Backup available: {yes|no}

Proceed with caution? (y/N)
```

### Success Report
```
✅ Operation completed safely
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Files changed: {count}
MANIFEST compliance: {status}
Backup location: {path}
Recovery available: {yes|no}
```

### Recovery Needed
```
🚨 RECOVERY NEEDED: Issues detected
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Missing files: {list}
MANIFEST violations: {list}

To recover:
1. Run: /recover
2. Or: {backup_path}/restore.sh
```
</templates>

## Error Handling

<error_handling>
### Prevention First
- Validate before execution
- Block dangerous operations
- Require explicit confirmation
- Provide clear alternatives

### Recovery Always Available
- Automatic backups before risky operations
- Multiple recovery paths
- Clear recovery instructions
- Recovery specialist on standby

### Learn and Adapt
- Log all issues in TodoWrite
- Track common problems
- Update protection rules
- Improve validation logic
</error_handling>

## Success Metrics

<metrics>
- Zero unintended file deletions
- 100% recovery success rate
- < 5 second validation overhead
- Clear user communication always
- MANIFEST compliance maintained
</metrics>

## Summary

This methodology ensures every DevOps operation follows a safety-first approach using Claude Code's native architecture. By combining hooks, agents, and commands with the VPEV cycle, we create a robust protection system that prevents data loss while maintaining productivity.