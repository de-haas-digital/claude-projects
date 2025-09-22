# Single Repository Consolidation - Validation Checklist

## Pre-Migration Validation

### Backup Verification
- [ ] Full backup created at ~/GitHub/claude-projects.backup
- [ ] Backup integrity verified
- [ ] Git history preserved in backup
- [ ] All uncommitted changes saved

### Asset Inventory
- [ ] All framework agents identified
- [ ] All builder agents identified
- [ ] All domain agents identified
- [ ] All hooks catalogued
- [ ] All output styles listed
- [ ] All commands documented
- [ ] All scripts accounted for

## Post-Migration Validation

### Structure Validation

#### Directory Structure
- [ ] .claude/ directory contains all components
- [ ] .claude/agents/ has all agents with correct prefixes
- [ ] .claude/hooks/ has all hooks
- [ ] .claude/output-styles/ has all styles
- [ ] .claude/commands/ has all commands
- [ ] .claude/scripts/ has all scripts
- [ ] projects/ contains all domain projects
- [ ] ops/ contains operational tools

#### Naming Conventions
- [ ] Framework components use `framework-` prefix
- [ ] Builder components use `builder-` or `claude-projects-` prefix
- [ ] Domain components use `{domain}-` prefix
- [ ] No naming conflicts exist

### Component Functionality

#### Agents Testing
- [ ] Test framework-validator agent
- [ ] Test claude-projects-builder agent
- [ ] Test claude-projects-subagent-builder agent
- [ ] Test domain-specific agent (pick one from each domain)
- [ ] Verify agent discovery works

#### Hooks Testing
- [ ] Test pre-commit hook execution
- [ ] Test post-commit hook execution
- [ ] Test prompt-submit hook
- [ ] Verify hook permissions (executable)

#### Output Styles Testing
- [ ] Load framework output style
- [ ] Load builder output style
- [ ] Load domain output style
- [ ] Verify style switching works

#### Commands Testing
- [ ] Test /help command
- [ ] Test domain-specific command
- [ ] Verify command registration

### Distribution Engine

#### Single-Repo Mode
- [ ] .distribution-config exists with correct settings
- [ ] Distribution engine recognizes single-repo mode
- [ ] Engine exits cleanly without moving files
- [ ] Distribution logic preserved for future use

#### Mode Switching
- [ ] Mode switcher script created
- [ ] Can switch to single-repo mode
- [ ] Can switch to multi-repo mode (configuration only)
- [ ] Configuration persists correctly

### Documentation

#### MANIFEST Files
- [ ] Consolidated MANIFEST.md created
- [ ] All assets listed in MANIFEST
- [ ] Sections for Framework, Builder, Domain assets
- [ ] Distribution rules preserved for future

#### Configuration Files
- [ ] Root CLAUDE.md updated for single-repo
- [ ] Domain CLAUDE.md files updated if needed
- [ ] README.md reflects new structure

#### Guides and Documentation
- [ ] Workflow documentation complete
- [ ] Migration plan documented
- [ ] Rollback procedure documented
- [ ] Future splitting guide included

### Git and Version Control

#### Repository State
- [ ] All changes committed
- [ ] No untracked files lost
- [ ] Git history intact
- [ ] Branch structure preserved

#### Remote Repository
- [ ] Ready for push to remote
- [ ] No sensitive data exposed
- [ ] .gitignore properly configured

### Integration Testing

#### Framework Integration
- [ ] Claude can discover all components
- [ ] Components work together correctly
- [ ] No broken references between components

#### Sprint Workflow
- [ ] Can create new sprints
- [ ] Sprint ceremonies work
- [ ] Sprint artifacts generate correctly

#### Development Workflow
- [ ] Can add new agents
- [ ] Can add new styles
- [ ] Can add new hooks
- [ ] Can create new domains

## Validation Sign-off

### Critical Checks
- [ ] NO DATA LOSS - All assets present and accounted for
- [ ] NO FUNCTIONALITY LOSS - All features still work
- [ ] NO BREAKING CHANGES - Existing workflows function
- [ ] FUTURE FLEXIBILITY - Can split repositories later

### Performance Checks
- [ ] Repository size acceptable
- [ ] Git operations performant
- [ ] Component loading fast
- [ ] No noticeable degradation

### Final Approval
- [ ] Development team notified
- [ ] Documentation published
- [ ] Rollback plan ready if needed
- [ ] Success criteria met

## Rollback Trigger Points

Initiate rollback if:
- [ ] Any data loss detected
- [ ] Critical functionality broken
- [ ] Performance severely degraded
- [ ] Team consensus against change

## Post-Validation Actions

1. [ ] Update team on successful consolidation
2. [ ] Archive multi-repo documentation
3. [ ] Create training materials for new workflow
4. [ ] Schedule review in 30 days
5. [ ] Document lessons learned

---

**Validation Complete**: ___________
**Validated By**: ___________
**Date**: ___________
**Sprint Status**: Ready for closure ☐