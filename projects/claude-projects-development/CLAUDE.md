# Claude Projects Development Domain

**Version**: 1.0
**Type**: Builder Domain
**Framework**: Claude Projects Framework 4.0
**Style:** claude-projects-builder

## Purpose

This domain contains the builder tools and infrastructure for the Claude Projects Framework. It provides:
- Distribution engine for managing multi-repository architecture
- Specialized agents for framework development
- Hooks for automation and quality control
- Scripts for asset management and validation

## Domain Structure

```
claude-projects-development/
├── .claude/                    # Builder components
│   ├── agents/                # Builder-specific agents
│   ├── hooks/                 # Automation hooks
│   ├── output-styles/         # Builder workflow styles
│   └── scripts/               # Builder utility scripts
├── mvp-oct-01/                # Active project
│   └── 00-sprints/            # Sprint-based development
├── README.md                  # Builder documentation
└── CLAUDE.md                  # This file
```

## Key Components

### Agents
- `claude-projects-builder`: Complete domain architecture builder
- `claude-projects-deployment-coordinator`: Git operations coordinator
- `claude-projects-documentation-generator`: Documentation automation
- `claude-projects-hook-manager`: Hook lifecycle management
- `claude-projects-subagent-builder`: Sub-agent creation and optimization
- `claude-projects-test-runner`: Test execution and validation
- `claude-projects-validation-specialist`: Component validation

### Scripts
- `builder-distribution-engine.sh`: Core distribution logic
- `builder-manifest-processor.sh`: Manifest processing
- `builder-distribute-agents.sh`: Agent distribution
- `framework-asset-validator.sh`: Asset validation

### Hooks
- Pre-hooks for validation and enforcement
- Post-hooks for automation and sync
- Prompt hooks for user interaction
- Stop hooks for quality gates

## Integration

This domain integrates with the Claude Projects Framework to provide development and distribution capabilities across the three-repository system (Framework, Builder, Projects).

## Usage

1. The builder tools are automatically available when working within the framework
2. Use specialized agents for complex framework tasks
3. Scripts handle asset distribution and validation
4. Hooks provide automated quality control and workflow management