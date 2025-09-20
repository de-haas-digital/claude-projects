<<<<<<< Updated upstream
<<<<<<< HEAD
# Claude Projects Builder Repository

**Private repository for development and meta-building tools**

This repository contains internal tools for building and maintaining the Claude Projects Framework.

## Contents

- `FRAMEWORK-AGENT-DISTRIBUTION.md` - Distribution strategy documentation

## Related Repositories

- [framework](https://github.com/claude-projects/framework) - Public core framework
- [projects](https://github.com/claude-projects/projects) - Private client implementations

## Status

This is a private repository for framework development tools only.
=======
# Claude Projects - Client Projects Repository

**Private repository for client implementations**

This repository contains project-specific implementations of the Claude Projects Framework.
=======
# My Claude Projects

Welcome to your personal Claude Projects workspace!

## 🚀 Getting Started

This template provides the basic structure for your Claude Projects workspace.

### Setup Instructions

1. **Get the Framework CLAUDE.md**
   ```bash
   # Download the latest CLAUDE.md from the framework
   curl -O https://raw.githubusercontent.com/claude-projects/framework/main/CLAUDE.md
   ```
>>>>>>> Stashed changes

2. **Create Your Project Structure**
   ```bash
   # Create your first project
   mkdir -p projects/my-domain/my-project
   cd projects/my-domain/my-project
   
   # Add required directories
   mkdir -p 00-pm 99-research
   mkdir -p 01-phase 02-phase
   ```

3. **Customize Your Configuration**
   ```bash
   # Create your .claude directory
   mkdir -p .claude/output-styles
   mkdir -p .claude/agents
   mkdir -p .claude/commands
   mkdir -p .claude/hooks
   ```

## 📁 Workspace Structure

<<<<<<< Updated upstream
Each subdirectory in `/projects/` represents a domain-specific implementation:

- `claude-projects-development/` - Framework development domain
- `deep-research/` - Research methodology domain
- `lean-canvas/` - Business model canvas domain
- `app-prototyping/` - Application prototyping domain
- `installation-system/` - Installation automation domain
- `communication/` - Documentation and communication domain

## Related Repositories

- [framework](https://github.com/claude-projects/framework) - Public core framework
- [builder](https://github.com/claude-projects/builder) - Private development tools

## Status

This is a private repository containing client-specific implementations.
>>>>>>> 27b61d8d5a54456b66b547456a465f934042e78f
=======
```
my-claude-projects/
├── CLAUDE.md                    # Get from framework
├── .claude/                     # Your configurations
│   ├── output-styles/          # Custom workflows
│   ├── agents/                 # Custom agents
│   ├── commands/               # Custom commands
│   └── hooks/                  # Custom hooks
├── projects/                    # Your projects
│   └── {domain}/               # Domain grouping
│       └── {project}/          # Individual project
│           ├── 00-pm/          # Project management
│           ├── 01-{phase}/     # First phase
│           ├── 02-{phase}/     # Second phase
│           └── 99-research/    # Research
└── ops/                        # Your operations
```

## 🎯 Quick Start Examples

### Create a Web App Project
```bash
mkdir -p projects/web-apps/todo-app
cd projects/web-apps/todo-app
mkdir -p 00-pm 01-design 02-build 03-deploy 99-research
```

### Create a Research Project
```bash
mkdir -p projects/research/ai-ethics
cd projects/research/ai-ethics
mkdir -p 00-pm 01-plan 02-search 03-analyze 99-research
```

### Create a Documentation Project
```bash
mkdir -p projects/docs/api-guide
cd projects/docs/api-guide
mkdir -p 00-pm 01-outline 02-write 03-review 99-research
```

## 🔧 Customization

### Adding Custom Output Styles

Create `.claude/output-styles/my-style.md`:
```markdown
# Custom Style Instructions

## Specific Behaviors
[Your custom workflow instructions]
```

### Adding Custom Commands

Create `.claude/commands/my-command.md`:
```yaml
---
command: mycommand
description: My custom command
---

# Implementation
[Command details]
```

## 📚 Resources

- **Framework Documentation**: [claude-projects/framework](https://github.com/claude-projects/framework)
- **Examples**: See the framework repository for examples
- **Community**: Join discussions in the framework repository

## 🤝 Sharing Your Work

When you're ready to share:
1. Push to your GitHub repository
2. Others can use your repo as a template
3. Share custom output-styles with the community

## 📝 Notes

- This is YOUR workspace - customize it however you need
- The CLAUDE.md from framework provides the core functionality
- Add your own configurations to extend capabilities
- Keep project structure consistent for better organization

## 🚦 Getting Help

- Check the [Framework Documentation](https://github.com/claude-projects/framework)
- Review example projects in the framework
- Ask questions in the community discussions

---

*This workspace was created from the claude-projects template*
>>>>>>> Stashed changes
