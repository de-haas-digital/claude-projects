# Claude Projects Example Gallery

**Repository**: [claude-projects/projects](https://github.com/claude-projects/projects) (Public)

## Overview

This documentation covers example projects demonstrating the Claude Projects framework in action across various domains. These examples serve as templates and learning resources for framework users.

## Featured Domains

### 🔬 Deep Research
Advanced research workflows with citation management, literature reviews, and systematic analysis.

**Example Projects**:
- `deep-research/literature-review/` - Academic literature synthesis
- `deep-research/market-analysis/` - Comprehensive market research
- `deep-research/competitive-intel/` - Competitor analysis framework

### 🚀 App Prototyping
Rapid application development with iterative design and testing.

**Example Projects**:
- `app-prototyping/saas-mvp/` - SaaS minimum viable product
- `app-prototyping/mobile-app/` - Mobile application prototype
- `app-prototyping/api-service/` - RESTful API service design

### 📊 Lean Canvas
Business model validation and startup planning.

**Example Projects**:
- `lean-canvas/startup-validation/` - Startup idea validation
- `lean-canvas/pivot-analysis/` - Business pivot evaluation
- `lean-canvas/market-fit/` - Product-market fit assessment

### 🎯 Strategic Planning
Organizational strategy and roadmap development.

**Example Projects**:
- `strategic-planning/okr-framework/` - OKR implementation
- `strategic-planning/roadmap-2025/` - Product roadmap planning
- `strategic-planning/team-scaling/` - Team growth strategy

## Installation

**Prerequisites**: You must have the base framework installed first.

### From Projects Repository

```bash
# Clone the projects repository
git clone https://github.com/claude-projects/projects
cd projects

# Ask Claude to install example projects
claude
> "Install the example projects from this repository"
```

### What Happens

Claude will:
1. Read the projects-specific instructions
2. Copy example projects to your `projects/` directory
3. Preserve any existing projects you've created
4. Set up the projects git remote
5. Configure domain-specific components

## After Installation

Your unified environment now includes:
```
~/GitHub/claude-projects/
├── projects/
│   ├── deep-research/        # Research examples
│   ├── app-prototyping/      # App development examples
│   ├── lean-canvas/          # Business model examples
│   └── your-projects/        # Your custom projects
├── PROJECTS.md               # This file
├── BUILDER.md                # Builder documentation (if installed)
└── README.md                 # Main framework documentation
```

## Using Example Projects

### 1. Explore an Example
```bash
cd ~/GitHub/claude-projects/projects/deep-research/literature-review
claude
> "Show me how this project is structured"
```

### 2. Clone for Your Use
```bash
# Copy an example as a starting point
cp -r deep-research/literature-review deep-research/my-research
cd deep-research/my-research
```

### 3. Learn from Patterns
Each example demonstrates:
- Proper sprint structure
- Domain-specific workflows
- Output style usage
- Hook integration
- Documentation standards

## Project Structure

All example projects follow the framework's standard structure:

```
example-project/
├── 00-sprints/              # Sprint execution
│   └── sprint-01-initial/   # First sprint
├── 00-pm/                   # Project management
│   ├── STATUS.md           # Current status
│   └── ROADMAP.md          # Project roadmap
├── 99-research/             # Research assets
│   └── references.md       # External references
└── CLAUDE.md               # Project configuration
```

## Learning Path

### For Beginners
1. Start with `lean-canvas/startup-validation/`
2. Explore the sprint structure
3. See how workflows are organized
4. Try modifying for your idea

### For Researchers
1. Begin with `deep-research/literature-review/`
2. Understand citation management
3. Learn systematic analysis patterns
4. Adapt for your research domain

### For Developers
1. Check `app-prototyping/saas-mvp/`
2. Study the iterative development flow
3. See testing integration
4. Build your own prototype

## Best Practices

### When Using Examples

**DO**:
- Copy examples as starting templates
- Modify to fit your specific needs
- Learn from the patterns demonstrated
- Keep the structural organization

**DON'T**:
- Modify the original examples directly
- Break the sprint structure
- Ignore documentation patterns
- Skip methodology steps

### Creating Your Own Projects

Based on these examples, your projects should:
1. Follow the standard directory structure
2. Use appropriate output styles
3. Document decisions and progress
4. Maintain sprint discipline
5. Include clear CLAUDE.md configuration

## Advanced Usage

### Mixing Domains
Combine patterns from multiple examples:
```bash
# Research-driven app development
projects/
└── research-app/
    ├── 00-sprints/
    │   ├── sprint-01-research/     # From deep-research
    │   └── sprint-02-prototype/    # From app-prototyping
    └── CLAUDE.md
```

### Custom Domains
Create new domains based on example patterns:
```bash
# Your specialized domain
projects/
└── my-domain/
    ├── template-project/
    └── active-project/
```

## Contributing Examples

To contribute new example projects:
1. Follow the standard project structure
2. Include comprehensive documentation
3. Add domain-specific best practices
4. Test with fresh installation
5. Submit pull request to projects repository

## Updating Examples

To get latest example projects:
```bash
cd ~/GitHub/claude-projects
git pull projects main
```

This merges new examples without affecting your work.

## Support

- **Issues**: Report to the projects repository
- **Framework**: See README.md for core functionality
- **Builder Tools**: See BUILDER.md if you have access
- **Community**: Share your projects and learn from others

---

*Note: This file (PROJECTS.md) is designed to coexist with README.md without conflicts when merging repositories.*