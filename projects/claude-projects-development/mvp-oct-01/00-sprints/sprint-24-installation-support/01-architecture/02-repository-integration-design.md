# Repository Integration Design

## Three-Repository Model → Single Environment

### Overview
Three separate GitHub repositories merge into ONE unified local environment at `~/GitHub/claude-projects/`:

1. **framework** (public) - Core framework for all users
2. **builder** (private) - Builder tools and components
3. **projects** (private) - Curated example projects

All three repositories contribute to a SINGLE claude-projects installation, NOT three parallel environments.

### 1. Public Repository: `claude-projects/framework`

**Purpose**: Universal framework for all Claude Code users

**Contents**:
```
framework/
├── README.md                    # Installation guide for users
├── install.sh                   # Public installation script
├── CLAUDE.md                    # Framework documentation
├── .claude/
│   ├── install/                 # Installation components
│   │   ├── bootstrap-user.sh   # User setup
│   │   ├── detect.sh           # Environment detection
│   │   └── verify.sh           # Verification
│   ├── templates/              # User templates
│   │   ├── CLAUDE.md           # Basic CLAUDE.md
│   │   ├── settings.json       # Default settings
│   │   └── framework.md        # Framework output-style
│   ├── output-styles/          # Public styles
│   │   └── framework.md        # Base framework style
│   ├── agents/                 # Public agents
│   │   └── framework-helper.md # Basic helper
│   └── hooks/                  # Public hooks
│       └── universal-*.sh      # Universal hooks
```

**Installation Command**:
```bash
# Users run this:
git clone https://github.com/claude-projects/framework
cd framework
# Then ask Claude: "Install claude-projects framework"
```

### 2. Private Repository: `claude-projects/builder`

**Purpose**: Advanced tools for framework builders

**Contents**:
```
builder/
├── README.md                    # Builder onboarding
├── install-builder.sh           # Builder installation
├── .claude/
│   ├── install/
│   │   ├── bootstrap-builder.sh # Builder setup
│   │   ├── auth-check.sh       # GitHub auth verification
│   │   └── deploy-builder.sh   # Deploy builder tools
│   ├── output-styles/
│   │   ├── claude-projects-builder.md  # Builder style
│   │   └── subagent-builder.md        # Agent builder
│   ├── agents/
│   │   ├── validation-specialist.md
│   │   ├── documentation-generator.md
│   │   ├── hook-manager.md
│   │   └── test-runner.md
│   └── hooks/
│       └── claude-projects-development-*.sh
```

**Installation Command**:
```bash
# Builders run this (requires GitHub auth):
git clone https://github.com/claude-projects/builder
cd builder
# Then ask Claude: "Install claude-projects builder tools"
```

### 3. Private Repository: `claude-projects/projects`

**Purpose**: Curated example projects for builders

**Contents**:
```
projects/
├── README.md                    # Project catalog
├── install-projects.sh          # Project installer
├── deep-research/               # Example research project
│   ├── example-1/
│   └── example-2/
├── app-prototyping/            # Example app project
│   └── example-app/
└── lean-canvas/                # Example canvas project
    └── example-canvas/
```

**Installation Command**:
```bash
# Builders run this (requires GitHub auth):
git clone https://github.com/claude-projects/projects
cd projects
# Then ask Claude: "Install example projects"
```

## Unified Environment Mapping

### How Three Repos → One Environment

The key insight: All three repositories deploy their contents into a SINGLE `~/GitHub/claude-projects/` directory:

```
# THREE GITHUB REPOS:
github.com/claude-projects/framework  → Deploys to → ~/GitHub/claude-projects/
github.com/claude-projects/builder    → Deploys to → ~/GitHub/claude-projects/
github.com/claude-projects/projects   → Deploys to → ~/GitHub/claude-projects/projects/

# RESULT: ONE LOCAL ENVIRONMENT:
~/GitHub/claude-projects/
├── CLAUDE.md                    # From framework repo
├── .claude/                     # Merged from all repos
│   ├── agents/                  # Framework + Builder agents
│   ├── hooks/                   # Framework + Builder hooks
│   ├── output-styles/           # Framework + Builder styles
│   └── commands/                # Framework + Builder commands
├── projects/                    # From projects repo
│   ├── deep-research/           # Example projects
│   ├── app-prototyping/         # Example projects
│   └── claude-projects-development/  # Builder workspace
└── ops/                         # Operational tools
```

### Installation Order & Merging

```mermaid
graph LR
    A[Framework Repo] -->|Base Install| D[~/GitHub/claude-projects]
    B[Builder Repo] -->|Extends| D
    C[Projects Repo] -->|Adds Examples| D
    D -->|Single Environment| E[Claude Code Uses This]
```

### Merge Strategy

