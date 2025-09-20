# Revised CLAUDE.md Architecture Design

## Core Principle
**CLAUDE.md is a configuration file, not a behavior definition file**

## The Problem with Previous Design
- Previous design put all behavioral instructions in CLAUDE.md
- This duplicated the role of the output-style
- Made CLAUDE.md verbose (180+ lines)
- Created maintenance burden with instructions in two places

## The Correct Architecture

### CLAUDE.md Purpose
- **Configuration only** - Declare domain and style
- **Minimal content** - 10-15 lines maximum
- **Reference pointer** - Points to output-style for behaviors

### Output-Style Purpose
- **All behaviors** - Contains all instructions for Claude
- **Reusable component** - Can be used by multiple domains
- **Single source of truth** - One place to update behaviors

## CLAUDE.md Structure (Complete File)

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

**That's it! The entire CLAUDE.md file.**

## What Happens When This Loads

1. **Claude reads CLAUDE.md** → Sees `Style: installation-system`
2. **Claude loads output-style** → `installation-system.md`
3. **Output-style activates** → Proactive behaviors trigger
4. **Immediate greeting** → From output-style instructions
5. **Installation begins** → Following output-style workflows

## Benefits of This Design

### 1. Clean Separation
- CLAUDE.md = "What domain is this?"
- Output-style = "How should I behave?"

### 2. No Duplication
- Instructions exist in exactly one place
- No sync issues between files

### 3. Maintainability
- Update behaviors → Edit output-style only
- Add new domain → Create minimal CLAUDE.md

### 4. Reusability
- Output-style can be referenced by multiple domains
- Share behaviors across projects

### 5. Clarity
- CLAUDE.md is readable at a glance
- Purpose is immediately obvious

## Comparison

### ❌ Wrong Approach (Previous Design)
```
CLAUDE.md: 180+ lines of behavioral instructions
Output-style: Also has behavioral instructions
Result: Duplication, confusion, maintenance burden
```

### ✅ Correct Approach (This Design)
```
CLAUDE.md: 15 lines of configuration
Output-style: All behavioral instructions
Result: Clean, maintainable, single source of truth
```

## Implementation Checklist

- [ ] CLAUDE.md reduced to minimal configuration
- [ ] Output-style contains all behaviors
- [ ] No behavioral instructions in CLAUDE.md
- [ ] Output-style has proactive greeting
- [ ] Natural language patterns in output-style
- [ ] Validation workflows in output-style

## Key Insight

CLAUDE.md should answer: "What is this?"
Output-style should answer: "How do I behave?"

Never mix these concerns.