# Claude Projects Framework Architecture

## Overview

The Claude Projects Framework is a domain-driven architecture system for Claude Code that provides structured workflows, intelligent automation, and team collaboration capabilities. It transforms how developers work with AI by providing consistent patterns, reusable components, and domain-specific methodologies.

## Core Philosophy

### Configuration Through Prompts
- Domain logic lives in configuration files (output-styles), not in code
- Clear separation between platform (Claude Code) and domain (configurations)
- File-based collaboration enables team synchronization
- All workflow logic is declarative and version-controlled

### Domain-Driven Design
- Each domain has its own workflow, phases, and conventions
- Projects are organized by domain to ensure proper context
- Output-styles enforce domain boundaries automatically
- Specialized agents handle domain-specific tasks

## Architecture Layers

The framework operates through four distinct layers:

### 1. Configuration Layer (`.claude/`)
The brain of the framework - contains all workflow logic and automation:

```
.claude/
├── output-styles/      # Domain-specific workflows and methodologies
├── agents/            # Specialized task performers (subagents)
├── hooks/             # Event-driven automation scripts
├── commands/          # User automation shortcuts
├── scripts/           # Utility scripts
└── settings.json      # Framework configuration
```

### 2. Deliverables Layer (`projects/`)
Where actual work gets done - organized by domain:

```
projects/
├── {DOMAIN}/          # Domain grouping (e.g., app-prototyping)
│   └── {PROJECT}/     # Individual project
│       ├── 00-pm/     # Project management (required)
│       ├── 01-{phase}/ # First methodology phase
│       ├── 02-{phase}/ # Second methodology phase
│       └── 99-research/ # Continuous research (required)
```

### 3. Operations Layer (`ops/`)
Quality assurance and deployment:

```
ops/
├── validation/        # Quality reports and test results
├── deploy/           # Deployment configurations
└── test/             # Test suites and fixtures
```

### 4. Presentation Layer (`.obsidian/`)
User interface configuration (Obsidian-specific):

```
.obsidian/
├── plugins/          # Required plugins
│   ├── terminal/    # Claude Code integration
│   └── show-hidden-files/ # Builder visibility
└── *.json           # UI configuration files
```

## Five Architectural Control Points

### 1. Output Styles
**Location**: `.claude/output-styles/[style].md`

Output styles are the primary way to define domain-specific workflows. They:
- Define how Claude responds to user requests
- Enforce domain methodologies and best practices
- Provide context-aware guidance
- Maintain workflow consistency

**Structure**:
```yaml
---
name: domain-methodology
version: 1.0.0
type: output-style
---

# Custom Style Instructions
[Domain-specific workflow logic]
```

### 2. Subagents
**Location**: `.claude/agents/[agent].md`

Specialized AI agents that handle focused tasks:
- Operate in isolated contexts
- Cannot coordinate with other agents
- Return results to the main context
- Provide domain expertise

**Key Agents**:
- `validation-specialist` - Validates architectures and components
- `subagent-builder` - Creates new specialized agents
- `documentation-generator` - Generates comprehensive documentation
- `test-runner` - Executes comprehensive testing
- Domain-specific agents for specialized tasks

### 3. CLAUDE.md
**Location**: Project root

System-wide configuration that:
- Defines universal behavioral rules
- Sent with every Claude interaction
- Establishes framework boundaries
- Documents core principles

### 4. Hooks
**Location**: `.claude/hooks/[event]-[domain]-[function].sh`

Event-driven automation scripts that:
- Enforce methodology and quality standards
- Execute in under 60 seconds
- Use exit codes: 0=success, 2=block
- Run automatically on tool events

**Hook Events**:
- `pre-` - Before tool execution
- `post-` - After tool execution
- `prompt-` - On user prompts
- `stop-` - On conversation end

**Naming Convention** (Sprint 57):
```
{event}-{domain}-{function}.sh
```

### 5. Commands
**Location**: `.claude/commands/[command].md`

User automation shortcuts that:
- Simplify complex operations
- Provide domain-specific functionality
- Support parameters and options
- Execute through `/command` syntax

## Context Detection and Adaptation

The framework automatically detects its operating context:

### Framework Context (Public Repository)
- User workspace for building projects
- Can use existing configurations
- Cannot modify framework core
- Limited to user-facing tools

### Development Context (Private Repository)
- Framework development environment
- Full modification capabilities
- Access to builder tools
- Sprint management enabled

### Single-Project Context (Collaborative)
- Standalone project repository
- Project at root level
- Team collaboration focused
- Simplified structure

## Repository Model

### Development vs Distribution

**Development** (Local):
```
$HOME/GitHub/claude-projects/    # All components, all domains
```

**Distribution** (Remote):
```
claude-projects/framework        # Public: framework & research domains
claude-projects/development     # Private: builder domain
claude-projects/template        # Template for new projects
```

### Domain Distribution Rules

Components are distributed based on their domain:

**Public Domains** (for framework users):
- `framework` - Universal framework operations
- `research` - Deep-research workflows

**Private Domains** (for framework developers):
- `builder` - Framework development tools
- `prototype` - Internal experimentation

## Project Structure Standards

### Universal Project Pattern

Every project follows this structure:

```
projects/{DOMAIN}/{PROJECT}/
├── 00-pm/                    # Project Management (REQUIRED)
│   ├── 01-status.md         # Current project status
│   ├── 02-charter.md        # Project charter and goals
│   ├── 03-stakeholders.md   # Stakeholder mapping
│   ├── 04-requirements.md   # Requirements documentation
│   └── 05-sprints/          # Sprint management
│       └── sprint-{N}/      # Individual sprints
├── 01-{PHASE}/              # First methodology phase
├── 02-{PHASE}/              # Second methodology phase
├── 03-{PHASE}/              # Third methodology phase (if needed)
└── 99-research/             # Continuous Research (REQUIRED)
```

### Phase Organization

Phases are domain-specific:

**App Prototyping Domain**:
- `01-analyze` - Requirements and design
- `02-build` - Implementation
- `03-validate` - Testing and validation

**Deep Research Domain**:
- `01-plan` - Research planning
- `02-search` - Information gathering
- `03-validate` - Fact checking
- `04-iterate` - Refinement cycles

**Framework Development Domain**:
- `01-architecture` - Design documents
- `02-operations` - Implementation
- `03-validation` - Quality assurance

## Event Flow and Automation

### Tool Event Cascade

```
User Request
    ↓
Output Style (context)
    ↓
Tool Invocation
    ↓
Pre-Hook (validation)
    ↓
Tool Execution
    ↓
Post-Hook (enforcement)
    ↓
Response to User
```

### Hook Execution Rules

1. Hooks execute in alphabetical order
2. Maximum 60-second timeout
3. Exit code 2 blocks operation
4. Hooks cannot invoke agents directly
5. Parallel execution when possible

### Command Bridge Pattern

For hooks to trigger agents:

```
Hook → Signal File → Command Bridge → Agent
```

## Quality Standards

### File Organization
- Maximum 500 lines per file
- Clear kebab-case naming
- Maximum 3 directory levels
- Markdown for documentation
- Phase-based organization

### Code Conventions
- Follow existing patterns
- Use established libraries
- Maintain consistency
- Security best practices

### Documentation Requirements
- Clear purpose statements
- Usage examples
- Parameter descriptions
- Error handling notes

## Framework Versioning

### Version Compatibility

| Framework | Claude Code | Status |
|-----------|------------|--------|
| 3.0.x | Latest | Current |
| 2.x.x | Legacy | Limited |
| 1.x.x | Legacy | Deprecated |

### Sprint Management

Framework development uses sprints:
- Located in `projects/claude-projects-development/mvp/00-pm/05-sprints/`
- Follow naming: `sprint-{N}-{description}/`
- Include ceremony states
- Document all changes

## Security Considerations

### Boundary Enforcement
- Hooks validate domain boundaries
- Output styles enforce context
- Agents operate in isolation
- Commands require validation

### Sensitive Data
- Never commit secrets
- Use `.gitignore` properly
- Validate file paths
- Sanitize user input

## Performance Optimization

### Batching Operations
- Process multiple items: (total + 4) / 5
- Parallel hook execution
- Cached validation results
- Efficient file operations

### Resource Management
- 60-second hook timeout
- File size limits (500 lines)
- Memory-conscious agents
- Streamlined workflows

## Extension Points

### Creating Custom Domains

1. Design output-style with methodology
2. Create domain-specific agents
3. Implement validation hooks
4. Define project structure
5. Document workflows

### Adding New Components

Follow the builder workflow:
1. Research domain requirements
2. Design component architecture
3. Implement with validation
4. Test comprehensively
5. Document thoroughly

## Best Practices

### DO:
- ✅ Use existing patterns
- ✅ Maintain layer separation
- ✅ Follow naming conventions
- ✅ Document changes
- ✅ Validate modifications

### DON'T:
- ❌ Mix layers
- ❌ Skip validation
- ❌ Hard-code paths
- ❌ Create redundant files
- ❌ Ignore conventions

## Troubleshooting

### Common Issues

**Domain Mismatch**:
- Check current output-style
- Verify project location
- Switch to correct style

**Hook Failures**:
- Check exit codes
- Review timeout limits
- Validate permissions

**Agent Errors**:
- Verify agent exists
- Check parameter format
- Review isolation rules

## Future Roadmap

### Planned Enhancements
- Additional domain templates
- Enhanced collaboration tools
- Performance improvements
- Extended automation capabilities
- Cloud synchronization options

### Community Contributions
- Submit via pull requests
- Follow contribution guidelines
- Include comprehensive tests
- Document all changes
- Maintain compatibility

---

*Claude Projects Framework Architecture v3.0*
*Last Updated: Sprint 57*