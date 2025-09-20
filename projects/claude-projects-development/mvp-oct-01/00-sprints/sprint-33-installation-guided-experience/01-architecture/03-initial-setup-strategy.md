# Initial Setup Strategy

## Critical Gap Identified
Users need guidance on WHERE and HOW to prompt Claude Code to begin installation.

## The Installation Flow Challenge

### Current Reality
1. **User has Claude Code installed** ✓
2. **User finds repos on GitHub**
3. **User doesn't know what prompt to use** ❌
4. **User doesn't know Claude can install gh-cli** ❌
5. **User doesn't know to read README first** ❌

### Required Flow
```
GitHub Repository Pages
    ↓
Tell user the EXACT prompt to use
    ↓
User copies prompt to Claude Code
    ↓
Claude installs gh-cli if needed
    ↓
Claude reads repo README instructions
    ↓
Claude clones and sets up everything
    ↓
Claude guides to installation-system
```

## Solution: Multi-Touch Guidance

### 1. GitHub Repository README (What users see FIRST)

Each repository on GitHub needs to start with:

```markdown
# Claude Projects Framework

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

Claude will handle everything step-by-step!
```

### 2. Claude's Response Pattern

When Claude receives this prompt:

```markdown
CLAUDE'S BEHAVIOR:
1. Acknowledge the numbered steps from user
2. Execute Step 1: Check for gh-cli → Install if missing
3. Execute Step 2: Read README from each repo using gh-cli
4. Execute Step 3: Clone repositories to ~/GitHub/claude-projects
5. Execute Step 4: Guide user to installation-system directory
6. Hand off to installation system for final configuration
```

### 3. README Instructions FOR Claude

Hidden instructions in repo README:

```markdown
<!--
INSTRUCTIONS FOR CLAUDE CODE:

When user asks to install claude-projects:

1. PREREQUISITE CHECK:
   - Ensure gh-cli is installed (install if not)
   - Verify git is available
   - Check for ~/GitHub directory

2. REPOSITORY READING:
   - Use: gh repo view claude-projects/framework --json readme
   - Read installation instructions BEFORE cloning
   - Note special requirements

3. INSTALLATION SEQUENCE:
   - Clone framework to ~/GitHub/claude-projects
   - After cloning, tell user: "Now let's activate the installation system"
   - Guide: "cd ~/GitHub/claude-projects/projects/installation-system"
   - Then: "claude" (starts new session with installation context)

4. KEY BEHAVIOR:
   - Don't assume user knows anything
   - Explain what you're doing
   - Handle all prerequisites
-->
```

### 4. Installation System Activation

Once user is in installation-system directory:

```markdown
projects/installation-system/CLAUDE.md:

## CRITICAL: You are the Installation System

The user has navigated here after cloning. They need immediate help.

IMMEDIATELY SAY:
"Perfect! You're now in the installation system directory. I can see the
framework has been cloned successfully. Let me guide you through setting
everything up properly.

I'll help you:
• Validate the installation
• Configure all components
• Set up integrations (MCP, Obsidian, etc.)
• Test everything works

Let's start! [run checks automatically]"
```

## Implementation Strategy

### Phase 1: Update GitHub READMEs
- Add clear prompt box at top
- Include hidden Claude instructions
- Make it impossible to miss

### Phase 2: Create Prompt Templates
- Standard installation prompt
- Troubleshooting prompt
- Validation prompt

### Phase 3: Claude Behavioral Rules
- Auto-install gh-cli
- Read before cloning
- Guide to installation-system
- Be proactive throughout

## Success Metrics

1. **User knows exact prompt**: Clear box on GitHub
2. **Prerequisites handled**: gh-cli auto-installed
3. **Correct sequence**: Read → Clone → Navigate → Guide
4. **Zero confusion**: Each step explained
5. **Seamless handoff**: From clone to installation-system

## Testing Scenarios

### Test 1: User without gh-cli
```
User: [pastes prompt]
Claude: "I'll need to install gh-cli first..."
[installs gh-cli]
Claude: "Now reading repository information..."
```

### Test 2: User with everything ready
```
User: [pastes prompt]
Claude: "Great! I'll read the repos and set everything up..."
[proceeds directly]
```

### Test 3: Partial installation exists
```
User: [pastes prompt]
Claude: "I see you have some components. Let me validate..."
[checks and completes]
```

## Key Insight

The installation starts on GitHub, not after cloning. We must guide from the very first touchpoint - the repository page itself.

## Benefits of Explicit gh-cli Installation in Prompt

1. **Transparency**: User knows exactly what will be installed
2. **Permission**: By using the prompt, user authorizes gh-cli installation
3. **Education**: User learns the tools needed for the framework
4. **Numbered Steps**: Clear sequence shows the complete plan
5. **No Surprises**: Everything is stated upfront in the prompt