| Component | Framework | Builder | Projects | Result |
|-----------|-----------|---------|----------|--------|
| CLAUDE.md | ✅ Creates | 🔄 Updates | - | Single file |
| .claude/agents/ | ✅ Basic | ➕ Advanced | - | Merged directory |
| .claude/hooks/ | ✅ Universal | ➕ Development | - | Merged directory |
| .claude/output-styles/ | ✅ Framework | ➕ Builder | - | Merged directory |
| projects/ | ✅ Creates dir | - | ➕ Examples | Populated directory |

## Installation Orchestration

### Step 1: Framework Installation (All Users)

```bash
#!/bin/bash
# framework/install.sh

install_framework() {
    echo "🚀 Installing Claude Projects Framework"

    # 1. Create base structure
    BASE_DIR="$HOME/GitHub/claude-projects"
    mkdir -p "$BASE_DIR"/{projects,ops,.claude}

    # 2. Deploy framework components
    cp -r .claude/* "$BASE_DIR/.claude/"
    cp CLAUDE.md "$BASE_DIR/"

    # 3. Initialize git repository
    cd "$BASE_DIR"
    git init
    git remote add origin https://github.com/claude-projects/framework

    # 4. Setup Obsidian vault
    setup_obsidian_vault "$BASE_DIR"

    echo "✅ Framework installation complete"
}
```

### Step 2: Builder Extension (Authorized Users)

```bash
#!/bin/bash
# builder/install-builder.sh

install_builder() {
    echo "🔨 Installing Claude Projects Builder Tools"

    # 1. Verify GitHub authentication
    if ! gh auth status &>/dev/null; then
        echo "❌ GitHub CLI authentication required"
        echo "Run: gh auth login"
        exit 1
    fi

    # 2. Check builder access
    if ! gh repo view claude-projects/builder &>/dev/null; then
        echo "❌ No access to private builder repository"
        exit 1
    fi

    # 3. Extend existing framework
    BASE_DIR="$HOME/GitHub/claude-projects"
    if [ ! -d "$BASE_DIR/.claude" ]; then
        echo "❌ Framework not installed. Run framework installation first."
        exit 1
    fi

    # 4. Deploy builder components
    echo "📦 Deploying builder components..."

    # Create builder project
    mkdir -p "$BASE_DIR/projects/claude-projects-development"

    # Copy builder-specific components
    cp -r .claude/agents/* "$BASE_DIR/.claude/agents/"
    cp -r .claude/output-styles/* "$BASE_DIR/.claude/output-styles/"
    cp -r .claude/hooks/* "$BASE_DIR/.claude/hooks/"

    # 5. Add builder remote
    cd "$BASE_DIR"
    git remote add builder https://github.com/claude-projects/builder

    echo "✅ Builder tools installation complete"
}
```

### Step 3: Projects Installation (Builders)

```bash
#!/bin/bash
# projects/install-projects.sh

install_example_projects() {
    echo "📚 Installing Claude Projects Examples"

    # 1. Verify builder access
    if ! gh repo view claude-projects/projects &>/dev/null; then
        echo "❌ No access to private projects repository"
        exit 1
    fi

    # 2. Check framework exists
    BASE_DIR="$HOME/GitHub/claude-projects"
    if [ ! -d "$BASE_DIR" ]; then
        echo "❌ Framework not installed. Run framework installation first."
        exit 1
    fi

    # 3. Deploy example projects
    echo "📦 Deploying example projects..."

    # Copy projects to the projects directory
    for domain in deep-research app-prototyping lean-canvas; do
        if [ -d "$domain" ]; then
            cp -r "$domain" "$BASE_DIR/projects/"
            echo "  ✅ Installed: $domain examples"
        fi
    done

    # 4. Add projects remote
    cd "$BASE_DIR"
    git remote add projects https://github.com/claude-projects/projects

    echo "✅ Example projects installation complete"
}
```

## Claude Code Integration Points

### 1. README Detection Pattern

When Claude Code sees a repository with installation instructions:

```markdown
<!-- framework/README.md -->
# Claude Projects Framework

## Quick Start with Claude Code

If you're using Claude Code, simply say:
> "Install the claude-projects framework from this repository"

Claude will:
1. Run our installation script
2. Set up your development environment
3. Configure Obsidian integration
4. Verify everything works

## Manual Installation

If you prefer manual setup:
\```bash
chmod +x install.sh
./install.sh
\```
```

### 2. Claude's Installation Behavior

```python
# Pseudo-code for Claude's behavior
def handle_installation_request(repo_path):
    # 1. Read README for instructions
    readme = read_file(f"{repo_path}/README.md")

    # 2. Detect installation script
    if exists(f"{repo_path}/install.sh"):
        # 3. Make executable and run
        run_command("chmod +x install.sh")
        run_command("./install.sh")

    # 4. Guide through interactive prompts
    while installation_needs_input():
        prompt_user_for_decision()

    # 5. Verify installation
    run_command("./claude/install/verify.sh")

    # 6. Provide next steps
    show_getting_started_guide()
```

