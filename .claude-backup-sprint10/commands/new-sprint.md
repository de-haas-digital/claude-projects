---
name: new-sprint
description: Create a new sprint with proper sequential numbering
usage: /new-sprint [context-description]
---

# New Sprint Command

Creates a new sprint directory with the next sequential number and optional context.

## Usage
```
/new-sprint [context-description]
```

## Examples
```
/new-sprint "hooks-optimization"
/new-sprint "deep-research-fix"
/new-sprint  # Creates sprint without context
```

## Implementation

1. Read SPRINTS.md to find the next available sprint number
2. Create sprint directory with proper naming convention
3. Update SPRINTS.md registry
4. Create README.md template
5. Display confirmation with sprint path

## Sprint Naming Rules
- Format: `sprint-{N}-{kebab-case-context}`
- Sequential numbering (no duplicates)
- Context is optional but recommended
- Maximum 4 words for context
- Use kebab-case (lowercase with hyphens)