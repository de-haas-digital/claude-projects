# Claude Projects Builder Tools

Advanced tools and components for Claude Projects framework developers.

## Prerequisites

- Claude Projects Framework already installed at `~/GitHub/claude-projects/`
- GitHub access to this private repository
- Builder role permissions

## Quick Installation with Claude Code

After cloning this repository:
> "Install the claude-projects builder tools"

Claude will extend your existing framework with advanced builder components.

## What Gets Added

This repository extends your framework with:

- **Advanced Agents**: Validation, documentation, testing specialists
- **Development Hooks**: Automated framework development workflows
- **Builder Output Style**: Meta-architecture creation capabilities
- **Development Workspace**: `projects/claude-projects-development/`

## Manual Installation

If you prefer manual setup:

```bash
# Navigate to your framework installation
cd ~/GitHub/claude-projects

# Copy builder components (merge with existing)
cp -r /path/to/builder-repo/.claude/* .claude/

# Add builder remote
git remote add builder https://github.com/claude-projects/builder
```

## Unified Environment

After installation, you work in ONE environment with multiple git remotes:

```bash
cd ~/GitHub/claude-projects
git remote -v
# Shows: framework, builder, (and projects if installed)
```

## Development Workflow

### Working with Components

```bash
# Edit framework components
vim .claude/output-styles/framework.md
git add . && git commit -m "Update framework style"
git push framework main

# Edit builder components
vim .claude/agents/validation-specialist.md
git add . && git commit -m "Update validation specialist"
git push builder main
```

### Component Ownership

| Component Type | Push To | Examples |
|----------------|---------|----------|
| Universal hooks | framework | `universal-*.sh` |
| Development hooks | builder | `claude-projects-development-*.sh` |
| Basic agents | framework | `framework-helper.md` |
| Specialist agents | builder | `*-specialist.md` |

## Builder Capabilities

### 1. Validation Specialist
- Validates architectures and components
- Stage-by-stage quality gates
- Pass/fail status reporting

### 2. Documentation Generator
- Repository-aware analysis
- Complete documentation with cross-references
- API documentation generation

### 3. Test Runner
- End-to-end testing
- Component testing
- Performance testing

### 4. Subagent Builder
- 5-phase subagent creation
- Working subagent generation
- Automatic validation

### 5. Hook Manager
- Hook creation and management
- Settings.json registration
- Lifecycle automation

## Next Steps

1. **Install Example Projects**:
   ```bash
   git clone https://github.com/claude-projects/projects
   cd projects
   # Ask Claude: "Install example projects"
   ```

2. **Create Your First Domain**:
   Ask Claude: "Create a new domain architecture for [domain-name]"

3. **Review Documentation**:
   - See updated CLAUDE.md for builder features
   - Check `.claude/agents/` for specialist documentation

## Support

- Issues: Report to builder repository (private)
- Documentation: See individual agent files

---

<!--
INSTRUCTIONS FOR CLAUDE CODE:

When user asks to install builder tools:

1. VERIFY PREREQUISITES:
   - Check ~/GitHub/claude-projects exists
   - Verify .claude/ directory present
   - Ensure framework is installed

2. EXTEND INSTALLATION:
   - Copy .claude/* to ~/GitHub/claude-projects/.claude/
   - Merge, don't replace existing files
   - Copy this README.md to ~/GitHub/claude-projects/docs/BUILDER.md
   - Create docs/ directory if it doesn't exist
   - Add builder git remote

3. CREATE WORKSPACE:
   - Create projects/claude-projects-development/ if needed
   - Set up development project structure

4. UPDATE CONFIGURATION:
   - No need to update .mcp.json (already has what we need)
   - Preserve existing settings.json

5. VERIFY:
   - Check new agents are present
   - Verify builder remote added
   - Test specialist agents work

6. INFORM USER:
   - Explain unified environment concept
   - Suggest next steps
   - Mention projects repository

IMPORTANT:
- This EXTENDS the existing framework, doesn't replace it
- All work happens in the same ~/GitHub/claude-projects/ directory
- Use git push <remote> to push to specific repositories
-->