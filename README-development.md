# Claude Projects Development

<div align="center">

⚠️ **PRIVATE REPOSITORY** ⚠️

This repository contains the development workspace for the Claude Projects Framework.
Access is restricted to framework maintainers and authorized contributors.

[![Build Status](https://img.shields.io/badge/build-passing-brightgreen.svg)](builder/)
[![Sprint](https://img.shields.io/badge/sprint-48-blue.svg)](projects/claude-projects-development/mvp/00-pm/05-sprints/)
[![Architecture](https://img.shields.io/badge/version-3.0-purple.svg)](docs/ARCHITECTURE.md)

[Architecture](#architecture-overview) • [Development](#development-setup) • [Sprints](#sprint-process) • [Testing](#testing) • [Contributing](#contributing)

</div>

---

## Purpose

This repository serves as the development and maintenance hub for the Claude Projects Framework. Here we:
- Build new output-styles and domain architectures
- Develop framework features and capabilities
- Manage development sprints and releases
- Test and validate framework components
- Maintain the builder tools and meta-architecture

## Architecture Overview

```mermaid
graph LR
    subgraph "Development Repo"
        Builder[Builder Tools]
        Sprints[Sprint Management]
        Testing[Test Suites]
    end
    
    subgraph "Production"
        Framework[Framework Repo]
        Template[Template Repo]
    end
    
    Builder -->|Creates| Framework
    Builder -->|Updates| Template
    Testing -->|Validates| Framework
    Sprints -->|Releases| Framework
```

### Key Components

- **Builder System** (`/builder/`) - Meta-architecture tools for creating output-styles
- **Sprint Management** (`/projects/claude-projects-development/mvp/00-pm/05-sprints/`) - Agile development process
- **Operations** (`/ops/`) - Quality assurance and deployment tools
- **Architecture Decisions** (`/projects/claude-projects-development/mvp/01-architecture/`) - Design documentation

## Development Setup

### Prerequisites

- Claude Code CLI (latest version)
- Git with SSH keys configured
- Access to private repository
- Understanding of 5-phase builder workflow

### Initial Setup

```bash
# Clone the development repository
git clone git@github.com:claude-projects/development.git claude-projects-development
cd claude-projects-development

# Verify builder tools
ls -la builder/

# Check current sprint
ls projects/claude-projects-development/mvp/00-pm/05-sprints/ | tail -1
```

### Development Workflow

1. **Create a new sprint** for your work:
   ```bash
   mkdir -p projects/claude-projects-development/mvp/00-pm/05-sprints/sprint-{N}
   ```

2. **Use the builder output-style**:
   ```
   /output-style claude-projects-builder
   ```

3. **Follow the 5-phase workflow**:
   - Phase 0: RESEARCH
   - Phase 1: THINK
   - Phase 2: DESIGN
   - Phase 3: PLAN
   - Phase 4: BUILD
   - Phase 5: VALIDATE

## Sprint Process

### Sprint Structure

```
sprint-{N}/
├── sprint-charter.md         # Sprint goals and objectives
├── 01-architecture/          # Design documents
│   ├── 01-output-style.md  # Output-style specifications
│   ├── 02-subagents.md     # Agent specifications
│   └── 03-hooks.md         # Hook designs
├── 02-implementation/        # Built components
└── 03-validation/           # Test results
```

### Sprint Lifecycle

1. **Planning** - Define objectives in sprint charter
2. **Design** - Create architecture documents
3. **Approval** - Get design approval before building
4. **Implementation** - Build using parallel QA chains
5. **Validation** - Test all components
6. **Release** - Deploy to framework repository

### Current Sprints

Recent development work:
- Sprint 47: Final architecture implementation
- Sprint 48: Repository documentation (current)
- Sprint 49: [Next planned work]

## Builder Workflow

### The 5-Phase Process

The builder follows a strict methodology for creating domain architectures:

```mermaid
graph TD
    Research[Phase 0: RESEARCH<br/>Domain analysis]
    Think[Phase 1: THINK<br/>Architecture planning]
    Design[Phase 2: DESIGN<br/>Specification docs]
    Approval{User Approval?}
    Plan[Phase 3: PLAN<br/>Task breakdown]
    Build[Phase 4: BUILD<br/>Parallel implementation]
    Validate[Phase 5: VALIDATE<br/>Quality assurance]
    
    Research --> Think
    Think --> Design
    Design --> Approval
    Approval -->|Yes| Plan
    Approval -->|No| Design
    Plan --> Build
    Build --> Validate
```

### Parallel QA Chains

Implementation uses 4 parallel chains for efficiency:

```
Chain 1: Output-Style → Validation → Testing
Chain 2: Subagents → Validation → Testing  
Chain 3: Hooks → Validation → Testing
Chain 4: Documentation → Validation → Testing
```

## Testing

### Test Categories

- **Unit Tests** (`/ops/test/unit/`) - Component-level testing
- **Integration Tests** (`/ops/test/integration/`) - Workflow testing
- **Regression Tests** (`/ops/test/regression/`) - Version compatibility
- **Performance Tests** (`/ops/test/performance/`) - Efficiency metrics

### Running Tests

```bash
# Run all tests
./ops/test/run-all-tests.sh

# Run specific test suite
./ops/test/unit/test-output-styles.sh

# Validate sprint deliverables
./ops/validation/validate-sprint.sh sprint-48
```

## Contributing

### For Maintainers

1. Always work within a sprint structure
2. Follow the 5-phase builder workflow
3. Document architecture decisions
4. Test thoroughly before release
5. Update both framework and template repos

### Code Standards

- Use consistent naming: `kebab-case` for files
- Follow layer separation (configuration, deliverables, operations)
- Document with clear markdown
- Include mermaid diagrams for complex flows
- Keep files under 500 lines

### Release Process

1. **Complete Sprint** - All objectives met
2. **Run Tests** - Full test suite passes
3. **Update Framework** - Push changes to framework repo
4. **Update Template** - Sync template structure
5. **Tag Release** - Version tagging
6. **Document Changes** - Update changelog

## Repository Structure

```
claude-projects-development/
├── builder/                          # Meta-architecture tools
│   ├── create-output-style.sh       # Output-style generator
│   ├── validate-architecture.sh     # Architecture validator
│   └── templates/                   # Component templates
├── projects/
│   └── claude-projects-development/
│       └── mvp/
│           ├── 00-pm/               # Project management
│           │   └── 05-sprints/      # Sprint directories
│           ├── 01-architecture/     # System design
│           └── 02-operations/       # Operational docs
├── ops/                             # Operations tools
│   ├── test/                       # Test suites
│   ├── validation/                 # Validation scripts
│   └── deploy/                     # Deployment tools
└── .claude/                         # Development configs
    ├── output-styles/              # Including builder style
    └── agents/                     # Development agents
```

## Important Notes

### Security

- Never commit credentials or keys
- Keep private repository access restricted
- Review all PRs carefully
- Follow security best practices

### Coordination

- Sync with framework repository regularly
- Coordinate releases with team
- Document breaking changes
- Maintain backwards compatibility when possible

## Related Resources

- [Framework Repository](https://github.com/claude-projects/framework) - Public distribution
- [Template Repository](https://github.com/claude-projects/template) - Project starter
- [Architecture Docs](docs/ARCHITECTURE.md) - System design
- [Sprint History](projects/claude-projects-development/mvp/00-pm/05-sprints/) - Development log

---

<div align="center">

**Building the future of AI-assisted development**

Framework v3.0 | Sprint 48 | Development Repository

</div>