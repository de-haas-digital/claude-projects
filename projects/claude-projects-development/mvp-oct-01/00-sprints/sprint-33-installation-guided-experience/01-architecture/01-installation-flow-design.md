# Installation Flow Design

## Overview
Redesign the installation system to provide an immediate, intelligent, proactive experience when users navigate to the installation-system directory.

## Core Principle
**CLAUDE.md is context/instructions FOR Claude, not user documentation**

## User Journey

### 0. Initial Setup
MUST be already installed
- claude code
Then claude code installs
- gh-cli

### 1. Discovery Phase
```
User prompts to install repos with possibly such a prompt (where to we guide the user to use that prompt?):
please help me to install claude-projects. Use your gh-cli to connect to the three repos: framework, builder, and projects that you find at [https://github.com/claude-projects](https://github.com/claude-projects). Make sure you read instructions before you clone.

Claude Code
    ↓
Opens root README.md
    ↓
Sees clear instruction: "cd projects/installation-system && claude"
    ↓
Follows instruction
```

### 2. Activation Phase
```
User starts Claude in installation-system/
    ↓
CLAUDE.md loads into Claude's context
    ↓
Claude immediately recognizes installation intent
    ↓
Claude proactively greets and offers help
```

### 3. Guided Installation Phase
```
Claude presents options clearly
    ↓
User responds naturally (no command knowledge required)
    ↓
Claude runs checks automatically
    ↓
Claude guides through each step
    ↓
Claude validates continuously
    ↓
Claude fixes issues immediately
```

## Key Components

### 1. Root README.md Updates

**Purpose**: Direct users clearly to installation-system directory

**Key Message**:
- Start here for installation
- Navigate to specific directory
- Claude will guide you automatically

### 2. Installation-System CLAUDE.md

**Purpose**: Instructions to Claude on how to behave

**Key Instructions**:
- Be immediately proactive
- Assume installation intent
- Offer help without being asked
- Guide interactively
- Validate continuously
- Fix automatically

### 3. Expected Claude Behavior

**Opening Response Pattern**:
```
"Welcome to the Claude Projects Installation System! 🚀

I see you're in the installation-system directory, which means you're
ready to set up the framework.

I can help you with:
• Install the framework - I'll guide you through each step
• Validate existing installation - Check if everything is working
• Fix specific issues - Tell me what's not working

What would you like to do? (Just say 'install' to begin)"
```

**Proactive Behaviors**:
- Don't wait for /commands
- Respond to natural language
- Explain while doing
- Anticipate common issues
- Provide clear next steps

## Implementation Strategy

### Phase 1: Update CLAUDE.md in installation-system
- Add proactive behavior instructions
- Include response templates
- Define trigger phrases
- Specify validation steps

### Phase 2: Update Root README.md
- Clear installation section
- Direct path to installation-system
- Explain automatic guidance

### Phase 3: Enhance Integration
- Ensure commands still work
- Maintain backward compatibility
- Test fresh install experience

## Success Metrics

1. **User Confusion**: Zero - clear path forward
2. **Time to Start**: < 30 seconds from clone to guidance
3. **Command Knowledge Required**: None - natural language works
4. **Installation Success Rate**: 100% with guidance
5. **Issue Auto-Resolution**: > 90% of common problems

## Risk Mitigation

### Risk: User starts Claude at wrong location
**Mitigation**: Add detection in root CLAUDE.md to redirect

### Risk: Claude not proactive enough
**Mitigation**: Strong, explicit instructions with examples

### Risk: User bypasses guided experience
**Mitigation**: Commands still work as fallback

## Testing Plan

1. Fresh clone test
2. Navigate to installation-system
3. Start Claude
4. Verify immediate greeting
5. Test natural language responses
6. Validate installation flow
7. Check error handling
8. Confirm success validation