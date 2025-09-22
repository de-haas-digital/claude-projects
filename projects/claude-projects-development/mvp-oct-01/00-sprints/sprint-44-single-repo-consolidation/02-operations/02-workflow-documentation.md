# Single Repository Workflow Documentation

## Overview

This document describes the development workflow for the consolidated single-repository structure of Claude Projects Framework.

## Repository Structure

```
claude-projects/                    # Single repository root
├── .claude/                        # All framework components
├── projects/                       # All domain projects
├── ops/                            # Operational tools
├── docs/                           # Documentation
└── MANIFEST.md                     # Asset registry
```

## Development Workflow

### 1. Getting Started

```bash
# Clone the single repository
git clone https://github.com/yourusername/claude-projects.git
cd claude-projects

# All components are immediately available
ls -la .claude/
```

### 2. Working with Components

#### Agents
All agents are in `.claude/agents/`:
- Framework agents: `framework-*.md`
- Builder agents: `builder-*.md` or `claude-projects-*.md`
- Domain agents: `{domain}-*.md`

```bash
# List all agents
ls .claude/agents/

# List framework agents only
ls .claude/agents/framework-*

# List domain-specific agents
ls .claude/agents/deep-research-*
```

#### Output Styles
All styles in `.claude/output-styles/`:
```bash
# View available styles
ls .claude/output-styles/

# Use a specific style
# Claude automatically loads from this directory
```

#### Hooks
All hooks in `.claude/hooks/`:
```bash
# View hooks by event type
ls .claude/hooks/pre-*
ls .claude/hooks/post-*
ls .claude/hooks/prompt-*
```

### 3. Creating New Components

#### New Agent
1. Create in `.claude/agents/`
2. Use appropriate prefix:
   - `framework-` for framework agents
   - `builder-` for builder agents
   - `{domain}-` for domain agents
3. Update MANIFEST.md

#### New Output Style
1. Create in `.claude/output-styles/`
2. Follow naming convention: `{domain}-{methodology}.md`
3. Update MANIFEST.md

#### New Hook
1. Create in `.claude/hooks/`
2. Name format: `{event}-{domain}-{purpose}.sh`
3. Make executable: `chmod +x`
4. Update MANIFEST.md

### 4. Project Development

#### Creating a New Domain Project
```bash
# Create project directory
mkdir -p projects/my-new-domain

# Create standard structure
cd projects/my-new-domain
mkdir -p 00-sprints 00-pm 99-research

# Create CLAUDE.md for domain configuration
cat > CLAUDE.md << 'EOF'
# My New Domain

**Version**: 1.0
**Type**: Domain Project
**Framework**: Claude Projects Framework 4.0

## Purpose
[Domain description]

## Structure
[Domain structure]
EOF
```

#### Working in Sprints
```bash
# Always work in sprints
cd projects/my-domain/00-sprints

# Create new sprint
mkdir sprint-{N}-{description}
cd sprint-{N}-{description}

# Standard sprint structure
mkdir 01-architecture 02-operations 99-artifacts
echo '{"phase": "architecture", "status": "active"}' > .ceremony-state.json
```

### 5. Git Workflow

#### Daily Development
```bash
# Single repository means simpler git
git add .
git commit -m "feat: Add new domain capability"
git push origin main
```

#### Feature Branches
```bash
# Create feature branch for domain work
git checkout -b feature/deep-research-enhancement

# Work on domain
cd projects/deep-research/
# ... make changes ...

# Commit and push
git add projects/deep-research/
git commit -m "feat(deep-research): Add new analysis capability"
git push origin feature/deep-research-enhancement
```

### 6. MANIFEST Management

#### Structure
```markdown
# MANIFEST

## Framework Assets
Assets that belong to the core framework.

### Agents
- .claude/agents/framework-*.md

### Styles
- .claude/output-styles/framework-*.md

## Builder Assets
Assets for framework development.

### Agents
- .claude/agents/builder-*.md
- .claude/agents/claude-projects-*.md

## Domain Assets
Domain-specific implementations.

### Deep Research
- projects/deep-research/**
- .claude/agents/deep-research-*.md
```

#### Adding New Assets
1. Create the asset
2. Add entry to appropriate MANIFEST section
3. Include purpose and ownership
4. Commit both together

### 7. Distribution (Future)

When ready to split repositories:

```bash
# Switch to multi-repo mode
./ops/switch-distribution-mode.sh multi-repo

# Configure repositories
# Follow prompts...

# Run distribution
./ops/builder-distribution-engine.sh

# Assets will be distributed according to MANIFEST
```

## Best Practices

### 1. Naming Conventions
- Always use prefixes for components
- Keep names descriptive and consistent
- Follow framework patterns

### 2. Documentation
- Update MANIFEST.md immediately
- Document in sprint artifacts
- Keep domain CLAUDE.md current

### 3. Testing
- Test components in isolation
- Validate with framework tools
- Run domain-specific tests

### 4. Organization
- Keep logical separation despite single repo
- Use directories for organization
- Maintain clean project structure

## Common Tasks

### Finding Components
```bash
# Find all validation-related components
find .claude -name "*validation*" -o -name "*validate*"

# Find domain-specific assets
find . -path "*/deep-research/*"

# Search agent capabilities
grep -r "capability" .claude/agents/
```

### Running Validation
```bash
# Validate framework components
.claude/scripts/framework-asset-validator.sh

# Validate specific domain
.claude/scripts/validate-domain.sh deep-research
```

### Checking Dependencies
```bash
# See what uses a specific agent
grep -r "framework-validator" . --include="*.md"

# Find hook dependencies
grep -r "pre-commit" .claude/hooks/
```

## Troubleshooting

### Issue: Can't find component
- Check correct directory (.claude/*)
- Verify naming convention
- Consult MANIFEST.md

### Issue: Hook not executing
- Check executable permissions
- Verify hook naming pattern
- Check Claude configuration

### Issue: Style not loading
- Ensure in .claude/output-styles/
- Check YAML frontmatter
- Verify style name in Claude

## Migration Notes

This single-repository structure simplifies development by:
1. Eliminating cross-repository complexity
2. Providing immediate access to all components
3. Simplifying git operations
4. Maintaining future flexibility

The distribution engine is preserved but inactive, ready for future activation when multiple repositories are needed.