# Claude Projects Template

<div align="center">

🚀 **Start your Claude Projects journey here** 🚀

[![Template](https://img.shields.io/badge/template-repository-brightgreen.svg)](https://github.com/claude-projects/template/generate)
[![Claude Code](https://img.shields.io/badge/Claude-Code-purple.svg)](https://claude.ai/code)
[![Framework](https://img.shields.io/badge/framework-v3.0-blue.svg)](https://github.com/claude-projects/framework)

**A ready-to-use template for creating structured AI-assisted projects**

[Use This Template](#quick-start) • [Structure](#project-structure) • [Customization](#customization) • [Examples](#examples)

</div>

---

## What is This Template?

This template provides the complete Claude Projects structure for starting new projects. It includes:
- Pre-configured directory structure
- Essential framework files (CLAUDE.md)
- Placeholder directories for configurations
- Example project layout
- Team collaboration setup

Perfect for:
- 🎯 Starting new domain projects
- 👥 Setting up team collaborations
- 🔄 Migrating existing projects
- 📚 Learning the framework structure

## Quick Start

### Option 1: GitHub Template (Recommended)

1. **Click "Use this template"** button above or [click here](https://github.com/claude-projects/template/generate)

2. **Configure your new repository**:
   - Repository name: `my-project-name`
   - Description: Your project description
   - Visibility: Public or Private
   - Include all branches: No (unchecked)

3. **Clone your new repository**:
   ```bash
   git clone https://github.com/YOUR-USERNAME/my-project-name.git
   cd my-project-name
   ```

4. **Start working**:
   ```bash
   # Open with Claude Code
   claude .
   ```

### Option 2: Manual Setup

```bash
# Clone the template
git clone https://github.com/claude-projects/template.git my-project
cd my-project

# Remove template git history
rm -rf .git
git init

# Create your own repository
git add .
git commit -m "Initial project setup from Claude Projects template"
```

## Project Structure

Your new project will have this structure:

```
my-project/
├── .claude/                    # Configuration layer
│   ├── output-styles/         # Domain workflows (add your own)
│   │   └── .gitkeep
│   ├── agents/               # Specialized agents (add your own)
│   │   └── .gitkeep
│   ├── hooks/                # Automation scripts (add your own)
│   │   └── .gitkeep
│   └── commands/             # Custom commands (add your own)
│       └── .gitkeep
├── projects/                   # Your work goes here
│   └── {DOMAIN}/             # Replace with your domain
│       └── {PROJECT}/        # Replace with your project
│           ├── 00-pm/        # Project management (REQUIRED)
│           ├── 01-{phase}/   # First methodology phase
│           ├── 02-{phase}/   # Second methodology phase
│           └── 99-research/  # Continuous research (REQUIRED)
├── ops/                       # Operations (optional)
│   └── .gitkeep
├── CLAUDE.md                  # System configuration (DO NOT REMOVE)
├── README.md                  # This file (customize for your project)
└── .gitignore                # Git ignore rules
```

## Customization

### Step 1: Choose Your Domain

Decide what domain your project belongs to:
- `app-prototyping` - For web applications
- `deep-research` - For research projects
- `data-analysis` - For data projects
- `[your-custom-domain]` - Create your own!

### Step 2: Set Up Your Project Structure

```bash
# Example for app-prototyping domain
mkdir -p projects/app-prototyping/my-app/{00-pm,01-analyze,02-build,03-validate,99-research}

# Example for deep-research domain
mkdir -p projects/deep-research/my-research/{00-pm,01-plan,02-search,03-validate,04-iterate,99-research}

# Example for custom domain
mkdir -p projects/my-domain/my-project/{00-pm,01-phase1,02-phase2,03-phase3,99-research}
```

### Step 3: Add Domain Configuration

If using an existing domain, copy its output-style:
```bash
# Get output-style from framework repository
curl -o .claude/output-styles/app-prototyping-rapid.md \
  https://raw.githubusercontent.com/claude-projects/framework/main/.claude/output-styles/app-prototyping-rapid.md
```

Or create your own:
```bash
# Create custom output-style
cat > .claude/output-styles/my-domain.md << 'EOF'
# Custom Style Instructions

## Your Role
You are a [domain] specialist...

## Your Mission
[Define the mission for this domain]

## Workflow Process
[Define the workflow phases]
EOF
```

### Step 4: Customize This README

Replace this README content with your project-specific information:

```markdown
# [Your Project Name]

## Overview
[Brief description of your project]

## Project Structure
[Explain your specific structure]

## Getting Started
[How team members should start]

## Workflow
[Your project's workflow]

## Team
[Team members and roles]
```

## Working with Teams

### For Project Owners

1. **Set up the repository** using this template
2. **Configure access** for team members
3. **Document workflow** in README
4. **Create initial structure** for the project
5. **Define conventions** in CLAUDE.md if needed

### For Team Members

1. **Clone the repository**:
   ```bash
   git clone [repository-url]
   cd [project-name]
   ```

2. **Understand the structure**:
   ```bash
   # Review project organization
   ls -la projects/
   
   # Check available configurations
   ls -la .claude/
   ```

3. **Start contributing**:
   ```
   # In Claude Code
   /output-style [domain-style]
   ```

## Migration Guide

### From Existing Project

1. **Copy your existing files** into appropriate phases:
   ```bash
   # Example migration
   cp -r old-project/docs/* projects/my-domain/my-project/99-research/
   cp -r old-project/src/* projects/my-domain/my-project/02-build/
   ```

2. **Organize by methodology**:
   - Planning docs → `00-pm/`
   - Research/reference → `99-research/`
   - Phase-specific work → `01-*/`, `02-*/`, etc.

3. **Add framework files**:
   - Keep CLAUDE.md as-is
   - Add output-styles if needed
   - Configure hooks for automation

### From Other Frameworks

See [MIGRATION.md](docs/MIGRATION.md) for detailed migration guides from:
- Traditional project structures
- Monorepo setups
- Multi-repo architectures

## Examples

### Example 1: Web App Project

```
projects/app-prototyping/task-manager/
├── 00-pm/
│   ├── 01-status.md
│   ├── 02-charter.md
│   └── 04-requirements.md
├── 01-analyze/
│   ├── user-stories.md
│   └── wireframes/
├── 02-build/
│   ├── index.html
│   ├── app.js
│   └── styles.css
├── 03-validate/
│   └── test-results.md
└── 99-research/
    └── competitor-analysis.md
```

### Example 2: Research Project

```
projects/deep-research/ai-ethics/
├── 00-pm/
│   └── research-plan.md
├── 01-plan/
│   └── research-questions.md
├── 02-search/
│   └── literature-review.md
├── 03-validate/
│   └── findings.md
├── 04-iterate/
│   └── refined-analysis.md
└── 99-research/
    └── references.md
```

## Best Practices

### Do's ✅
- Keep 00-pm/ and 99-research/ directories
- Follow the phase-based structure
- Use output-styles for domain workflows
- Document your conventions
- Commit CLAUDE.md to the repository

### Don'ts ❌
- Don't modify CLAUDE.md unless necessary
- Don't skip required directories
- Don't mix different domains in one project
- Don't put code in .claude/ directories
- Don't ignore the methodology phases

## Troubleshooting

### Common Issues

**Q: Claude Code doesn't recognize my structure**
- Ensure CLAUDE.md is present
- Check that projects/ directory exists
- Verify .claude/ directory structure

**Q: How do I add custom configurations?**
- Add output-styles to `.claude/output-styles/`
- Create agents in `.claude/agents/`
- Add hooks to `.claude/hooks/`

**Q: Can I use multiple domains?**
- Yes, create separate projects for each domain
- Keep domain-specific work isolated

## Next Steps

1. ✏️ **Customize this README** for your project
2. 📁 **Set up your project structure** 
3. 🎨 **Add domain configurations** if needed
4. 👥 **Invite team members** to collaborate
5. 🚀 **Start building** with Claude Code!

## Resources

- [Framework Documentation](https://github.com/claude-projects/framework)
- [Example Projects](https://github.com/claude-projects/examples)
- [Community Support](https://github.com/claude-projects/framework/discussions)

---

<div align="center">

**Ready to start your project?**

[Use This Template](https://github.com/claude-projects/template/generate) • [View Framework](https://github.com/claude-projects/framework) • [Get Help](https://github.com/claude-projects/framework/discussions)

*This template is part of the Claude Projects Framework v3.0*

</div>