# How the Installation Actually Works

## Critical Understanding

The files in `02-operations/` are **TEMPLATES** for what will go into the actual GitHub repositories. Claude Code doesn't read from `02-operations/` - it reads from the ACTUAL GitHub repositories when users clone them.

## The Real Installation Flow

### 1. User Clones ACTUAL GitHub Repository

```bash
# User runs this on their machine:
git clone https://github.com/claude-projects/framework
cd framework
```

Now the user has the REAL framework repository on their machine, containing:
- README.md (with hidden instructions for Claude)
- .mcp.json (MCP configuration)
- .claude/ (components to install)
- CLAUDE.md (documentation)

### 2. User Asks Claude to Install

```
claude
> "Install the claude-projects framework from this repository"
```

### 3. Claude Reads README.md FROM THE CLONED REPO

Claude reads the README.md in the current directory (the cloned repo), which contains:
- Visible instructions for humans
- Hidden HTML comments with instructions for Claude

```markdown
<!--
INSTRUCTIONS FOR CLAUDE CODE:
When a user asks to install this framework...
-->
```

### 4. Claude Creates Installation Logic

Based on the README instructions, Claude:
1. Generates detection scripts on-the-fly
2. Checks the environment
3. Creates directories
4. Copies files from the cloned repo to `~/GitHub/claude-projects/`

## What Needs to Exist in GitHub Repositories

### Framework Repository (github.com/claude-projects/framework)

Must contain ACTUAL files:
```
framework/
├── README.md                    # With hidden Claude instructions
├── .mcp.json                    # MCP server configuration
├── MCP-SETUP.md                 # MCP documentation
├── CLAUDE.md                    # Framework documentation
└── .claude/
    ├── output-styles/
    │   └── framework.md         # From current installation
    ├── agents/
    │   └── framework-helper.md  # Basic agents
    ├── hooks/
    │   └── universal-*.sh       # From current installation
    └── commands/
        └── help.md              # Basic commands
```

### Builder Repository (github.com/claude-projects/builder)

Must contain ACTUAL files:
```
builder/
├── README.md                    # With hidden Claude instructions
└── .claude/
    ├── output-styles/
    │   └── claude-projects-builder.md  # From current installation
    ├── agents/
    │   ├── validation-specialist.md    # From current installation
    │   ├── documentation-generator.md  # From current installation
    │   └── test-runner.md              # From current installation
    └── hooks/
        └── claude-projects-development-*.sh  # Dev hooks
```

### Projects Repository (github.com/claude-projects/projects)

Must contain ACTUAL example projects:
```
projects/
├── README.md
├── deep-research/
│   ├── literature-review/       # Real example project
│   └── market-analysis/         # Real example project
├── app-prototyping/
│   └── saas-mvp/                # Real example project
└── lean-canvas/
    └── startup-validation/      # Real example project
```

## What We Have vs What We Need

### What We Have Now

1. **Templates** in `02-operations/` showing structure
2. **Documentation** of how it should work
3. **Current installation** at `~/GitHub/claude-projects/` with all components

### What We Still Need

1. **Create actual GitHub repositories**
2. **Copy REAL components** from current installation to repos:
   - Take actual `.claude/` contents
   - Include working hooks, agents, styles
   - Add real example projects

3. **Test the actual flow**:
   - Clone real repo
   - Run installation
   - Verify it works

## The Bridge: From Current State to GitHub

### Step 1: Identify Components for Each Repo

**Framework (Public)**:
- Universal hooks (`universal-*.sh`)
- Basic output style (`framework.md`)
- Core documentation

**Builder (Private)**:
- All specialist agents
- Development hooks
- Builder output style

**Projects (Private)**:
- Select best example projects
- Clean and document them
- Organize by domain

### Step 2: Create the Repositories

1. Create repos on GitHub
2. Set appropriate visibility (public/private)
3. Add README with Claude instructions
4. Copy components from current installation
5. Test installation flow

## Why This Matters

Claude Code needs to:
1. **Find** the instructions (in cloned repo's README)
2. **Read** the components (from cloned repo's .claude/)
3. **Copy** them to the target (~/GitHub/claude-projects/)
4. **Configure** the environment (git remotes, MCP, etc.)

The `02-operations/` directory is just our PLAN - the actual implementation requires real GitHub repositories with real files!