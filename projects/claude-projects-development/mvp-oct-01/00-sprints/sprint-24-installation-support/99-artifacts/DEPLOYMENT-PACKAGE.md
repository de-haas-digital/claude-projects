# Deployment Package for GitHub Repositories

## Repository URLs (Confirm these)
- Framework: `https://github.com/claude-projects/framework` (PUBLIC)
- Builder: `https://github.com/claude-projects/builder` (PRIVATE)
- Projects: `https://github.com/claude-projects/projects` (PRIVATE)

## Step 1: Clone Repositories Locally

```bash
# Create deployment workspace
mkdir -p ~/GitHub/claude-projects-deployment
cd ~/GitHub/claude-projects-deployment

# Clone repos
git clone git@github.com:claude-projects/framework.git
git clone git@github.com:claude-projects/builder.git
git clone git@github.com:claude-projects/projects.git
```

## Step 2: Copy Framework Repository Content

```bash
cd framework

# Copy base files from our sprint artifacts
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/framework-repo/README.md .
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/framework-repo/.mcp.json .
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/framework-repo/MCP-SETUP.md .
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/framework-repo/CLAUDE.md .

# Create .claude structure
mkdir -p .claude/{agents,hooks,output-styles,commands,templates}

# Copy framework components from main installation
cp ~/GitHub/claude-projects/.claude/hooks/universal-*.sh .claude/hooks/ 2>/dev/null || echo "No universal hooks found"

# Copy framework hooks (rename if needed)
cp ~/GitHub/claude-projects/.claude/hooks/framework-*.sh .claude/hooks/ 2>/dev/null || echo "No framework hooks found"
cp ~/GitHub/claude-projects/.claude/hooks/pre-framework-*.sh .claude/hooks/ 2>/dev/null || echo "No pre-framework hooks found"
cp ~/GitHub/claude-projects/.claude/hooks/post-framework-*.sh .claude/hooks/ 2>/dev/null || echo "No post-framework hooks found"

# Create basic framework output style
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/framework-repo/.claude/output-styles/framework.md .claude/output-styles/

# Create a basic settings template
cat > .claude/templates/settings.json << 'EOF'
{
  "theme": "dark",
  "telemetry": false,
  "allowedTools": [
    "Read", "Write", "Edit", "MultiEdit",
    "Bash", "Task", "WebSearch", "WebFetch",
    "Glob", "Grep", "NotebookEdit"
  ]
}
EOF

# Commit and push
git add .
git commit -m "Initial framework installation package

- README with Claude instructions
- MCP server configuration
- Universal and framework hooks
- Basic output style
- Settings template"

git push origin main
```

## Step 3: Copy Builder Repository Content

```bash
cd ../builder

# Copy README
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/builder-repo/README.md .

# Create .claude structure
mkdir -p .claude/{agents,hooks,output-styles}

# Copy builder output style
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/builder-repo/.claude/output-styles/claude-projects-builder.md .claude/output-styles/

# Copy development hooks from main installation
cp ~/GitHub/claude-projects/.claude/hooks/claude-projects-development-*.sh .claude/hooks/ 2>/dev/null || echo "No development hooks found"

# We need to copy the actual specialist agents from the real installation
# These might be in different locations - need to find them
echo "TODO: Locate and copy specialist agents:
- validation-specialist.md
- documentation-generator.md
- test-runner.md
- subagent-builder.md
- hook-manager.md"

# Commit and push
git add .
git commit -m "Initial builder tools package

- README with extension instructions
- Builder output style
- Development hooks
- TODO: Add specialist agents"

git push origin main
```

## Step 4: Copy Projects Repository Content

```bash
cd ../projects

# Copy README
cp ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/02-operations/projects-repo/README.md .

# Create domain directories
mkdir -p deep-research app-prototyping lean-canvas claude-projects-development

# Copy example projects from main installation
# Select best examples from each domain
echo "TODO: Select and copy example projects from:"
echo "  ~/GitHub/claude-projects/projects/deep-research/*"
echo "  ~/GitHub/claude-projects/projects/app-prototyping/*"
echo "  ~/GitHub/claude-projects/projects/lean-canvas/*"

# Add placeholder for now
echo "# Example Project" > deep-research/example-1.md
echo "# Example Project" > app-prototyping/example-1.md
echo "# Example Project" > lean-canvas/example-1.md

# Commit and push
git add .
git commit -m "Initial project examples structure

- README with catalog
- Domain directories
- TODO: Add real example projects"

git push origin main
```

## Step 5: Test Installation

```bash
# Test framework installation
cd /tmp
git clone https://github.com/claude-projects/framework test-framework
cd test-framework

# Ask Claude to install
claude
# > "Install the claude-projects framework from this repository"

# Verify installation
ls -la ~/GitHub/claude-projects/
```

## Critical TODOs

### 1. Find and Copy Real Components

We need to locate these in the actual installation:
- [ ] All specialist agents (validation, documentation, test-runner, etc.)
- [ ] All development hooks
- [ ] Example projects with complete sprints
- [ ] Any custom commands

### 2. Clean Components Before Publishing

- [ ] Remove hardcoded paths
- [ ] Remove API keys
- [ ] Generalize user-specific settings
- [ ] Test each component works

### 3. Update Paths in .mcp.json

The .mcp.json needs to handle different user home directories:
- Change absolute paths to use ~/
- Or document that Claude will update paths during installation

## Quick Deployment Commands

```bash
# All in one deployment (after files are ready)
cd ~/GitHub/claude-projects-deployment

# Framework
(cd framework && git add . && git commit -m "Update" && git push)

# Builder
(cd builder && git add . && git commit -m "Update" && git push)

# Projects
(cd projects && git add . && git commit -m "Update" && git push)
```