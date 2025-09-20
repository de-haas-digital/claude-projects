# Sprint 08: Projects-Based Architecture

## Sprint Goals

1. **Terminal Launcher**: Create an intelligent claude-terminal launcher that:
   - Scans available domains in `projects/`
   - Presents domains as interactive options to users
   - Changes directory into selected domain
   - Starts Claude Code with the domain's appropriate output-style

2. **Architecture Analysis**: Analyze and document the new deployment model:
   - Domain-specific subagents in `.claude/agents/`
   - Domain output-styles in `.claude/output-styles/`
   - Domain hooks in `.claude/hooks/`
   - Domain commands in `.claude/commands/`
   - Configuration patterns for domain isolation

## Key Deliverables

- [ ] Claude Terminal launcher script with domain auto-detection
- [ ] Architecture documentation for domain-based deployment
- [ ] Implementation plan for projects-based workflow
- [ ] Validation of all components

## Success Criteria

- Users can launch Claude Code with proper context from Obsidian terminal
- Each domain operates with its own specialized toolset
- Clear separation of concerns between domains
- Seamless user experience when switching contexts

## Timeline

- Start: Sprint 08
- Status: In Progress
- Complexity: High (architectural change)