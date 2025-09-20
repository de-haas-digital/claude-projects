# Installation System Testing Guide

## Test Scenarios

### 1. Minimal CLAUDE.md Test

**Setup**: Navigate to installation-system directory
```bash
cd ~/GitHub/claude-projects/projects/installation-system
```

**Test**: Start Claude
```bash
claude
```

**Expected**:
- CLAUDE.md loads (18 lines only)
- Output-style `installation-system` activates
- No behavioral instructions in CLAUDE.md

**Verify**:
- Check CLAUDE.md is minimal configuration only
- Confirm output-style provides all behaviors

### 2. Proactive Greeting Test

**Setup**: Start Claude in installation-system directory

**Expected Immediate Response**:
```
Welcome to the Claude Projects Installation System! 🚀

Perfect! I can see you've successfully cloned the framework repositories.
I'm now your installation guide and I'll help you complete the setup properly.

Let me check your installation status...
[automatic validation runs]
```

**Verify**:
- Greeting appears without user input
- Validation starts automatically
- Findings are presented clearly

### 3. Natural Language Test

**Test Cases**:

| User Says | Expected Response |
|-----------|-------------------|
| "yes" | Continues with installation |
| "help" | Explains current step in detail |
| "skip" | Skips optional component |
| "obsidian" | Focuses on Obsidian setup |
| "not working" | Starts diagnostics |

**Verify**:
- Commands are not required
- Natural phrases work
- Context-appropriate responses

### 4. Auto-Validation Test

**Trigger**: Any installation action

**Expected Behavior**:
```
[Action performed]
"Validating [what was done]..."
✅ [Component] verified working
OR
⚠️ Issue found: [description]
"Fixing automatically..."
✅ Fixed and verified
```

**Verify**:
- Every action is validated
- Issues are fixed immediately
- User is informed of fixes

### 5. End-to-End Installation Test

**Setup**: Fresh environment simulation

**Steps**:
1. Copy installation prompt from README
2. Paste into Claude Code
3. Watch gh-cli installation
4. Observe repository reading
5. See cloning process
6. Get guided to installation-system
7. Start new Claude session
8. Receive proactive greeting
9. Complete setup with guidance
10. Get success confirmation

**Success Criteria**:
- All steps complete smoothly
- Natural language interaction works
- Validation at each step
- Clear success message at end

### 6. Error Recovery Test

**Simulate Issues**:

1. **Missing Directory**
   - Delete ~/GitHub/claude-projects
   - Expected: Claude creates it

2. **No Git Config**
   - Unset git user.name/email
   - Expected: Claude guides configuration

3. **Permission Issues**
   - Set wrong permissions
   - Expected: Claude provides fix commands

**Verify**:
- Errors detected automatically
- Clear explanation provided
- Fix attempted or guided
- Validation confirms resolution

## Validation Checklist

### CLAUDE.md
- [ ] File is < 20 lines
- [ ] Only configuration content
- [ ] References output-style
- [ ] No behavioral instructions

### Output-Style
- [ ] Has immediate activation section
- [ ] Natural language patterns present
- [ ] Proactive validation rules
- [ ] Success templates included

### User Experience
- [ ] Immediate greeting on context load
- [ ] No commands required
- [ ] Natural conversation works
- [ ] Continuous validation
- [ ] Clear completion confirmation

### Integration
- [ ] Commands still work (/install-framework)
- [ ] Agents are used appropriately
- [ ] Backward compatibility maintained
- [ ] No duplication of instructions

## Performance Metrics

| Metric | Target | Measurement |
|--------|--------|-------------|
| Time to Greeting | < 2 seconds | From context load |
| Natural Language Success | 100% | Common phrases work |
| Validation Coverage | 100% | All steps validated |
| Error Recovery | > 90% | Auto-fixed |
| User Satisfaction | High | Clear, helpful guidance |

## Regression Tests

Ensure these still work:
- [ ] `/install-framework` command
- [ ] `/validate-installation` command
- [ ] `/install-headless` mode
- [ ] Agent coordination
- [ ] Hook execution

## Known Good Flows

### Flow 1: Happy Path
```
User: cd installation-system && claude
Claude: Welcome! [greeting]
User: yes
Claude: [proceeds with setup]
Result: Success in < 5 minutes
```

### Flow 2: Natural Language
```
User: help me install this
Claude: [recognizes intent, starts installation]
User: [uses only natural language throughout]
Result: Complete installation without commands
```

### Flow 3: Problem Recovery
```
User: something's wrong
Claude: [runs diagnostics]
Claude: Found issue: [description]
Claude: Fixing... ✅ Fixed!
Result: Problem resolved automatically
```