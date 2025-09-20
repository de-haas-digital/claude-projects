# Revised Implementation Plan

## Overview
Implement the installation system improvements with proper separation between CLAUDE.md (configuration) and output-style (behaviors).

## Phase 1: Update CLAUDE.md to Minimal Configuration

### File: `/Users/stephan/GitHub/claude-projects/projects/installation-system/CLAUDE.md`

**Action**: Replace entire file with minimal configuration

```markdown
# Installation System Domain Configuration

**Domain**: installation-system
**Style**: installation-system
**Version**: 4.0
**Type**: framework
**Registry**: public

## Overview

The user has navigated here after cloning the framework to complete setup.
The installation-system output-style provides all specialized behaviors.

## Components

- **Output Style**: installation-system.md (provides proactive installation guidance)
- **Agents**: environment-checker, installation-orchestrator, gap-detector, validator
- **Commands**: /install-framework, /validate-installation, /install-headless
```

**Time**: 2 minutes

## Phase 2: Enhance Output-Style with Proactive Behaviors

### File: `/Users/stephan/GitHub/claude-projects/projects/installation-system/.claude/output-styles/installation-system.md`

**Actions**: Add four new sections

#### 2.1 Add Immediate Activation Section
- Location: After `<instructions>` tag
- Content: Proactive greeting template
- Automatic validation triggers

#### 2.2 Add Natural Language Section
- Location: After Immediate Activation
- Content: Phrase recognition patterns
- Natural conversation flows

#### 2.3 Add Proactive Validation Section
- Location: After Natural Language
- Content: Continuous validation rules
- Auto-fix patterns

#### 2.4 Update Success Confirmation
- Location: Replace existing success section
- Content: Clear completion criteria
- Next steps guidance

**Time**: 10 minutes

## Phase 3: Update Root README with Installation Prompt

### File: `/Users/stephan/GitHub/claude-projects/README.md`

**Action**: Update installation section with new prompt box

```markdown
## 🚀 Quick Start - Copy This Complete Installation Command!

Copy and paste this exact prompt into Claude Code:

```
Please install the Claude Projects Framework for me. Here's what I need you to do:

1. First, install GitHub CLI (gh-cli) if I don't have it already
2. Then use gh-cli to read the READMEs from these repos:
   - https://github.com/claude-projects/framework
   - https://github.com/claude-projects/builder
   - https://github.com/claude-projects/projects
3. After reading the instructions, clone all three repos to ~/GitHub/claude-projects
4. Guide me to the installation system to complete setup

Start by checking for gh-cli and installing it if needed.
```
```

**Also add**: Hidden instructions for Claude in HTML comments

**Time**: 5 minutes

## Phase 4: Create Supporting Documents

### 4.1 Installation Prompts Reference
**File**: `99-artifacts/installation-prompts.md`

Content:
- Standard installation prompt
- Troubleshooting prompt
- Validation prompt
- Update prompt

### 4.2 Testing Guide
**File**: `99-artifacts/testing-guide.md`

Content:
- Test scenarios
- Expected behaviors
- Validation checks

**Time**: 5 minutes

## Phase 5: Testing and Validation

### Test Scenarios

1. **Minimal CLAUDE.md Test**
   - Navigate to installation-system
   - Verify output-style loads
   - Confirm behaviors activate

2. **Proactive Greeting Test**
   - Start Claude in directory
   - Verify immediate greeting
   - Check auto-validation runs

3. **Natural Language Test**
   - Say "yes" instead of command
   - Try "help" and "explain"
   - Test error descriptions

4. **End-to-End Test**
   - Full installation flow
   - Verify all steps work
   - Confirm success message

**Time**: 10 minutes

## Implementation Sequence

```
1. Update CLAUDE.md (2 min)
    ↓
2. Enhance output-style (10 min)
    ↓
3. Update root README (5 min)
    ↓
4. Create support docs (5 min)
    ↓
5. Test everything (10 min)
```

**Total Time**: ~32 minutes

## Success Criteria

- [ ] CLAUDE.md is minimal (< 20 lines)
- [ ] Output-style has proactive greeting
- [ ] Natural language works
- [ ] Auto-validation runs
- [ ] Root README has clear prompt
- [ ] Installation flows smoothly
- [ ] No duplication between files

## Risk Mitigation

### Risk: Output-style doesn't load
**Mitigation**: Verify style name matches exactly

### Risk: Proactive greeting doesn't trigger
**Mitigation**: Test activation section placement

### Risk: Natural language not recognized
**Mitigation**: Add more phrase variations

## Key Principles

1. **CLAUDE.md = Configuration only**
2. **Output-style = All behaviors**
3. **No duplication between files**
4. **Natural language first**
5. **Proactive always**

## Rollback Plan

If issues occur:
1. Keep original CLAUDE.md backup
2. Revert output-style changes
3. Test with minimal changes first
4. Incrementally add features