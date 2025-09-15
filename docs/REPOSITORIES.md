# Repository Architecture Guide

Understanding the Claude Projects multi-repository architecture.

## Overview

Claude Projects uses a three-repository model that separates framework distribution, framework development, and user work. This separation ensures clean boundaries, protects intellectual property, and enables independent evolution of each component.

## The Three Repositories

### 1. claude-projects (Framework Repository)

**Purpose**: Public distribution of the Claude Projects framework
**Visibility**: Public / Open Source
**License**: MIT

This is what users clone to get started with Claude Projects.

#### Contents
```
claude-projects/
├── .claude/
│   ├── output-styles/         # Domain workflow templates
│   ├── agents/                # General-purpose agents
│   ├── hooks/                 # Framework quality hooks
│   ├── commands/              # User commands
│   └── settings.json          # Default configuration
├── projects/                  # Example projects (optional)
├── ops/                       # Operational support
├── docs/                      # User documentation
├── .obsidian/                 # Presentation layer config
├── CLAUDE.md                  # System configuration
├── README.md                  # Getting started guide
└── LICENSE                    # MIT license
```

#### What Belongs Here
- Core framework functionality
- General-purpose tools and agents
- User-facing documentation
- Example projects and templates
- Framework quality hooks

#### What Doesn't Belong Here
- Builder methodology and tools
- Development sprints
- Internal processes
- Proprietary workflows

### 2. claude-projects-development (Development Repository)

**Purpose**: Private development of the Claude Projects framework
**Visibility**: Private / Proprietary
**License**: Proprietary

This is where framework development happens.

#### Contents
```
claude-projects-development/
├── .claude/
│   ├── output-styles/
│   │   └── claude-projects-builder.md  # The meta-builder
│   ├── agents/                         # Builder agents
│   │   ├── subagent-builder.md
│   │   ├── hook-manager.md
│   │   └── validation-specialist.md
│   └── hooks/                          # Builder hooks
│       ├── pre-builder-*.sh
│       └── guardian-cascade-*.sh
├── projects/
│   └── claude-projects-development/    # Framework project
│       └── mvp/
│           ├── 00-pm/                  # Project management
│           │   └── 05-sprints/         # Sprint history
│           ├── 01-architecture/        # Architecture docs
│           ├── 02-operations/          # Operations
│           └── 99-research/            # Research
├── builder/                            # Meta-tools
└── BUILDER.md                          # Builder guide
```

#### What Belongs Here
- Builder methodology (5-phase workflow)
- Meta-architecture tools
- Sprint management
- Architecture decisions
- Framework development history
- Guardian cascade patterns
- Proprietary processes

#### What Doesn't Belong Here
- User-facing features
- General-purpose tools
- Public documentation
- User projects

### 3. User Workspaces (Your Projects)

**Purpose**: Individual or team project work
**Visibility**: User-controlled
**License**: User-determined

This is where actual work happens.

#### Typical Structure
```
my-projects/
├── projects/                  # Your domain projects
│   ├── app-prototyping/
│   │   └── my-app/
│   ├── deep-research/
│   │   └── market-analysis/
│   └── custom-domain/
│       └── special-project/
├── .claude/                   # Custom configurations
│   ├── output-styles/         # Your custom styles
│   ├── agents/                # Your custom agents
│   └── settings.local.json    # Your overrides
└── .obsidian/                 # Your preferences
```

#### What Belongs Here
- Your actual project work
- Domain-specific customizations
- Personal workflow configurations
- Private content and IP
- Team-specific tools

## Component Classification

### The Fundamental Question

When deciding where a component belongs, ask:

> "Can users successfully use claude-projects WITHOUT this component?"

