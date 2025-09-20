# Comprehensive Installation Plan

## Executive Summary

Enable Claude Code to install the claude-projects framework from GitHub repositories, automating the setup of all required infrastructure components including Obsidian and its plugins.

## Installation Scenarios

### Scenario 1: New User - Framework Installation

**User Profile**: Developer wanting to use claude-projects
**Repository**: `https://github.com/claude-projects/framework` (public)

**Steps**:
1. Clone framework repository
2. Ask Claude: "Install claude-projects framework"
3. Claude executes installation automatically
4. User has working claude-projects setup

### Scenario 2: Builder - Extended Installation

**User Profile**: Framework developer/contributor
**Repositories**:
- `https://github.com/claude-projects/builder` (private)
- `https://github.com/claude-projects/projects` (private)

**Steps**:
1. Install framework first (Scenario 1)
2. Clone builder repository (requires auth)
3. Ask Claude: "Install claude-projects builder tools"
4. Clone projects repository (requires auth)
5. Ask Claude: "Install example projects"
6. Builder has complete unified environment

### Key Point: One Environment, Three Sources

All three repositories contribute to a SINGLE `~/GitHub/claude-projects/` directory:
- Framework provides the base
- Builder extends with advanced tools
- Projects adds curated examples

This is NOT three separate installations, but one unified environment!

## Implementation Roadmap

### Stage 1: Core Installation Scripts

**Location**: `framework/` repository

```
framework/
├── README.md                       # Installation instructions
├── install.sh                      # Master installer
└── .claude/
    └── install/
        ├── detect.sh              # Environment detection
        ├── prerequisites.sh       # Dependency installation
        ├── bootstrap.sh           # Framework deployment
        ├── obsidian-setup.sh      # Obsidian configuration
        └── verify.sh              # Installation verification
```

### Stage 2: Builder Extension Scripts

**Location**: `builder/` repository

```
builder/
├── README.md                       # Builder instructions
├── install-builder.sh              # Builder installer
└── .claude/
    └── install/
        ├── auth-check.sh          # GitHub authentication
        ├── builder-deploy.sh      # Builder components
        └── builder-verify.sh      # Builder verification
```

### Stage 3: Projects Repository Scripts

**Location**: `projects/` repository

```
projects/
├── README.md                       # Projects catalog
├── install-projects.sh             # Projects installer
├── deep-research/                  # Example projects
│   ├── example-1/
│   └── example-2/
├── app-prototyping/
│   └── example-app/
└── lean-canvas/
    └── example-canvas/
```

## Detailed Installation Flow

### 1. Initial User Action

```bash
# User clones repository
git clone https://github.com/claude-projects/framework
cd framework

# User asks Claude
claude
> "Install the claude-projects framework from this repository"
```

### 2. Claude's Automated Response

```bash
# Claude reads README.md and detects install.sh
# Claude executes:
chmod +x install.sh
./install.sh

# Installation begins with detection phase
```

### 3. Detection Phase Output

```
🔍 Claude Projects Infrastructure Detection
===========================================
Platform: macos
Package Manager: brew
✅ Claude Code version: 0.9.1
✅ Git version: 2.39.0
❌ Obsidian not found
ℹ️ Recommended: Obsidian for visual editing
Install Obsidian? (y/n): y

🔍 Checking Consultant Framework Support
===========================================
⚠️ Python 3.8 found (3.9+ recommended)
❌ Missing: pandas, openpyxl, xlsxwriter, python-pptx
❌ MCP Claude API not configured
Install Office consultant support? (y/n): y
```

### 4. Installation Phase

```
🚀 Installing Claude Projects Framework
📦 Creating directory structure...
✅ Created: /Users/username/GitHub/claude-projects
📦 Deploying framework components...
✅ Copied: CLAUDE.md
✅ Created: .claude/ structure
🔧 Initializing git repository...
✅ Git repository initialized
✅ Remote 'framework' added
```

### 5. Obsidian Setup Phase

```
🎯 Setting up Obsidian vault
📦 Installing Terminal plugin...
  ✅ Plugin installed: terminal
📦 Installing Show Hidden Files plugin...
  ✅ Plugin installed: show-hidden-files
✅ Terminal plugin configured for Claude Code
✅ Community plugins registered
✅ Workspace configured
✅ Obsidian settings configured
✅ Initial notes created
📂 Opening vault in Obsidian...
```

### 6. Verification Phase

