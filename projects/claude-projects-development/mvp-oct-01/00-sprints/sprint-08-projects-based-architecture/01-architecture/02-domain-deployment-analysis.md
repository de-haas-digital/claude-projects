# Domain Deployment Architecture Analysis

## Current State Assessment

### Directory Structure
```
claude-projects/
├── .claude/                          # Centralized configuration
│   ├── agents/                       # Domain-prefixed agents
│   │   ├── deep-research-*.md       # Research domain specialists
│   │   ├── app-prototyping-*.md     # Prototyping specialists
│   │   └── claude-projects-*.md     # Framework specialists
│   ├── output-styles/                # Domain workflows
│   │   ├── deep-research.md
│   │   ├── app-prototyping-rapid.md
│   │   └── claude-projects-builder.md
│   ├── hooks/                        # Event-driven enforcement
│   │   ├── pre-framework-*.sh       # Universal hooks
│   │   └── post-domain-*.sh         # Domain-specific hooks
│   └── commands/                     # User automation
│       └── {domain}/                 # Domain-specific commands
└── projects/                         # Domain workspaces
    ├── deep-research/                # Research projects
    ├── app-prototyping/              # Prototype projects
    └── claude-projects-development/  # Framework development
```

## Domain Component Mapping

### Deep Research Domain
```yaml
Output-Style: deep-research.md
Agents:
  - deep-research-sprint-planner
  - deep-research-question-refiner
  - deep-research-planner
  - deep-research-executor
  - deep-research-parallel-validator
  - deep-research-fact-checker
  - deep-research-knowledge-builder
  - deep-research-synthesizer
  - deep-research-citation-manager
Hooks:
  - pre-framework-enforce-sprint-structure.sh
  - post-research-knowledge-graph.sh
Commands:
  - /research-sprint
  - /validate-claims
```

### App Prototyping Domain
```yaml
Output-Style: app-prototyping-rapid.md
Agents:
  - app-prototyping-analyzer
  - app-prototyping-builder
  - app-prototyping-validator
Hooks:
  - pre-framework-enforce-initialization.sh
  - post-prototype-deploy-check.sh
Commands:
  - /prototype
  - /validate-ui
```

### Claude Projects Development Domain
```yaml
Output-Style: claude-projects-builder.md
Agents:
  - claude-projects-subagent-builder
  - claude-projects-validation-specialist
  - claude-projects-documentation-generator
  - claude-projects-hook-manager
  - claude-projects-test-runner
Hooks:
  - pre-framework-enforce-sprint-structure.sh
  - post-framework-design-approval-gate.sh
  - post-framework-sprint-closedown.sh
Commands:
  - /build-agent
  - /validate-architecture
```

## Architecture Principles

### 1. Domain Isolation
- Each domain operates independently
- No cross-domain dependencies
- Clear namespace separation via prefixes

### 2. Component Discovery
- Dynamic detection based on naming conventions
- Domain prefix determines ownership
- Fallback to framework defaults

### 3. Configuration Cascade
```
1. Check domain-specific output-style
2. Load domain-prefixed agents
3. Apply domain hooks
4. Enable domain commands
5. Fall back to framework universals
```

### 4. Workspace Context
- Working directory determines active domain
- Projects directory structure enforces boundaries
- Output-style auto-selection based on path

## Implementation Requirements

### Terminal Launcher
- Must detect available domains dynamically
- Should validate domain configurations
- Needs to set proper working directory
- Must pass correct output-style to Claude Code

### Domain Registration
- No hard-coded domain lists
- Discovery via filesystem scanning
- Validation of required components
- Graceful degradation for incomplete domains

### Component Loading
- Lazy loading of domain components
- Efficient caching of configurations
- Clear error messages for missing pieces
- Fallback strategies for partial domains

## Migration Path

### Phase 1: Terminal Launcher
- Create launcher script
- Test domain detection
- Implement selection menu
- Validate context switching

### Phase 2: Domain Validation
- Check component completeness
- Verify namespace compliance
- Test isolation boundaries
- Document requirements

### Phase 3: User Experience
- Optimize launch time
- Add quick-select options
- Implement history/favorites
- Create help documentation

## Benefits

### For Users
- Clear context selection
- Automatic configuration
- Reduced cognitive load
- Faster workflow initiation

### For Development
- Better organization
- Clear boundaries
- Easier testing
- Simplified maintenance

### For Collaboration
- Domain expertise isolation
- Parallel development
- Clear ownership
- Reduced conflicts

## Risks & Mitigations

### Risk: Incomplete Domains
**Mitigation**: Graceful fallback to framework defaults

### Risk: Performance Impact
**Mitigation**: Lazy loading and caching strategies

### Risk: User Confusion
**Mitigation**: Clear UI and comprehensive help

### Risk: Breaking Changes
**Mitigation**: Versioning and compatibility checks