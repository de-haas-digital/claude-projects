# Claude Projects Development

The development and maintenance repository for the Claude Projects Framework.

## Overview

This is the **builder domain** - where the Claude Projects framework itself is developed, tested, and maintained. This repository contains the meta-architecture tools, builder methodologies, and development workflows that create and evolve the framework.

## Purpose

While the main Claude Projects framework helps users build domain-specific workflows, this development repository is focused on:

- **Framework Architecture**: Designing and implementing core framework capabilities
- **Builder Tools**: Meta-agents that create other agents, output-styles, and hooks
- **Quality Assurance**: Validation, testing, and quality gate systems
- **Sprint Management**: Organized development through numbered sprints
- **Methodology Protection**: The 5-phase builder workflow and guardian cascade patterns

## Key Components

### The Builder Output-Style

Located at `.claude/output-styles/claude-projects-builder.md`, this is the core methodology for framework development:

1. **RESEARCH** - Understand requirements and existing patterns
2. **THINK** - Design architecture and approach
3. **DESIGN** - Create detailed specifications
4. **PLAN** - Implementation strategy
5. **BUILD** - Execute and validate

### Builder Subagents

Specialized meta-architecture agents:

- **subagent-builder**: Creates new subagents following framework patterns
- **hook-manager**: Manages hook lifecycle and classification
- **documentation-generator**: Generates architecture documentation
- **validation-specialist**: Validates framework components
- **test-runner**: Executes framework test suites

### Builder Hooks

The guardian cascade and lifecycle hooks that protect framework integrity:

- **Pre-builder hooks**: Enforce the 5-phase workflow
- **Guardian cascade**: Three-layer validation system
- **Parallel chains**: Four concurrent validation paths
- **Quality gates**: Session and sprint-level quality enforcement

## Project Structure

```
projects/claude-projects-development/mvp/
├── 00-pm/                          # Project management
│   ├── 01-status.md               # Current development status
│   ├── 02-charter.md              # Framework charter
│   ├── 03-stakeholders.md         # Contributors and users
│   ├── 04-requirements.md         # Framework requirements
│   └── 05-sprints/                # Sprint management
│       ├── sprint-{N}/            # Individual sprints
│       └── sprint-backlog.md      # Future work
├── 01-architecture/                # Architecture decisions
│   ├── framework-architecture.md  # Core architecture
│   ├── repository-separation.md   # Multi-repo design
│   ├── adr-*.md                  # Architecture Decision Records
│   └── patterns/                  # Design patterns
├── 02-operations/                  # Framework operations
│   ├── validation/                # Validation reports
│   ├── testing/                   # Test suites
│   └── deployment/                # Distribution scripts
└── 99-research/                    # Continuous research
    ├── patterns/                   # Discovered patterns
    ├── technologies/               # Tool evaluations
    └── methodologies/              # Workflow research
```

## Sprint Management

Development follows a sprint-based approach:

### Current Sprint Structure
```
05-sprints/sprint-{N}/
├── planning.md          # Sprint goals and scope
├── implementation.md    # Technical details
├── validation.md        # Testing results
├── retrospective.md     # Lessons learned
└── deliverables/        # Sprint outputs
```

### Sprint Naming Convention
- Format: `sprint-{N}-{optional-feature-name}`
- Examples: `sprint-47`, `sprint-48-repository-separation`
- Sequential numbering maintained

## Development Workflow

### 1. Starting New Development

```bash
# Switch to builder output-style
/output-style claude-projects-builder

# Create new sprint
Create sprint-{N} for {feature-description}
```

### 2. The 5-Phase Process

The builder enforces a strict 5-phase workflow:

1. **RESEARCH Phase**
   - Analyze existing patterns
   - Review similar implementations
   - Document findings in `99-research/`

2. **THINK Phase**
   - Design architecture
   - Consider edge cases
   - Create mental models

3. **DESIGN Phase**
   - Write specifications
   - Create diagrams
   - Document in `01-architecture/`

4. **PLAN Phase**
   - Implementation steps
   - Testing strategy
   - Rollback procedures

5. **BUILD Phase**
   - Execute implementation
   - Run validations
   - Document results

### 3. Quality Gates

Every change passes through multiple quality gates:

- **Pre-write validation**: Structure and naming compliance
- **Guardian cascade**: Three-layer validation system
- **Parallel chains**: Four concurrent quality checks
- **Post-sprint validation**: Complete deliverable verification

## Key Architectural Patterns

