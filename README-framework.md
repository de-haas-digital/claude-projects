# Claude Projects Framework

<div align="center">

[![Version](https://img.shields.io/badge/version-3.0-blue.svg)](https://github.com/claude-projects/framework/releases)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude-Code-purple.svg)](https://claude.ai/code)
[![Documentation](https://img.shields.io/badge/docs-online-brightgreen.svg)](docs/)

**A domain-driven architecture framework for Claude Code that transforms how you build with AI**

[Quick Start](#quick-start) • [Features](#key-features) • [Documentation](#documentation) • [Examples](#examples) • [Community](#community)

</div>

---

## What is Claude Projects?

Claude Projects is a comprehensive framework that brings structure, consistency, and scalability to AI-assisted development. It provides domain-specific workflows, intelligent automation, and team collaboration capabilities through a carefully designed architecture.

## Key Features

✨ **Domain-Specific Workflows** - Pre-built output-styles for different domains (app prototyping, deep research, etc.)

🤖 **Intelligent Subagents** - Specialized AI agents for focused tasks (validation, testing, documentation)

🔧 **Automation Hooks** - Event-driven scripts that enforce quality and methodology

📁 **Structured Projects** - Consistent project organization with phase-based methodologies

🚀 **Team Collaboration** - Shared configurations and synchronized workflows

## Quick Start

### Prerequisites

- Claude Code CLI installed
- Git for version control
- Basic familiarity with markdown

### Installation

```bash
# Clone the framework
git clone https://github.com/claude-projects/framework.git claude-projects
cd claude-projects

# Verify installation
ls -la .claude/
```

### Your First Project

1. **Choose a domain** for your project:
   ```bash
   # View available output-styles
   ls .claude/output-styles/
   ```

2. **Create your project structure**:
   ```bash
   # Example: Create an app prototype project
   mkdir -p projects/app-prototyping/my-first-app/{00-pm,01-analyze,02-build,03-validate,99-research}
   ```

3. **Start working** with Claude Code:
   ```
   /output-style app-prototyping-rapid
   Help me build a task management web app
   ```

## Project Structure

```
claude-projects/
├── .claude/                    # Framework configuration
│   ├── output-styles/         # Domain workflows
│   ├── agents/               # Specialist subagents
│   ├── hooks/                # Automation scripts
│   └── commands/             # User shortcuts
├── projects/                   # Your work goes here
│   └── {domain}/             # Domain organization
│       └── {project}/        # Individual projects
├── ops/                       # Operations & quality
└── CLAUDE.md                  # System configuration
```

## Available Domains

| Domain | Output-Style | Use Case |
|--------|-------------|----------|
| **app-prototyping** | `app-prototyping-rapid` | Rapid web application prototypes |
| **deep-research** | `deep-research` | AI-powered research projects |
| **claude-projects-development** | `claude-projects-builder` | Framework development (private) |

## Documentation

### Core Concepts
- [Getting Started Guide](docs/GETTING_STARTED.md) - Detailed setup and first steps
- [Output Styles](docs/OUTPUT_STYLES.md) - Understanding domain workflows
- [Commands Reference](docs/COMMANDS.md) - Available commands and usage
- [Hooks System](docs/HOOKS.md) - Automation and quality enforcement

### Working with Projects
- [Project Structure](docs/PROJECT_STRUCTURE.md) - Organization patterns
- [Available Domains](docs/DOMAINS.md) - Domain-specific capabilities
- [Team Collaboration](docs/COLLABORATION.md) - Working with teams

### Troubleshooting
- [Common Issues](docs/TROUBLESHOOTING.md) - Solutions to frequent problems
- [FAQ](docs/FAQ.md) - Frequently asked questions

## Examples

### Basic Usage
```bash
# Switch to a domain workflow
/output-style app-prototyping-rapid

# Use a specialized agent
/task validation-specialist "Review my code quality"

# Run a command
/command validate-structure
```

### Advanced Workflows
See the [examples/](examples/) directory for:
- Multi-phase project workflows
- Team collaboration setups
- Custom domain configurations
- Hook automation patterns

## Community

### Getting Help
- 📖 [Documentation](docs/) - Comprehensive guides
- 💬 [Discussions](https://github.com/claude-projects/framework/discussions) - Community forum
- 🐛 [Issues](https://github.com/claude-projects/framework/issues) - Bug reports

### Contributing
We welcome contributions! Please see our [Contributing Guide](.github/CONTRIBUTING.md) for:
- Code of conduct
- Development setup
- Submission process
- Coding standards

### Related Repositories
- [claude-projects/development](https://github.com/claude-projects/development) - Framework development (private)
- [claude-projects/template](https://github.com/claude-projects/template) - Project starter template

## Version Compatibility

| Framework Version | Claude Code Version | Status |
|------------------|-------------------|---------|
| 3.0.x | Latest | ✅ Current |
| 2.x.x | Legacy | ⚠️ Limited support |
| 1.x.x | Legacy | ❌ Deprecated |

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

Built with ❤️ by the Claude Projects community and powered by Anthropic's Claude.

---

<div align="center">

**Ready to transform your AI development workflow?**

[Get Started](docs/GETTING_STARTED.md) • [View Examples](examples/) • [Join Community](https://github.com/claude-projects/framework/discussions)

</div>