```
🔍 Verifying installation...
✅ Directory structure verified
✅ Claude Code integration confirmed
✅ Git repository configured
✅ Obsidian vault ready
✅ Plugin: terminal
✅ Plugin: show-hidden-files
✅ Terminal configured for Claude Code

✅ Installation verified successfully

🎉 Claude Projects Framework installed!
📝 Next steps:
   1. Open Obsidian and select the vault
   2. Use Terminal plugin to run Claude
   3. Explore .claude/ directory
   4. Create your first project
```

## Component Checklist

### Essential Components (Framework)

- [ ] Directory structure creation
- [ ] CLAUDE.md deployment
- [ ] Basic .claude/ structure
- [ ] Git repository initialization
- [ ] Framework remote configuration
- [ ] Initial settings.json
- [ ] Framework output-style

### Infrastructure Components

- [ ] Claude Code detection
- [ ] Git installation check
- [ ] Obsidian installation
- [ ] Terminal plugin setup
- [ ] Show Hidden Files plugin
- [ ] Vault configuration
- [ ] Workspace layout

### Consultant Framework Components (Optional)

- [ ] Python 3.9+ installation check
- [ ] Python packages (pandas, openpyxl, xlsxwriter, python-pptx)
- [ ] MCP Claude API server setup
- [ ] Claude API key configuration
- [ ] Office template directories
- [ ] Virtual environment setup
- [ ] .mcp.json configuration

### Builder Components (Private Repos)

- [ ] GitHub CLI authentication
- [ ] Private repository access verification
- [ ] Builder output-styles deployment
- [ ] Specialized agents installation
- [ ] Development hooks setup
- [ ] Builder remote configuration
- [ ] Projects remote configuration

### Example Projects Components

- [ ] Deep-research examples
- [ ] App-prototyping examples
- [ ] Lean-canvas examples
- [ ] Projects remote setup
- [ ] Example documentation

## Error Recovery Strategies

### Pre-Installation Failures

| Error | Recovery |
|-------|----------|
| Claude Code not installed | Direct to claude.ai/download |
| Git not available | Install via package manager |
| No internet connection | Provide offline installation |

### During Installation Failures

| Error | Recovery |
|-------|----------|
| Permission denied | Request chmod +x |
| Directory exists | Offer upgrade path |
| Download fails | Retry with fallback URLs |
| Plugin installation fails | Manual installation guide |

### Post-Installation Issues

| Error | Recovery |
|-------|----------|
| Verification fails | Run diagnostic script |
| Obsidian won't open | Manual vault add instructions |
| Plugins not working | Reinstall plugins |

## Success Metrics

### Installation Success
- Time to complete: < 5 minutes
- User interactions: < 3 prompts
- Error rate: < 5%

### Component Success
- All directories created: 100%
- Plugins installed: 100%
- Verification passes: 100%

### User Experience Success
- Claude Code works immediately
- Obsidian opens with vault
- Terminal shows Claude prompt

## Security Considerations

### Public Repository
- No credentials stored
- No sensitive paths
- Safe default configurations
- User consent for system changes

### Private Repository
- GitHub authentication required
- SSH key verification
- Access control checks
- Secure token handling

### Installation Scripts
- No sudo without consent
- Validate all inputs
- Sandbox downloads
- Checksum verification

## Testing Strategy

### Unit Tests
- Each script function tested
- Platform-specific paths
- Error conditions
- Recovery mechanisms

### Integration Tests
- Full installation flow
- Component interactions
- Plugin functionality
- Claude Code integration

### User Acceptance Tests
- Fresh system installation
- Upgrade from existing
- Builder tool addition
- Cross-platform validation

## Documentation Requirements

### README.md (Framework)
```markdown
# Claude Projects Framework

## Quick Install with Claude Code

1. Clone this repository
2. Ask Claude: "Install claude-projects framework"
3. Follow the prompts

Claude will automatically:
- Set up directory structure
- Configure Obsidian
- Install required plugins
- Verify everything works
```

### README.md (Builder)
```markdown
# Claude Projects Builder Tools

## Prerequisites
- Framework already installed
- GitHub organization access

## Installation
1. Clone this repository (requires auth)
2. Ask Claude: "Install builder tools"
3. Claude adds advanced components
```

## Phase 1 Deliverables

1. **Architecture Documents** ✅
   - Installation workflow design
   - Repository integration design
   - Infrastructure detection design
   - Obsidian automation design
   - Comprehensive installation plan

2. **Key Decisions**
   - Two-repository model (public/private)
   - README-driven installation
   - Claude Code as orchestrator
   - Automated Obsidian setup
   - Progressive enhancement approach

3. **Next Phase Requirements**
   - Implement installation scripts
   - Create repository structure
   - Test on multiple platforms
   - Document user guides