# Claude Projects Framework

A powerful framework for organizing and executing domain-specific projects with Claude Code.

## Quick Installation with Claude Code

### 🚀 NEW: Revolutionary Self-Improving Installation System

Use our next-generation Installation-as-Testing system that makes installation issues impossible:

```
/install-framework
```

This revolutionary command:
- **Guides you through a flawless installation** with real-time validation
- **Detects and fixes issues automatically** as they occur
- **Improves itself with every installation** for future users
- **Makes documentation gaps impossible** through continuous improvement

### Alternative Installation Methods

For traditional installation, ask Claude:
> "Install the claude-projects framework from this repository"

Claude will handle everything automatically, including:
- Environment detection
- Directory structure creation
- Component deployment
- Git configuration
- Obsidian Terminal plugin setup (REQUIRED for full experience)

## What Gets Installed

The framework creates a unified workspace at `~/GitHub/claude-projects/` containing:

- **`.claude/`** - Framework components (output-styles, agents, hooks, commands)
- **`projects/`** - Your domain-specific projects
- **`ops/`** - Operational and maintenance tools
- **`CLAUDE.md`** - Framework documentation and configuration

## Manual Installation

If you prefer manual setup:

```bash
# Create directory structure
mkdir -p ~/GitHub/claude-projects/{projects,ops,.claude}

# Copy framework components
cp -r .claude/* ~/GitHub/claude-projects/.claude/
cp CLAUDE.md ~/GitHub/claude-projects/

# Initialize git repository
cd ~/GitHub/claude-projects
git init
git remote add framework https://github.com/claude-projects/framework
```

## Obsidian Terminal Integration (Critical)

The Obsidian Terminal plugin is **REQUIRED** for the full claude-projects experience.

### Quick Setup
After framework installation, run:
```
/validate-installation --obsidian
```

This will:
- Check if Obsidian Terminal plugin is installed
- Verify configuration and integration
- Provide specific fixes for any issues
- Guide you through setup if needed

### Manual Setup
For detailed instructions, see:
**[Obsidian Terminal Setup Guide](projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/99-artifacts/obsidian-terminal-setup.md)**

## After Installation

1. Navigate to your installation:
   ```bash
   cd ~/GitHub/claude-projects
   ```

2. Verify installation health:
   ```
   /validate-installation
   ```

3. Start Claude Code:
   ```bash
   claude
   ```

4. Explore available commands:
   ```
   /help
   ```

5. Create your first project:
   ```bash
   mkdir projects/my-first-project
   ```

## Extended Components

The framework can be extended with additional repositories that merge into the same unified environment:

### Builder Tools (Private Repository)
Advanced development tools for framework builders.
- **Documentation**: See `BUILDER.md` after installation
- **Installation**:
  ```bash
  git clone https://github.com/claude-projects/builder
  cd builder
  # Ask Claude: "Install builder tools from this repository"
  ```
- **What's Added**: Specialized agents, builder output-style, development hooks

### Example Projects (Public Repository)
Curated examples demonstrating framework capabilities.
- **Documentation**: See `PROJECTS.md` after installation
- **Installation**:
  ```bash
  git clone https://github.com/claude-projects/projects
  cd projects
  # Ask Claude: "Install example projects from this repository"
  ```
- **What's Added**: Domain-specific project templates and examples

## Extended Documentation

After merging additional repositories, these documentation files become available:
- **[README_BUILDER.md](./README_BUILDER.md)** - Builder tools documentation (after installing builder)
- **[README_PROJECTS.md](./README_PROJECTS.md)** - Example projects documentation (after installing projects)

### No More README Conflicts!
Each repository uses uniquely named README files:
- **Framework**: `README.md` (this file)
- **Builder**: `README_BUILDER.md`
- **Projects**: `README_PROJECTS.md`

All repositories now merge cleanly without any conflicts.

## System Requirements

- **Required**: Claude Code (latest version)
- **Required**: Git
- **Required**: Node.js (for MCP servers via npx)
- **Required**: Obsidian with Terminal plugin (for full framework experience)
- **Optional**: Python 3.9+ (for advanced data processing)
- **Optional**: Claude API key (for Excel/PowerPoint generation)

## Framework Features

