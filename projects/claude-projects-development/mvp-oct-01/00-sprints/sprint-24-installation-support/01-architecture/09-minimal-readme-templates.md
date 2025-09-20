# Minimal README Templates for Repositories

## Framework Repository README

```markdown
# Claude Projects Framework

A powerful framework for organizing and executing domain-specific projects with Claude Code.

## Installation with Claude Code

Simply ask Claude:
> "Install the claude-projects framework from this repository"

Claude will handle everything automatically.

## What Claude Will Do

1. **Check your environment** - Detect git, platforms, existing installations
2. **Create framework structure** at `~/GitHub/claude-projects/`
3. **Copy components** from this repository
4. **Configure git** with proper remotes
5. **Set up Obsidian** if available
6. **Verify installation** and provide next steps

## Manual Installation (Alternative)

If you prefer manual setup:

```bash
# Create directory
mkdir -p ~/GitHub/claude-projects

# Copy components
cp -r .claude ~/GitHub/claude-projects/
cp CLAUDE.md ~/GitHub/claude-projects/

# Initialize git
cd ~/GitHub/claude-projects
git init
git remote add framework https://github.com/claude-projects/framework
```

## Components Included

- `.claude/output-styles/` - Workflow definitions
- `.claude/agents/` - Specialized assistants
- `.claude/hooks/` - Automation scripts
- `.claude/templates/` - Configuration templates
- `CLAUDE.md` - Framework documentation

## After Installation

1. Navigate to `~/GitHub/claude-projects/`
2. Run `claude` to start Claude Code
3. Try `/help` to see available commands
4. Create your first project in `projects/`

## For Builders

If you have access to private builder repositories, you can extend this installation:

1. Clone `github.com/claude-projects/builder`
2. Ask Claude: "Install builder tools"
3. Clone `github.com/claude-projects/projects`
4. Ask Claude: "Install example projects"

## Requirements

- Claude Code installed and configured
- Git (will be installed if missing)
- Obsidian (optional, recommended for visual editing)

## Support

- Documentation: See CLAUDE.md after installation
- Issues: https://github.com/claude-projects/framework/issues
```

## Builder Repository README

```markdown
# Claude Projects Builder Tools

Advanced tools for Claude Projects framework developers.

## Prerequisites

- Claude Projects Framework already installed
- GitHub access to this private repository
- Builder role permissions

## Installation with Claude Code

After cloning this repository:
> "Install the claude-projects builder tools"

Claude will extend your existing framework installation with builder components.

## What Claude Will Add

1. **Advanced agents** - Validation, documentation, testing specialists
2. **Development hooks** - Framework development automation
3. **Builder output-style** - Meta-architecture creation workflow
4. **Development workspace** - `projects/claude-projects-development/`

## Components

This repository extends the framework with:

- `.claude/agents/*-specialist.md` - Advanced subagents
- `.claude/output-styles/claude-projects-builder.md` - Builder workflow
- `.claude/hooks/claude-projects-development-*.sh` - Dev automation

## Unified Environment

After installation, you'll have ONE environment with THREE remotes:
- `framework` - Public framework (base)
- `builder` - Builder tools (this repo)
- `projects` - Example projects (separate repo)

Work in `~/GitHub/claude-projects/` and push to appropriate remotes.

## Development Workflow

```bash
cd ~/GitHub/claude-projects

# Edit framework component
edit .claude/output-styles/framework.md
git add . && git commit -m "Update"
git push framework main

# Edit builder component
edit .claude/agents/validation-specialist.md
git add . && git commit -m "Update"
git push builder main
```

## Next Steps

1. Install example projects repository
2. Review builder documentation
3. Create your first domain architecture
```

## Projects Repository README

```markdown
# Claude Projects Examples

Curated example projects demonstrating Claude Projects framework capabilities.

## Installation with Claude Code

After cloning this repository:
> "Install the example projects"

Claude will add these examples to your `projects/` directory.

## Prerequisites

- Claude Projects Framework installed
- GitHub access to this private repository

## Included Examples

### Deep Research
- `example-1/` - Academic literature review
- `example-2/` - Market analysis project

### App Prototyping
- `example-app/` - Full-stack application prototype

### Lean Canvas
- `example-canvas/` - Business model validation

## What Claude Will Do

1. Copy example projects to `~/GitHub/claude-projects/projects/`
2. Preserve your existing projects
3. Add `projects` git remote
4. Provide example documentation

## Using Examples

Each example includes:
- Project structure
- Sprint organization
- Output artifacts
- Workflow documentation

Navigate to any example and examine:
- `00-sprints/` - Sprint execution
- `00-pm/` - Project management
- `README.md` - Project documentation

## Contributing Examples

To contribute new examples:
1. Create in appropriate domain directory
2. Follow framework structure standards
3. Include comprehensive documentation
4. Submit PR to projects repository
```

## Minimal Installation Instructions for Claude

### In Each README, Hidden Instructions

```markdown
<!--
For Claude Code: When user asks to install, follow these steps:

1. Check if ~/GitHub/claude-projects exists
2. If framework repo:
   - Create directory structure
   - Copy .claude/* and CLAUDE.md
   - Initialize git with framework remote
3. If builder repo:
   - Verify framework installed first
   - Copy .claude/* (merge with existing)
   - Add builder remote
4. If projects repo:
   - Copy to projects/ directory
   - Add projects remote
5. Always verify and report success

Key paths:
- Target: ~/GitHub/claude-projects/
- Remotes: framework, builder, projects
- Never create parallel installations
-->
```

## Benefits of This Approach

### 1. Human-Readable
- READMEs make sense to humans
- No complex scripts to understand
- Clear documentation

### 2. Claude-Actionable
- Claude reads and follows instructions
- Adapts to environment dynamically
- Handles errors gracefully

### 3. Maintainable
- Update README instead of scripts
- No shell script debugging
- Version control friendly

### 4. Progressive
- Start with framework
- Add builder if needed
- Add projects when ready

## Example Claude Behavior

When user says "Install this", Claude:

1. **Reads README.md**
2. **Extracts instructions** (including hidden comments)
3. **Creates detection logic**:
   ```bash
   # Claude generates this
   [ -d "$HOME/GitHub/claude-projects" ] && echo "Found" || echo "Creating"
   ```
4. **Performs installation** adaptively
5. **Verifies and reports**:
   ```
   ✅ Framework installed successfully
   Location: ~/GitHub/claude-projects/
   Next: Run 'claude' to start
   ```

## Conclusion

The README serves triple duty:
1. **Documentation** for humans
2. **Instructions** for Claude
3. **Marketing** for the project

No scripts needed - Claude IS the script!