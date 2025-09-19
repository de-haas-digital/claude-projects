# Installation System Project

## Overview

This is the Installation System domain project, which provides the revolutionary **Installation-as-Testing** methodology for the Claude Projects Framework.

## Purpose

The Installation System transforms software installation from a documentation-dependent process into a self-validating, self-improving user experience that systematically eliminates installation issues.

## Key Principles

### Installation-as-Testing
- Every installation becomes a test that validates itself
- Every user becomes a tester
- Every installation improves the system for future users
- Documentation gaps become impossible

### Self-Configuration Architecture
- Components auto-configure themselves using templates
- Claude Code detects and fixes issues on-the-fly
- Zero manual steps required
- Continuous improvement through usage

## Components

### Commands (at framework root)
- `/install-framework` - Interactive guided installation
- `/install-headless` - Automated CI/CD installation
- `/validate-installation` - Health check and auto-repair

### Agents (at framework root)
- `installation-system-orchestrator` - Coordinates multi-repo installations
- `installation-system-validator` - Validates installation success
- `installation-system-environment-checker` - Checks prerequisites
- `installation-system-gap-detector` - Identifies documentation gaps
- `installation-issue-reporter` - Reports and resolves issues

### Hooks (in this project)
- Pre-installation validation hooks
- Post-installation verification hooks
- Gap detection hooks
- Quality assurance hooks

### Output Style (at framework root)
The `installation-system` output-style at `.claude/output-styles/installation-system.md` provides the specialized workflow for installation operations.

## Project Structure

```
installation-system/
├── 00-pm/                    # Project management
│   ├── charter.md           # Project charter
│   ├── requirements.md      # Requirements documentation
│   └── status.md           # Current status
├── .claude/                 # Domain-specific components
│   ├── hooks/              # Installation hooks
│   ├── commands/           # Additional commands
│   └── settings.json       # Hook configuration
└── CLAUDE.md               # Domain configuration
```

## Usage

### For End Users (Interactive Mode)

1. **Run the installation command**:
   ```
   /install-framework
   ```

2. **Follow the interactive guidance** - the system will:
   - Check your environment
   - Guide you through each step
   - Validate as you go
   - Fix issues automatically

3. **Verify installation**:
   ```
   /validate-installation
   ```

### For Automated Installation (Print Mode)

The installation system can be invoked programmatically using Claude's print mode:

```bash
cd ~/GitHub/claude-projects/projects/installation-system
echo "Validate the Claude Projects Framework installation" | \
  claude -p \
  --allowed-tools "Read Bash Grep Glob Write Task TodoWrite WebFetch WebSearch" \
  --output-format text
```

This enables:
- Single-session installation validation
- No need to restart Claude
- Programmatic integration
- CI/CD automation

Required tools for print mode:
- `Read, Bash, Grep, Glob` - Core validation
- `Write` - Configuration fixes
- `Task, TodoWrite` - Agent coordination
- `WebFetch, WebSearch` - Online resources

### For Framework Developers

This project contains the hooks and configuration that power the installation system. When modifying:

1. **Test changes locally** first
2. **Ensure hooks follow the new format** (Claude Code 2.0)
3. **Validate with the installation-validator agent**
4. **Document any new patterns**

## Architecture

The Installation System uses a two-layer approach:

### Layer 1: Self-Configuration (Preventive)
- Templates with `{{PLACEHOLDERS}}`
- Dynamic path detection
- Auto-configuration on first run

### Layer 2: Claude Code Repair (Reactive)
- Real-time environment reading
- Dynamic configuration generation
- Missing component creation
- Immediate validation

## Integration Points

### MCP Servers
- Validates MCP configuration
- Ensures servers are accessible
- Guides API key setup

### Obsidian Terminal
- Special handling for Terminal plugin
- Auto-generates launcher scripts
- Validates integration

### Git Repositories
- Manages multi-repo installations
- Configures remotes correctly
- Prevents merge conflicts

## Success Metrics

- Zero manual configuration steps
- 100% self-validation coverage
- Continuous improvement from each installation
- No documentation gaps possible

## Contributing

Improvements to the installation system should focus on:
1. Reducing friction for new users
2. Detecting edge cases earlier
3. Improving error messages
4. Enhancing self-configuration capabilities

## Related Documentation

- Framework README: `/Users/stephan/GitHub/claude-projects/README.md`
- MCP Setup: `/Users/stephan/GitHub/claude-projects/MCP-SETUP.md`
- Obsidian Setup: `/Users/stephan/GitHub/claude-projects/OBSIDIAN-SETUP.md`
- Installation Architecture: `.obsidian/plugins/terminal/INSTALLATION-ARCHITECTURE.md`