- **YES** → Development repository (it's about HOW to build)
- **NO** → Framework repository (it's WHAT users need)

### Classification Examples

#### Hooks
| Hook | Purpose | Repository | Why |
|------|---------|------------|-----|
| `pre-framework-validate-structure.sh` | Validates project structure | Framework | All users need valid structure |
| `pre-builder-enforce-5-phase.sh` | Enforces builder workflow | Development | Only builders need 5-phase |
| `post-framework-quality-gate.sh` | General quality checks | Framework | Benefits all users |
| `pre-guardian-cascade.sh` | Builder validation cascade | Development | Builder methodology |

#### Agents
| Agent | Purpose | Repository | Why |
|-------|---------|------------|-----|
| `research-planner.md` | Plans research tasks | Framework | General-purpose tool |
| `subagent-builder.md` | Creates other agents | Development | Meta-architecture tool |
| `web-searcher.md` | Searches the web | Framework | Common user need |
| `hook-manager.md` | Manages hook lifecycle | Development | Framework development |

#### Output-Styles
| Style | Purpose | Repository | Why |
|-------|---------|------------|-----|
| `deep-research.md` | Research workflow | Framework | User-facing domain |
| `claude-projects-builder.md` | Framework development | Development | Builder methodology |
| `app-prototyping-rapid.md` | App development | Framework | User-facing domain |

## Repository Relationships

### Inheritance Model

```
User Workspace
     ↓ inherits from
Framework Repository
     ↓ may reference
Development Repository (if available)
```

### Configuration Precedence

1. **User customizations** (highest priority)
2. **Development components** (if available)
3. **Framework components** (base functionality)

### Example Configuration

In a user workspace `.claude-projects.json`:

```json
{
  "repositories": {
    "framework": "../claude-projects",
    "development": "../claude-projects-development"
  },
  "inherit": {
    "agents": ["framework", "development"],
    "hooks": ["framework"],
    "output_styles": ["framework"],
    "commands": ["framework", "development"]
  },
  "override": {
    "agents": ".claude/agents",
    "output_styles": ".claude/output-styles"
  }
}
```

## Working with Multiple Repositories

### Initial Setup

#### For Framework Users
```bash
# Clone the framework
git clone https://github.com/claude-projects/framework.git claude-projects
cd claude-projects

# Create your workspace
mkdir my-projects
cd my-projects

# Start working
claude --help
```

#### For Framework Developers
```bash
# Clone both repositories
git clone https://github.com/claude-projects/framework.git claude-projects
git clone https://github.com/claude-projects/development.git claude-projects-development

# Work in development
cd claude-projects-development
/output-style claude-projects-builder
```

### Synchronization

#### Framework Updates
```bash
# In framework repository
git pull origin main
# Users get new features and fixes
```

#### Development Sync
```bash
# In development repository
git pull origin main
# Developers get latest builder tools
```

#### User Projects
```bash
# In user workspace
# Use any sync method:
- Obsidian Sync
- Syncthing
- Git (separate repo)
- Cloud storage
```

## Migration Strategy

### From Single Repository

If you're currently using a single repository:

1. **Identify Components**
   - List all custom components
   - Classify each using the fundamental question

2. **Create Structure**
   ```bash
   # Create new user workspace
   mkdir my-claude-projects
   cd my-claude-projects

   # Copy your projects
   cp -r /old/projects ./projects

   # Copy your customizations
   cp -r /old/.claude ./claude
   ```

3. **Link Repositories**
   - Clone framework repository
   - Configure inheritance
   - Test functionality

4. **Clean Up**
   - Remove framework components from user space
   - Remove user content from framework

### For New Users

New users simply:
1. Clone the framework repository
2. Create their workspace
3. Start working

No migration needed!

## Security Considerations

### Access Control

| Repository | Access | Contents | Risk Level |
|------------|--------|----------|------------|
| Framework | Public | Core functionality | Low |
| Development | Private | Builder methodology | High (IP) |
| User | User-controlled | User projects | Variable |

### Best Practices

1. **Never commit secrets** to any repository
2. **Keep builder methodology** in development repo only
3. **User data stays** in user workspaces
4. **Framework stays generic** - no user-specific code
5. **Use .gitignore** appropriately in each repo

## Component Distribution

### Release Process

```mermaid
graph LR
    DEV[Development Repo] -->|Classify| CLASS{Can users<br/>use without?}
    CLASS -->|NO| FW[Framework Repo]
    CLASS -->|YES| STAY[Stay in Dev]
    FW -->|Public Release| USERS[Users]
```

### MANIFEST Management

Each repository maintains MANIFEST files:

#### Framework MANIFEST
```markdown
## Public Components
- Agents: research-planner, web-searcher, fact-checker
- Hooks: framework-validate-*, framework-quality-*
- Styles: deep-research, app-prototyping
```

#### Development MANIFEST
```markdown
## Private Components
- Agents: subagent-builder, hook-manager
- Hooks: builder-*, guardian-*
- Styles: claude-projects-builder
```

## Troubleshooting

### Common Issues

#### "Component not found"
- Check repository is cloned
- Verify inheritance configuration
- Ensure correct path resolution

#### "Hook classification confusion"
- Apply the fundamental question
- Check MANIFEST files
- Consult hook-manager agent

#### "Repository sync issues"
- Framework and development are separate
- User projects sync independently
- Check git remote configuration

### Resolution Checklist

1. ✓ All three repositories properly separated?
2. ✓ Components classified correctly?
3. ✓ Inheritance configured?
4. ✓ Paths resolving correctly?
5. ✓ No cross-repository dependencies?

## FAQ

### Q: Why three repositories?

**A**: Separation of concerns:
- Framework: What everyone needs
- Development: How we build it
- User: Where work happens

### Q: Can I use just the framework?

**A**: Yes! The framework is fully functional standalone. Development repository is only for framework developers.

### Q: How do I contribute?

**A**:
- Framework improvements: Pull request to framework repo
- New domains/tools: Pull request to framework repo
- Builder improvements: Requires development access

### Q: What about templates?

**A**: Template repository (future) will provide project starters, separate from framework.

## Summary

The three-repository architecture provides:

1. **Clean Boundaries**: Clear separation of framework, development, and user work
2. **IP Protection**: Builder methodology stays private
3. **User Privacy**: User work remains separate
4. **Independent Evolution**: Each repository can evolve independently
5. **Flexible Distribution**: Components distributed based on purpose

Remember the fundamental question: "Can users use the framework without this?" - it guides all classification decisions.

---

For detailed architecture documentation, see:
- [Framework Architecture](projects/claude-projects-development/mvp%20(depricated)/01-architecture/framework-architecture.md)
- [Repository Separation Architecture](projects/claude-projects-development/mvp%20(depricated)/01-architecture/repository-separation-architecture.md)