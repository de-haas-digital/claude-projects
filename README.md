# Claude Projects Framework

<div align="center">

[![Version](https://img.shields.io/badge/version-3.0-blue.svg)](https://github.com/claude-projects/framework/releases)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude-Code-purple.svg)](https://claude.ai/code)
[![Documentation](https://img.shields.io/badge/docs-comprehensive-brightgreen.svg)](docs/)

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
├── docs/                      # Documentation
└── CLAUDE.md                  # System configuration
```

## Available Domains

| Domain | Output-Style | Use Case |
|--------|-------------|----------|
| **app-prototyping** | `app-prototyping-rapid` | Rapid web application prototypes |
| **deep-research** | `deep-research` | AI-powered research projects |
| **[Your Domain]** | Create custom output-styles | Your specific workflows |

## Documentation

### Core Concepts
- [Repository Guide](docs/REPOSITORIES.md) - Understanding the multi-repository architecture
- [Getting Started](docs/GETTING_STARTED.md) - Detailed setup and first steps
- [Output Styles](docs/OUTPUT_STYLES.md) - Domain-specific workflows
- [Commands Reference](docs/COMMANDS.md) - Available commands and usage

### Working with Projects
- [Project Structure](docs/PROJECT_STRUCTURE.md) - Organization patterns
- [Available Domains](docs/DOMAINS.md) - Domain-specific capabilities
- [Team Collaboration](docs/COLLABORATION.md) - Working with teams

### Advanced Topics
- [Hooks System](docs/HOOKS.md) - Automation and quality enforcement
- [Creating Subagents](docs/SUBAGENTS.md) - Building specialized agents
- [Custom Domains](docs/CUSTOM_DOMAINS.md) - Creating your own workflows

## Framework Development

For those interested in extending or contributing to the Claude Projects framework itself, there is a separate development project with its own [development documentation](projects/claude-projects-development/README.md). This includes:

- The builder output-style for creating new domain architectures
- Sprint management for framework development
- Meta-architecture tools and testing suites
- Development processes and contribution guidelines

If you have the development project available, you can use the `claude-projects-builder` output-style to create new domain architectures and extend the framework's capabilities.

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

### Starting a New Project
```bash
# Use the template for team projects
gh repo create my-team/new-project --template claude-projects/template

# Or create locally
mkdir -p projects/app-prototyping/todo-app
cd projects/app-prototyping/todo-app
```

## Community

### Getting Help
- 📖 [Documentation](docs/) - Comprehensive guides
- 💬 [Discussions](https://github.com/claude-projects/framework/discussions) - Community forum
- 🐛 [Issues](https://github.com/claude-projects/framework/issues) - Bug reports
- 📧 [Contact](mailto:support@claude-projects.org) - Direct support

### Contributing
We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for:
- Code of conduct
- Development setup
- Submission process
- Coding standards

### Template Repository
Start new projects quickly with our template repository (when available):
- Pre-configured structure at `https://github.com/claude-projects/template`
- Essential framework files included
- Team collaboration ready
- Use GitHub's template feature to create your project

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

*Claude Projects Framework v3.0 - Transforming knowledge work with AI*

</div>
