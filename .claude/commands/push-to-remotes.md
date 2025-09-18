---
name: push-to-remotes
description: Selectively push changes to appropriate remote repositories
---

# Push to Remote Repositories

When you use `/push-to-remotes`, I will intelligently distribute commits to the appropriate GitHub repositories based on MANIFEST rules.

## How It Works

1. **Analyze Changes**: I examine all modified files
2. **Classify Files**: Each file is classified to determine its target repository
3. **Group by Repository**: Files are grouped by their destination
4. **Create Commits**: Separate commits for each repository
5. **Push to Remotes**: Push changes to the correct GitHub remotes

## File Classification Rules

### Framework Repository (public)
- Root documentation: README.md, CLAUDE.md, .mcp.json
- Universal hooks: `.claude/hooks/universal-*.sh`
- Framework hooks: `.claude/hooks/*-framework-*.sh`
- Framework agents: `.claude/agents/framework-*.md`
- Basic commands: help.md, status.md

### Builder Repository (private)
- Builder documentation: docs/BUILDER.md
- Specialist agents: `.claude/agents/*-specialist.md`
- Builder agents: `.claude/agents/claude-projects-*.md`
- Builder output style: `claude-projects-builder.md`
- Development hooks: `*-claude-projects-development-*.sh`
- Builder commands: `builder-*.md`

### Projects Repository (private)
- Projects documentation: docs/PROJECTS.md
- Example projects: `projects/*/example-*`
- Domain agents: `deep-research-*.md`, etc.
- Domain output styles: `deep-research.md`, etc.
- Domain hooks: `*-research-*.sh`, `*-canvas-*.sh`

## Usage Examples

### Basic Usage
```
/push-to-remotes
```
I'll analyze changes and create a default commit message.

### With Custom Message
```
/push-to-remotes "feat: Add new validation hooks"
```
I'll use your specified commit message for all repositories.

### Dry Run
```
/push-to-remotes --dry-run
```
I'll show you what would be committed without making any changes.

## Prerequisites

Ensure git remotes are configured:
```bash
git remote add framework https://github.com/claude-projects/framework
git remote add builder https://github.com/claude-projects/builder
git remote add projects https://github.com/claude-projects/projects
```

## Implementation

When this command is invoked, I will:

1. Use the Task tool to launch the `claude-projects-deployment-coordinator` agent
2. Pass any provided commit message or options to the agent
3. The agent will handle the entire deployment process

The agent provides:
- Intelligent analysis of changes and dependencies
- Sophisticated conflict resolution
- Repository-specific commit message generation
- Detailed deployment reports with rollback capability
- Graceful error recovery

For simple cases, the agent may delegate to `.claude/scripts/commit-to-remotes.sh` for efficiency.

## Notes

- Each repository gets its own commit
- Files are never duplicated across repositories
- Classification follows MANIFEST.md rules
- Commits include Claude Code attribution