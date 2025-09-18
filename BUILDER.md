# Claude Projects Builder Tools

**Repository**: [claude-projects/builder](https://github.com/claude-projects/builder) (Private)

## Overview

This documentation covers the advanced builder tools for developing and maintaining the Claude Projects framework. These tools are intended for framework developers and maintainers.

## What's Included

### Specialized Agents
- **claude-projects-validation-specialist**: Validates components and architectures
- **claude-projects-documentation-generator**: Generates comprehensive documentation
- **claude-projects-test-runner**: Executes and validates test suites
- **claude-projects-subagent-builder**: Creates and optimizes domain-specific subagents
- **claude-projects-deployment-coordinator**: Manages multi-repo deployments
- **claude-projects-hook-manager**: Creates and manages framework hooks

### Builder Output Style
- **claude-projects-builder**: Meta-architecture builder for creating domain frameworks

### Development Hooks
- Sprint ceremony enforcement
- Component distribution automation
- Architecture validation gates
- Performance monitoring

## Installation

**Prerequisites**: You must have the base framework installed first.

### From Builder Repository

```bash
# Clone the builder repository
git clone https://github.com/claude-projects/builder
cd builder

# Ask Claude to install builder tools
claude
> "Install the builder tools from this repository"
```

### What Happens

Claude will:
1. Read the builder-specific instructions
2. Copy builder components to your `.claude/` directory
3. Merge with existing framework installation
4. Configure builder-specific settings
5. Set up the builder git remote

## After Installation

Your unified environment now includes:
```
~/GitHub/claude-projects/
├── .claude/
│   ├── agents/          # Framework + Builder agents
│   ├── output-styles/   # Framework + Builder styles
│   └── hooks/           # Framework + Builder hooks
├── BUILDER.md           # This file
└── README.md            # Main framework documentation
```

## Using Builder Tools

### 1. Activate Builder Mode
Navigate to a development project:
```bash
cd ~/GitHub/claude-projects/projects/claude-projects-development
```

### 2. Use Builder Commands
- `/validate` - Run component validation
- `/test` - Execute test suites
- `/deploy` - Coordinate multi-repo deployment
- `/build-agent` - Create new subagent

### 3. Builder Workflow

The builder tools follow a structured 5-phase workflow:
1. **Research**: Analyze domain requirements
2. **Design**: Create component specifications
3. **Plan**: Break down implementation tasks
4. **Build**: Execute with validation gates
5. **Validate**: Comprehensive quality assurance

## Development Guidelines

### Component Creation
When creating new framework components:
1. Use the appropriate builder agent
2. Follow the framework's structural patterns
3. Include comprehensive documentation
4. Add validation tests
5. Update distribution manifests

### Testing
All components must pass:
- Structural validation
- Functional tests
- Integration tests
- Performance benchmarks

### Distribution
Builder tools help manage component distribution:
- Framework components → Public repository
- Builder tools → Private repository
- Domain examples → Projects repository

## Advanced Features

### Multi-Repository Management
```bash
# List all configured remotes
git remote -v

# Pull updates from builder remote
git pull builder main

# Push to specific remote
git push builder feature-branch
```

### Component Validation
```bash
# Validate a specific component
claude
> "Validate the deep-research output-style"

# Run full framework validation
> "Run complete framework validation"
```

### Sprint Management
Builder tools include sprint ceremony hooks:
- Automatic sprint initialization
- Phase transition gates
- Deliverable tracking
- Sprint closure automation

## Troubleshooting

### Common Issues

**Merge Conflicts**
- This documentation uses BUILDER.md to avoid README conflicts
- Pull from builder remote with: `git pull builder main --allow-unrelated-histories`

**Component Overlap**
- Builder components extend (don't replace) framework components
- Use namespacing for builder-specific items

**Authentication**
- Builder repository is private
- Ensure you have access before cloning

## Contributing

To contribute to builder tools:
1. Fork the builder repository
2. Create feature branch
3. Follow builder patterns
4. Add tests and documentation
5. Submit pull request

## Support

- **Issues**: Report to the builder repository
- **Documentation**: See framework README.md for base functionality
- **Advanced Topics**: Check `projects/claude-projects-development/` for examples

---

*Note: This file (BUILDER.md) is designed to coexist with README.md without conflicts when merging repositories.*