- **Output Styles**: Domain-specific workflows and methodologies
- **Subagents**: Specialized AI assistants for specific tasks
- **Hooks**: Automation scripts for methodology enforcement
- **Commands**: Custom slash commands for common operations
- **MCP Servers**: Pre-configured integrations (web search, Claude API, filesystem)
- **Project Structure**: Organized sprint-based development

## Support & Documentation

- **Documentation**: See `CLAUDE.md` after installation
- **Issues**: [GitHub Issues](https://github.com/claude-projects/framework/issues)
- **Contributing**: See CONTRIBUTING.md

## License

MIT License - See LICENSE file for details

---

<!--
INSTRUCTIONS FOR CLAUDE CODE:

IMPORTANT: The framework now includes a revolutionary self-improving installation system.
Users should be directed to use the /install-framework command for the best experience.

When a user asks to install this framework:

PREFERRED METHOD - Direct them to use:
/install-framework

This activates the Installation-as-Testing system that:
- Provides guided installation with real-time validation
- Detects and resolves issues automatically
- Improves the system for future users
- Makes documentation gaps impossible

ALTERNATIVE METHOD - If /install-framework is not available, follow these steps:

1. DETECTION PHASE:
   - Check if ~/GitHub/claude-projects exists
   - Verify git is installed
   - Check for Obsidian (REQUIRED - alert user if missing)
   - Detect OS platform
   - Use environment-checker agent if available

2. INSTALLATION PHASE:
   - Create directory: ~/GitHub/claude-projects
   - Create subdirectories: projects/, ops/, .claude/, docs/
   - Copy all contents of .claude/ from this repo
   - Copy CLAUDE.md to root
   - Copy README.md to root (this becomes the main README)
   - Copy .mcp.json to root (IMPORTANT: MCP configuration)
   - Copy MCP-SETUP.md to root (MCP documentation)
   - Initialize git repository
   - Add remote: git remote add framework https://github.com/claude-projects/framework

3. CONFIGURATION PHASE:
   - Configure Obsidian as vault (REQUIRED)
   - Install and configure Terminal plugin (CRITICAL - see OBSIDIAN TERMINAL section)
   - Create initial .claude/settings.json if needed
   - Set up .gitignore
   - Use installation-validator agent if available

4. VERIFICATION PHASE:
   - Run /validate-installation if available
   - Verify directory structure
   - Check git remote configuration
   - Test Claude Code can access .claude/
   - Verify Obsidian Terminal integration
   - Report success or issues

5. NEXT STEPS:
   - Tell user installation location
   - CRITICAL: Direct user to run /validate-installation for health check
   - IMPORTANT: Tell user to restart Claude Code for MCP servers to load
   - Ensure Obsidian Terminal plugin is configured and working
   - Suggest reading MCP-SETUP.md for API configuration
   - Mention builder repos if appropriate

IMPORTANT:
- This creates ONE unified environment, not multiple
- Other repos (builder, projects) extend this same environment
- Never create parallel installations

OBSIDIAN TERMINAL PLUGIN SETUP:

If the user wants to use Obsidian Terminal plugin with Claude Projects:

1. Check if .obsidian/plugins/terminal directory exists
2. Create launcher script at .obsidian/plugins/terminal/claude-terminal-launcher.sh:
   ```bash
   #!/bin/bash
   SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
   CLAUDE_TERMINAL="$SCRIPT_DIR/claude-terminal"
   if [ ! -x "$CLAUDE_TERMINAL" ]; then
       chmod +x "$CLAUDE_TERMINAL"
   fi
   export CLAUDE_ROOT="$HOME/GitHub/claude-projects"
   export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
   exec "$CLAUDE_TERMINAL" "$@"
   ```
3. Make launcher executable: chmod +x .obsidian/plugins/terminal/claude-terminal-launcher.sh
4. Update .obsidian/plugins/terminal/data.json to use launcher:
   - Set "executable" to launcher path
   - Set "type" to "custom" (not "invalid")
   - Set "cwd" to claude-projects root
5. Ensure main claude-terminal script exists and is executable
6. Tell user to restart Obsidian after configuration

Common Terminal plugin issues:
- FileNotFoundError: Usually means launcher script is missing or not executable
- Python errors: Ensure PATH includes Python installation
- "No such file": Check that all referenced scripts exist and have execute permissions
-->