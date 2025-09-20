# Message Bus Migration Rollback Strategy

## Overview

Comprehensive rollback plan to restore DEPENDENCIES.json pattern if message bus migration encounters critical issues.

## Rollback Triggers

### Automatic Triggers
- Service request success rate < 90%
- Average request time > SLA * 2
- Terminal crashes due to message bus code
- Message bus corruption/unavailability

### Manual Triggers
- User dissatisfaction > 20% complaints
- Critical production workflow broken
- Unforeseen technical issues
- Management decision to pause migration

## Rollback Levels

### Level 1: Immediate (5 minutes)
**Scope**: Feature flag disable
**Impact**: New service requests disabled, existing requests continue

```bash
# Terminal update
CLAUDE_MESSAGE_BUS=false claude-terminal

# Or environment disable
export CLAUDE_MESSAGE_BUS=false
```

**Actions**:
1. Set MESSAGE_BUS_ENABLED = false in claude-terminal
2. Users continue with existing DEPENDENCIES.json
3. No data loss, minimal disruption

### Level 2: Quick (30 minutes)
**Scope**: Restore copied agents for lean-canvas
**Impact**: Lean-canvas returns to agent copying pattern

```bash
# Restore from backup
cd projects/lean-canvas
mv .claude .claude.message-bus-backup
mv .claude.backup-pre-migration .claude

# Verify agents restored
ls .claude/agents/deep-research-*.md
```

**Actions**:
1. Restore .claude directories from backup
2. Reactivate DEPENDENCIES.json processing
3. Test agent functionality
4. Communicate to users

### Level 3: Complete (2 hours)
**Scope**: Full revert to pre-migration state
**Impact**: All message bus infrastructure disabled

```bash
# Git rollback
git checkout pre-message-bus-branch

# Remove message bus
rm -rf ~/.message-bus

# Verify terminal functionality
claude-terminal --version
```

**Actions**:
1. Git revert all migration commits
2. Remove message bus directory
3. Stop all monitors and processes
4. Full regression testing
5. User retraining if needed

## Rollback Procedures

### Pre-Rollback Checklist

□ **Backup current state**
```bash
# Backup message bus data
cp -r ~/.message-bus ~/.message-bus.backup-$(date +%Y%m%d)

# Backup updated domains
tar -czf domains-backup-$(date +%Y%m%d).tgz \
  projects/lean-canvas/.claude \
  projects/deep-research/.claude
```

□ **Document issues**
- Error messages and logs
- User complaints and impacts
- Performance metrics
- Timeline of problems

□ **Notify stakeholders**
- Users of affected domains
- Development team
- Management if significant

### Rollback Execution

#### Step 1: Stop Message Bus Activity
```bash
# Stop monitors
pkill -f "service-request-monitor"

# Clear pending requests (optional)
rm ~/.message-bus/requests/*.json

# Set maintenance mode
echo "maintenance" > ~/.message-bus/status
```

#### Step 2: Domain Restoration

**Lean-Canvas Restore**:
```bash
cd projects/lean-canvas

# Backup current state
mv .claude .claude.failed-migration

# Restore pre-migration backup
cp -r .claude.backup-pre-migration .claude

# Verify key agents restored
test -f .claude/agents/deep-research-executor.md || echo "ERROR: Agent missing"
test -f .claude/DEPENDENCIES.json || echo "ERROR: Dependencies missing"
```

**Deep-Research Cleanup**:
```bash
cd projects/deep-research

# Remove service artifacts
rm -rf .claude/services/
rm .claude/agents/service-handler.md
rm -rf services/req-*/

# Remove startup hooks
mv .claude/hooks/startup.sh .claude/hooks/startup.sh.disabled
```

#### Step 3: Terminal Restoration

**Code Rollback**:
```bash
# Git restore
git checkout HEAD~N claude-terminal.py  # N = commits to rollback

# Or restore from backup
cp claude-terminal.py.backup claude-terminal.py
```

**Configuration Reset**:
```python
# Ensure these are disabled
MESSAGE_BUS_ENABLED = False
DEPENDENCY_DEPRECATED = False

# Remove service commands
del COMMANDS['request-service']
del COMMANDS['check-request']
# ... etc
```

