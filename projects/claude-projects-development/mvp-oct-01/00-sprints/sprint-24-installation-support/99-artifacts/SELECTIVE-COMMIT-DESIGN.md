# Selective Commit to Remote Repos Design

## The Challenge

We have ONE local environment (`~/GitHub/claude-projects/`) but THREE GitHub repos:
- framework (public)
- builder (private)
- projects (private)

When you say "commit to remote repos", we need logic to:
1. Identify which files belong to which repo
2. Commit the right files to the right remotes

## Solution Options

### Option 1: Smart Hook
Create a hook that understands the mapping:

```bash
# .claude/hooks/post-commit-to-remotes.sh
#!/bin/bash

# File-to-repo mapping
commit_to_remotes() {
    # Framework files
    git add README.md CLAUDE.md .mcp.json
    git add .claude/hooks/universal-*.sh
    git add .claude/hooks/framework-*.sh
    git commit -m "$1"
    git push framework main

    # Builder files
    git add .claude/agents/claude-projects-*.md
    git add .claude/output-styles/claude-projects-builder.md
    git add .claude/hooks/claude-projects-development-*.sh
    git commit -m "$1"
    git push builder main

    # Projects files
    git add projects/deep-research/example-*
    git add projects/app-prototyping/example-*
    git commit -m "$1"
    git push projects main
}
```

### Option 2: Command Implementation
Create `.claude/commands/push-to-remotes.md`:

```yaml
---
name: push-to-remotes
description: Selectively push changes to appropriate remote repositories
---

# Push to Remote Repositories

When you use `/push-to-remotes`, I will:

1. Analyze changed files
2. Group them by target repository
3. Create appropriate commits
4. Push to the correct remotes

## File Mappings

### Framework Repository
- README.md (root)
- CLAUDE.md
- .mcp.json
- .claude/hooks/universal-*.sh
- .claude/hooks/framework-*.sh
- .claude/output-styles/framework.md

### Builder Repository
- .claude/agents/*-specialist.md
- .claude/agents/claude-projects-*.md
- .claude/output-styles/claude-projects-builder.md
- .claude/hooks/claude-projects-development-*.sh
- docs/BUILDER.md

### Projects Repository
- projects/*/example-*
- docs/PROJECTS.md
```

### Option 3: Distribution Script (RECOMMENDED)
Create `.claude/scripts/commit-to-remotes.sh`:

```bash
#!/bin/bash
# Intelligent commit distribution to remote repositories

# Detect what has changed
CHANGED_FILES=$(git status --porcelain)

# Framework changes
FRAMEWORK_CHANGES=$(echo "$CHANGED_FILES" | grep -E "(README.md|CLAUDE.md|\.mcp\.json|universal-|framework-)")
if [ -n "$FRAMEWORK_CHANGES" ]; then
    echo "Framework changes detected, pushing to framework remote..."
    # Selective add and push
fi

# Builder changes
BUILDER_CHANGES=$(echo "$CHANGED_FILES" | grep -E "(claude-projects-|specialist|builder)")
if [ -n "$BUILDER_CHANGES" ]; then
    echo "Builder changes detected, pushing to builder remote..."
    # Selective add and push
fi

# Project changes
PROJECT_CHANGES=$(echo "$CHANGED_FILES" | grep -E "projects/.*example")
if [ -n "$PROJECT_CHANGES" ]; then
    echo "Project changes detected, pushing to projects remote..."
    # Selective add and push
fi
```

## The Smart Approach: Manifest-Based

Use MANIFEST files to declare ownership:

```yaml
# .claude/DISTRIBUTION-MANIFEST.yaml
framework:
  files:
    - README.md
    - CLAUDE.md
    - .mcp.json
  patterns:
    - .claude/hooks/universal-*.sh
    - .claude/hooks/framework-*.sh

builder:
  files:
    - docs/BUILDER.md
  patterns:
    - .claude/agents/*-specialist.md
    - .claude/output-styles/claude-projects-builder.md

projects:
  files:
    - docs/PROJECTS.md
  patterns:
    - projects/*/example-*
```

Then the script reads this manifest to know what goes where.

## Implementation for "commit to remote repos"

When you type "commit to remote repos", Claude would:

1. **Check for a distribution script**:
   ```bash
   if [ -f .claude/scripts/commit-to-remotes.sh ]; then
       ./.claude/scripts/commit-to-remotes.sh "$commit_message"
   fi
   ```

2. **Or use the manifest**:
   ```bash
   # Read manifest
   # Group files by repo
   # Create commits
   # Push to appropriate remotes
   ```

3. **Or create the logic on-the-fly**:
   Claude could generate the distribution logic based on file patterns

## Where This Logic Should Live

The best place would be:
- **Primary**: `.claude/scripts/commit-to-remotes.sh`
- **Manifest**: `.claude/DISTRIBUTION-MANIFEST.yaml`
- **Command**: `.claude/commands/push-to-remotes.md`
- **Hook**: Could trigger on certain commit messages

## Next Steps

1. Create the distribution manifest
2. Write the commit-to-remotes script
3. Test with actual changes
4. Document the workflow

This would enable the workflow:
```
You: "Commit these changes to remote repos"
Claude: *reads manifest, distributes commits appropriately*
"✅ Pushed to framework: README.md, universal-*.sh
 ✅ Pushed to builder: specialist agents
 ✅ Pushed to projects: examples"
```