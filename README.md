# Claude Projects Framework

A powerful framework for organizing and executing domain-specific projects with Claude Code.

## Quick Installation with Claude Code

### 🚀 Quick Start - Copy This Complete Installation Command!

Copy and paste this exact prompt into Claude Code:

```
Please install the Claude Projects Framework for me. Here's what I need you to do:

1. First, install GitHub CLI (gh-cli) if I don't have it already
2. Then use gh-cli to read the READMEs from these repos:
   - https://github.com/claude-projects/framework
   - https://github.com/claude-projects/builder
   - https://github.com/claude-projects/projects
3. After reading the instructions, clone all three repos to ~/GitHub/claude-projects
4. Guide me to the installation system to complete setup

Start by checking for gh-cli and installing it if needed.
```

Claude will handle everything step-by-step! After cloning, Claude automatically validates your installation using headless mode, providing:
- Single-session installation completion (no directory changes needed)
- Real-time validation of every step
- Automatic configuration generation for missing components
- Structured results with clear success/failure indicators
- Graceful fallback to manual mode if needed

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

## Quick Start with Obsidian

The Claude Projects Framework integrates seamlessly with Obsidian, turning your vault into a powerful development environment with direct access to Claude Code and domain-specific workflows.

### One-Command Setup

After framework installation, set up Obsidian Terminal integration:

```bash
cd ~/GitHub/claude-projects
./ops/setup/install-obsidian-terminal.sh
```

**Installation completes in under 3 minutes** and provides:
- ✅ Automatic Terminal plugin installation
- ✅ Hidden files configuration (critical for framework access)
- ✅ Domain selector with output-style auto-loading
- ✅ MCP server setup for enhanced functionality
- ✅ Cross-platform compatibility (macOS, Linux, Windows WSL)

### What You Get

**Interactive Domain Selector**: Open terminal in Obsidian (`Ctrl/Cmd + backtick`) to see:
```
╔════════════════════════════════════════╗
║      PROJECTS with claude code         ║
║         Domain Selector v1.0           ║
╚════════════════════════════════════════╝

Available Domains:
──────────────────
  1) deep-research                [deep-research]
  2) communication                [communication]
  3) my-project                   [my-project]

  Enter) Framework Root
  Q)     Quit

Select domain (1-3):
```

**Automatic Features**:
- **Domain Detection**: All projects with `CLAUDE.md` appear automatically
- **Output-Style Loading**: Each domain loads its configured workflow style
- **Hidden Files Access**: `.claude/`, `.obsidian/`, `.mcp.json` visible in Obsidian
- **Seamless Navigation**: Switch between projects without leaving Obsidian

### Prerequisites

Ensure you have installed:
- **Obsidian** (version 1.0+) - [Download](https://obsidian.md)
- **Claude Code** - `npm install -g @anthropic-ai/claude-code`
- **Node.js** (version 18+)

### Quick Validation

Test your setup:
```bash
/validate-installation --obsidian
```

### Detailed Guide

For comprehensive setup instructions, platform-specific notes, and troubleshooting:
**[Complete Obsidian Terminal Guide](projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-40-obsidian-terminal-complete/99-artifacts/OBSIDIAN-TERMINAL-GUIDE.md)**

### Critical: Hidden Files Requirement

The framework **requires** hidden files to be visible in Obsidian for access to:
- `.claude/` - Framework components (agents, output-styles, commands)
- `.obsidian/` - Obsidian configuration and plugins
- `.mcp.json` - MCP server configuration

The installer automatically configures this, but manual setup is available in the detailed guide.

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

When a user provides the installation prompt above:

1. PREREQUISITE CHECK:
   - Check if gh-cli is installed: `which gh`
   - If not installed, install it:
     * macOS: `brew install gh`
     * Linux: Use appropriate package manager
     * Windows: `winget install GitHub.cli`
   - Verify installation: `gh --version`

2. READ REPOSITORY INFORMATION:
   - Use gh to read READMEs before cloning:
   - `gh repo view claude-projects/framework --json readme`
   - `gh repo view claude-projects/builder --json readme`
   - `gh repo view claude-projects/projects --json readme`
   - Parse and understand installation requirements

3. CLONE REPOSITORIES:
   - Create directory: `mkdir -p ~/GitHub/claude-projects`
   - Clone framework: `git clone https://github.com/claude-projects/framework ~/GitHub/claude-projects`
   - Clone builder: `git clone https://github.com/claude-projects/builder ~/GitHub/claude-projects/builder-tmp && cp -r ~/GitHub/claude-projects/builder-tmp/* ~/GitHub/claude-projects/ && rm -rf ~/GitHub/claude-projects/builder-tmp`
   - Clone projects: Similar merge process

4. VALIDATE WITH PRINT MODE:
   - After cloning, validate using Claude's print mode:
   ```python
   import subprocess
   import os

   print("🔍 Validating your installation...")

   # Change to installation-system directory
   os.chdir(os.path.expanduser("~/GitHub/claude-projects/projects/installation-system"))

   # Run validation with all required tools
   cmd = [
       'claude', '-p',
       '--allowed-tools', 'Read Bash Grep Glob Write Task TodoWrite WebFetch WebSearch',
       '--output-format', 'text'
   ]

   prompt = "Validate the Claude Projects Framework installation at ~/GitHub/claude-projects. Check all components, test functionality, and provide a comprehensive report with structured output."

   try:
       result = subprocess.run(cmd, input=prompt, capture_output=True,
                             text=True, timeout=300)
       print(result.stdout)

       # Parse JSON result for detailed status
       if "JSON_RESULT:" in result.stdout:
           import json
           json_start = result.stdout.find("JSON_RESULT:") + 12
           json_text = result.stdout[json_start:].strip()
           try:
               status_data = json.loads(json_text)
               if status_data.get("status") == "success":
                   print("🎉 Installation validated successfully!")
                   print("Your Claude Projects Framework is ready to use!")
               elif status_data.get("status") == "partial":
                   print("⚠️ Installation completed with minor configuration needed.")
                   print("Run: cd ~/GitHub/claude-projects/projects/installation-system && claude")
               else:
                   print("❌ Installation requires manual configuration.")
                   print("Run: cd ~/GitHub/claude-projects/projects/installation-system && claude")
           except json.JSONDecodeError:
               print("✅ Installation appears successful - validation completed.")
       elif "✅" in result.stdout and ("ready" in result.stdout.lower() or "success" in result.stdout.lower()):
           print("✅ Installation validated successfully!")
       else:
           print("⚠️ Some components need configuration.")
           print("Please run: cd ~/GitHub/claude-projects/projects/installation-system && claude")
   except subprocess.TimeoutExpired:
       print("⏱️ Validation taking longer than expected (this is normal for first-time setup).")
       print("To complete: cd ~/GitHub/claude-projects/projects/installation-system && claude")
   ```

5. KEY BEHAVIORS:
   - Explain each step as you do it
   - Handle errors gracefully
   - Don't assume user knowledge
   - Be encouraging and helpful

ALTERNATIVE METHOD - If user wants manual installation:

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