#### Step 4: Verification Testing

**Test Suite**:
```bash
# Test 1: Domain switching
claude-terminal switch lean-canvas
# Should resolve dependencies from DEPENDENCIES.json

# Test 2: Agent availability
ls projects/lean-canvas/.claude/agents/
# Should include deep-research-*.md

# Test 3: Research workflow
# Run lean-canvas research command
# Should use local agents
```

**User Testing**:
- Smoke test critical workflows
- Verify no functionality lost
- Check performance matches pre-migration
- Confirm user interfaces work

#### Step 5: Communication

**Internal Communication**:
```
Subject: Message Bus Migration Rollback Complete

The message bus migration has been rolled back due to [REASON].

Status:
- All domains restored to pre-migration state
- DEPENDENCIES.json pattern re-enabled
- Agent copying functionality restored
- No data loss occurred

Next Steps:
- Issue analysis and root cause identification
- Migration plan refinement
- Timeline for retry attempt

Contact: [support-contact]
```

**User Communication**:
```
Cross-Domain Services Migration Update

We've temporarily reverted to the previous system while addressing some technical issues. Your workflows continue to function normally.

What this means:
- No action required from you
- All existing functionality preserved
- We'll update you on the next migration attempt

Questions? Contact [support]
```

## Recovery Data Protection

### Message Bus Data
```bash
# Before rollback, save valuable data
mkdir rollback-recovery/
cp -r ~/.message-bus/requests/*.json rollback-recovery/pending-requests/
cp -r ~/.message-bus/responses/*.json rollback-recovery/completed-requests/

# Analyze for insights
jq '.service.name' rollback-recovery/pending-requests/*.json | sort | uniq -c
```

### Performance Metrics
```bash
# Save metrics for analysis
grep "service-request" ~/.claude/logs/* > rollback-recovery/performance.log
grep "ERROR" ~/.claude/logs/* > rollback-recovery/errors.log
```

## Post-Rollback Analysis

### Issue Investigation
1. **Root Cause Analysis**:
   - Technical failure points
   - Performance bottlenecks
   - User experience issues
   - Process breakdown

2. **Data Analysis**:
   - Request success rates
   - Performance metrics
   - Error patterns
   - User feedback

3. **Architecture Review**:
   - Design flaws identified
   - Integration points failure
   - Scalability concerns
   - Complexity issues

### Migration Plan Revision
1. **Technical Improvements**:
   - Fix identified issues
   - Add missing features
   - Improve error handling
   - Enhance monitoring

2. **Process Improvements**:
   - Better testing strategy
   - Staged rollout refinement
   - User training enhancement
   - Communication improvements

3. **Risk Mitigation**:
   - Additional safeguards
   - Better rollback triggers
   - Improved monitoring
   - Faster recovery procedures

## Success Criteria for Rollback

### Technical Success
- ✅ All domains functional
- ✅ Agent copying works
- ✅ DEPENDENCIES.json processed
- ✅ No missing functionality
- ✅ Performance matches baseline

### User Success
- ✅ No workflow disruption
- ✅ No retraining required
- ✅ Clear communication provided
- ✅ Confidence maintained
- ✅ Timeline for retry communicated

### Business Success
- ✅ Minimal downtime
- ✅ No data loss
- ✅ Stakeholder confidence
- ✅ Learning captured
- ✅ Improvement plan ready

## Rollback Prevention

### Pre-Migration
- Comprehensive testing in staging
- User acceptance testing
- Performance benchmarking
- Gradual rollout with metrics

### During Migration
- Real-time monitoring
- Circuit breakers for critical issues
- User feedback channels
- Immediate issue response

### Post-Migration
- Extended monitoring period
- User support channels
- Performance tracking
- Continuous improvement

## Timeline Recovery

After successful rollback:
- **Week 1**: Stabilize and analyze
- **Week 2**: Plan improvements
- **Week 3**: Implement fixes
- **Week 4**: Restart migration (if appropriate)

The goal is learning and eventual successful migration, not permanent rollback.