### Repository Separation

The framework uses a three-repository model:

1. **claude-projects** (Public): Framework distribution
2. **claude-projects-development** (Private): This repository
3. **user workspaces** (Private): Individual user projects

### Component Classification

Components are classified by purpose:

- **Framework (Public)**: Required for framework operation
- **Builder (Private)**: Required for framework development
- **User (Private)**: User customizations

### Hook Classification System

Hooks follow domain-based naming:
```
{event}-{domain}-{action}.sh
```

Domains:
- `framework-*`: Core framework operations
- `builder-*`: Development operations
- `research-*`: Research workflows
- `prototype-*`: Prototyping tools

## Configuration

### Builder Settings

The builder configuration in `.claude/settings.json`:

```json
{
  "output_styles": {
    "default": "claude-projects-builder"
  },
  "hooks": {
    "pre-write": "./hooks/pre-builder-*.sh",
    "post-write": "./hooks/post-builder-*.sh"
  },
  "validation": {
    "enforce_5_phase": true,
    "guardian_cascade": true,
    "parallel_chains": 4
  }
}
```

### Development Environment

Required tools:
- Claude Code CLI (latest)
- Git for version control
- Bash for hook execution
- Node.js for tooling (optional)

## Testing

### Component Testing

Each component has associated tests:
- Output-styles: `.test.md` files
- Subagents: `.test.md` scenarios
- Hooks: `.test.sh` scripts

### Framework Testing

```bash
# Run framework test suite
/command run-framework-tests

# Validate specific component
/task validation-specialist "Validate {component}"
```

## Contributing to Framework Development

### Development Process

1. **Propose Enhancement**
   - Create issue in framework repository
   - Discuss in development channels
   - Get approval for implementation

2. **Implementation**
   - Create development sprint
   - Follow 5-phase workflow
   - Pass all quality gates

3. **Distribution**
   - Update MANIFEST.md files
   - Classify components correctly
   - Prepare for repository sync

### Code Standards

- **Naming**: Consistent kebab-case
- **Documentation**: Every component documented
- **Testing**: Test coverage required
- **Performance**: <60 second hook execution
- **Structure**: Follow established patterns

## Deployment

### Component Distribution

Components are distributed based on classification:

```bash
# Framework components → public repository
.claude/hooks/pre-framework-*.sh → claude-projects/.claude/hooks/

# Builder components → stay private
.claude/hooks/pre-builder-*.sh → claude-projects-development only
```

### Release Process

1. Complete sprint deliverables
2. Run validation suite
3. Update MANIFEST files
4. Sync to appropriate repositories
5. Tag release version

## Architecture Decisions

Key ADRs (Architecture Decision Records):

- **ADR-001**: Four-layer architecture model
- **ADR-002**: File-based collaboration
- **ADR-003**: Validation in ops/ layer
- **ADR-004**: Three-repository separation
- **ADR-005**: Hook classification system

See `01-architecture/adr-*.md` for details.

## Troubleshooting

### Common Issues

**5-phase workflow not triggering**
- Check builder output-style is active
- Verify hooks are enabled in settings.json
- Review hook execution logs

**Component classification confusion**
- Ask: "Can users use framework without this?"
- YES → Builder (private)
- NO → Framework (public)

**Sprint validation failures**
- Ensure all phases completed
- Check deliverables in place
- Run manual validation

## Support

### For Framework Developers

- Sprint planning meetings
- Architecture review sessions
- Development chat channels
- Internal documentation wiki

### Resources

- [Framework Architecture](projects/claude-projects-development/mvp%20(depricated)/01-architecture/framework-architecture.md)
- [Repository Separation](projects/claude-projects-development/mvp%20(depricated)/01-architecture/repository-separation-architecture.md)
- [Builder Patterns](99-research/patterns/)
- [Sprint History](00-pm/05-sprints/)

## Version History

### Major Milestones

- **Sprint 1-10**: Initial framework design
- **Sprint 11-20**: Core component development
- **Sprint 21-30**: Hook system implementation
- **Sprint 31-40**: Repository separation
- **Sprint 41-50**: Builder methodology refinement
- **Sprint 51-60**: Hook optimization and naming
- **Current**: Ongoing enhancement and maintenance

## License

This development repository and its methodologies are proprietary. The framework itself is distributed under MIT license.

---

**Note**: This is the development repository for the Claude Projects framework. For using the framework in your projects, see the main [Claude Projects repository](https://github.com/claude-projects/framework).