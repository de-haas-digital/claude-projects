# Claude Projects Repository Guide

## Repository Architecture

The Claude Projects ecosystem implements a sophisticated multi-repository pattern: **3 Strategic GitHub Repositories ←→ 1 Unified Local Development Environment**. This architecture solves the fundamental tension between developer productivity, strategic distribution, IP protection, and user experience.

## Core Classification Principle

**The fundamental question for any component:**
> "Can users successfully use claude-projects WITHOUT this component?"

- **YES** → It belongs in the private development repository (HOW to build)
- **NO** → It belongs in the public framework repository (WHAT users need)

```mermaid
graph TB
    subgraph "Future Public Space"
        Framework[claude-projects/framework<br/>📦 Distribution Repository<br/>WHAT users need to USE claude-projects]
        Template[claude-projects/template<br/>🚀 Starter Repository<br/>WHERE users begin new projects]
    end
    
    subgraph "Private Space (Protected IP)"
        Development[claude-projects/development<br/>🔧 Development Repository<br/>HOW we build claude-projects]
    end
    
    Development -->|Releases & Updates| Framework
    Development -->|Structure Updates| Template
    Template -->|Creates| UserProject[Your Project Repository<br/>WHERE users do their work]
    Framework -->|Powers| UserProject
    
    style Framework fill:#e1f5e1
    style Template fill:#e1f5e1
    style Development fill:#ffe1e1
    style UserProject fill:#e1e5f5
```

## Repository Descriptions

### 1. Framework Repository (Public)
**URL**: `https://github.com/claude-projects/framework`  
**Purpose**: Production-ready framework distribution  
**Audience**: End users, teams, domain practitioners  

This is the main repository that users clone to get started with Claude Projects. It contains:
- ✅ Stable, tested output-styles for various domains
- ✅ Production-ready subagents and automation
- ✅ Comprehensive documentation and examples
- ✅ Community contributions and discussions

**When to use**: When you want to USE the Claude Projects framework for your work.

### 2. Development Repository (Private)
**URL**: `https://github.com/claude-projects/development`  
**Purpose**: Framework development and maintenance  
**Audience**: Framework maintainers, core contributors  
**Access**: Restricted to authorized developers  

This is where the framework is actively developed. It contains:
- 🔧 Builder tools for creating new architectures
- 🔧 Sprint management and development workflows
- 🔧 Testing and validation suites
- 🔧 Experimental features and prototypes

**When to use**: When you want to DEVELOP the Claude Projects framework itself.

### 3. Template Repository
**URL**: `https://github.com/claude-projects/template`  
**Purpose**: Quick-start template for new projects  
**Audience**: Teams starting new collaborative projects  

This is a GitHub template repository for creating new projects. It contains:
- 🚀 Pre-configured directory structure
- 🚀 Essential framework files (CLAUDE.md)
- 🚀 Placeholder configuration directories
- 🚀 Example project layout

**When to use**: When you want to START a new project with proper structure.

## Decision Tree: Which Repository Do I Need?

```mermaid
graph TD
    Start{What do you want to do?}
    
    Start -->|Use Claude Projects<br/>for my work| UseFramework[Clone Framework Repository]
    Start -->|Start a new<br/>team project| UseTemplate[Use Template Repository]
    Start -->|Develop/improve<br/>the framework| UseDevelopment[Clone Development Repository]
    
    UseFramework --> Framework[framework repository<br/>git clone .../framework]
    UseTemplate --> Template[template repository<br/>GitHub: 'Use this template']
    UseDevelopment --> Development[development repository<br/>git clone .../development]
    
    Framework --> Work[Start working with<br/>existing capabilities]
    Template --> Create[Create structured<br/>project repository]
    Development --> Build[Build new capabilities<br/>for framework]
```

## Common Scenarios

### Scenario 1: Individual Developer
**"I want to use Claude Projects for my personal projects"**

```bash
# Clone the framework
git clone https://github.com/claude-projects/framework.git claude-projects
cd claude-projects

# Start working
/output-style app-prototyping-rapid
```

### Scenario 2: Team Collaboration
**"We want to collaborate on a project using Claude Projects"**

1. Go to https://github.com/claude-projects/template
2. Click "Use this template"
3. Create your team repository
4. Invite team members
5. Everyone clones and works together