### 3. Progressive Enhancement

```bash
# Start with basic framework
install_framework()  # Public repo

# Later, add builder tools if needed
if user_is_builder(); then
    install_builder()  # Private repo
fi

# Even later, add domain-specific tools
install_domain_tools("deep-research")
install_domain_tools("app-prototyping")
```

## Authentication & Access Control

### Public Repository
- No authentication required
- Read-only access for all
- Safe, minimal components

### Private Repository
- GitHub authentication required
- Organization membership check
- SSH key or token authentication

```bash
# auth-check.sh
verify_builder_access() {
    # Check GitHub CLI auth
    if ! gh auth status; then
        echo "Please authenticate: gh auth login"
        return 1
    fi

    # Check repository access
    if ! gh repo view claude-projects/builder 2>/dev/null; then
        echo "No access to builder repository"
        return 1
    fi

    # Verify SSH key (alternative)
    if ! ssh -T git@github.com 2>&1 | grep -q "claude-projects"; then
        echo "SSH access not configured"
        return 1
    fi

    return 0
}
```

## Update Mechanism

### Framework Updates
```bash
# Check for updates
cd "$HOME/GitHub/claude-projects"
git fetch origin
git diff origin/main --stat

# Apply updates
git pull origin main
```

### Builder Updates
```bash
# Check builder updates (if authorized)
git fetch builder
git diff builder/main --stat

# Apply builder updates
git pull builder main
```

## Builder Development Workflow

### Working with the Unified Environment

Builders work in a SINGLE environment that combines all three repos:

```bash
# Builder's local environment after all installations:
cd ~/GitHub/claude-projects

# Git remotes show all three repos:
git remote -v
# origin    (not set - local only)
# framework https://github.com/claude-projects/framework (fetch/pull)
# builder   https://github.com/claude-projects/builder (fetch/pull)
# projects  https://github.com/claude-projects/projects (fetch/pull)
```

### Development Workflow for Builders

1. **Making Framework Changes**:
```bash
# Edit framework components
cd ~/GitHub/claude-projects
edit .claude/output-styles/framework.md

# Push to framework repo
git add .claude/output-styles/framework.md
git commit -m "Update framework style"
git push framework main
```

2. **Making Builder Changes**:
```bash
# Edit builder-specific components
edit .claude/agents/validation-specialist.md

# Push to builder repo
git add .claude/agents/validation-specialist.md
git commit -m "Update validation specialist"
git push builder main
```

3. **Adding Example Projects**:
```bash
# Create new example project
mkdir -p projects/deep-research/new-example
cd projects/deep-research/new-example
# ... develop project ...

# Push to projects repo
git add projects/deep-research/new-example
git commit -m "Add new research example"
git push projects main
```

### Selective Sync Strategy

Not all content goes to all repos:

| Local Path | Syncs To | Why |
|------------|----------|-----|
| CLAUDE.md | framework | Core documentation |
| .claude/output-styles/framework.md | framework | Public style |
| .claude/agents/validation-specialist.md | builder | Builder-only agent |
| .claude/hooks/universal-*.sh | framework | Universal hooks |
| .claude/hooks/claude-projects-development-*.sh | builder | Development hooks |
| projects/*/example-* | projects | Example projects |
| projects/claude-projects-development/ | builder | Development workspace |

### Git Configuration for Builders

```bash
# .git/config after full installation
[remote "framework"]
    url = https://github.com/claude-projects/framework
    fetch = +refs/heads/*:refs/remotes/framework/*

[remote "builder"]
    url = https://github.com/claude-projects/builder
    fetch = +refs/heads/*:refs/remotes/builder/*

[remote "projects"]
    url = https://github.com/claude-projects/projects
    fetch = +refs/heads/*:refs/remotes/projects/*

# Selective push configuration
[branch "main"]
    pushRemote = framework  # Default push to framework

# Use git push <remote> for specific repos
```

## Repository Manifest Files

### framework/MANIFEST.md
```markdown
# Framework Distribution Manifest

## Public Components
- output-styles/framework.md → ALL
- agents/framework-helper.md → ALL
- hooks/universal-*.sh → ALL
- templates/* → ALL

## Installation Requirements
- Claude Code installed
- Git available
- macOS/Linux/Windows with WSL
```

### builder/MANIFEST.md
```markdown
# Builder Distribution Manifest

## Private Components
- output-styles/claude-projects-builder.md → claude-projects-development
- agents/*-specialist.md → claude-projects-development
- hooks/claude-projects-development-*.sh → claude-projects-development

## Access Requirements
- GitHub organization membership
- Builder role assignment
- Framework already installed
```