### Scenario 3: Framework Contributor
**"I want to create a new output-style for the framework"**

```bash
# Need access to private development repo
git clone https://github.com/claude-projects/development.git claude-projects-development
cd claude-projects-development

# Use builder workflow
/output-style claude-projects-builder
```

### Scenario 4: Multi-Repository Setup
**"I want the complete development environment"**

```bash
# Set up workspace
mkdir ~/GitHub && cd ~/GitHub

# Clone all repositories
git clone https://github.com/claude-projects/framework.git claude-projects
git clone https://github.com/claude-projects/development.git claude-projects-development
git clone https://github.com/claude-projects/template.git claude-projects-template

# Work in development for building
cd claude-projects-development

# Work in framework for using
cd ../claude-projects
```

## Repository Relationships

### Version Synchronization

| Component | Framework | Development | Template |
|-----------|-----------|-------------|----------|
| CLAUDE.md | v3.0 (stable) | v3.0 (latest) | v3.0 (stable) |
| Output-styles | Production set | All + experimental | None (user adds) |
| Project structure | Examples only | Full implementation | Empty template |
| Documentation | User-focused | Developer-focused | Setup-focused |

### Update Flow

```mermaid
sequenceDiagram
    participant Dev as Development
    participant Test as Testing
    participant FW as Framework
    participant Tmpl as Template
    participant User as User Projects
    
    Dev->>Dev: Develop feature
    Dev->>Test: Run test suite
    Test->>Dev: Validation results
    Dev->>FW: Release update
    Dev->>Tmpl: Update structure
    FW->>User: Users pull updates
    Tmpl->>User: New projects get latest
```

## Migration Paths

### From Framework to Development
When you need to contribute to the framework:

1. Fork the development repository (if external contributor)
2. Clone your fork/development repo
3. Create a development sprint
4. Follow the 5-phase builder workflow
5. Submit changes via PR

### From Template to Framework
When your project needs framework capabilities:

1. Add framework as remote:
   ```bash
   git remote add framework https://github.com/claude-projects/framework.git
   ```
2. Pull specific components:
   ```bash
   # Get output-styles
   git checkout framework/main -- .claude/output-styles/
   ```

### From Standalone to Template
When organizing an existing project:

1. Clone the template
2. Copy your existing work into appropriate phases
3. Add framework configurations
4. Remove template git history
5. Initialize as your project

## Access Requirements

### Public Repositories (Framework, Template)
- ✅ No authentication required for read access
- ✅ GitHub account for issues/discussions
- ✅ Fork & PR for contributions

### Private Repository (Development)
- 🔒 Invitation required for access
- 🔒 SSH keys configured for cloning
- 🔒 Maintainer role for direct commits
- 🔒 Understanding of builder workflow

## Best Practices

### For Framework Users
- Pull updates regularly for latest features
- Don't modify framework files directly
- Use project directories for your work
- Contribute improvements back via PRs

### For Template Users  
- Keep CLAUDE.md updated
- Document your project-specific conventions
- Share successful patterns with community
- Don't commit sensitive data

### For Development Contributors
- Always work in sprints
- Follow the 5-phase workflow
- Test thoroughly before releasing
- Document architecture decisions
- Coordinate releases with team

## FAQ

**Q: Can I use the framework without cloning?**  
A: No, Claude Projects requires local files for Claude Code to read configurations.

**Q: How often are repositories updated?**  
A: Framework receives updates after each development sprint completion. Template updates with major structure changes.

**Q: Can I create my own repository structure?**  
A: Yes, but keeping the standard structure ensures compatibility with tools and workflows.

**Q: How do I get access to the development repository?**  
A: Contact the maintainers with your contribution plans and experience.

**Q: Should I fork or use the template?**  
A: Use template for new projects, fork for contributing to framework.

## Support and Resources

### Documentation
- Framework Docs: In framework repository `/docs`
- Development Docs: In development repository `/docs`  
- Template Docs: This file and template README

### Community
- Discussions: https://github.com/claude-projects/framework/discussions
- Issues: https://github.com/claude-projects/framework/issues
- Discord: [Coming soon]

### Getting Help
1. Check repository-specific README
2. Review this guide
3. Search existing issues
4. Ask in discussions
5. Contact maintainers

---

*Last Updated: Sprint 48 | Framework v3.0*