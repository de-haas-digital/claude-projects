#!/bin/bash
# Deploy content to GitHub repositories
# Run from: ~/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-24-installation-support/99-artifacts/

set -e

echo "🚀 Claude Projects Repository Deployment Script"
echo "=============================================="

# Configuration
DEPLOYMENT_DIR="$HOME/GitHub/claude-projects-deployment"
CLAUDE_PROJECTS_DIR="$HOME/GitHub/claude-projects"
SPRINT_DIR="$(dirname "$0")/.."

# Create deployment workspace
echo "📁 Creating deployment workspace..."
mkdir -p "$DEPLOYMENT_DIR"
cd "$DEPLOYMENT_DIR"

# Clone or update repositories
echo "📥 Cloning/updating repositories..."

if [ ! -d "framework" ]; then
    git clone https://github.com/claude-projects/framework.git
else
    echo "Framework repo exists, pulling latest..."
    (cd framework && git pull)
fi

if [ ! -d "builder" ]; then
    git clone https://github.com/claude-projects/builder.git
else
    echo "Builder repo exists, pulling latest..."
    (cd builder && git pull)
fi

if [ ! -d "projects" ]; then
    git clone https://github.com/claude-projects/projects.git
else
    echo "Projects repo exists, pulling latest..."
    (cd projects && git pull)
fi

# ============================================
# FRAMEWORK REPOSITORY
# ============================================
echo ""
echo "📦 Preparing FRAMEWORK repository..."
cd "$DEPLOYMENT_DIR/framework"

# Copy base files from sprint
cp "$SPRINT_DIR/02-operations/framework-repo/README.md" .
cp "$SPRINT_DIR/02-operations/framework-repo/.mcp.json" .
cp "$SPRINT_DIR/02-operations/framework-repo/MCP-SETUP.md" .
cp "$SPRINT_DIR/02-operations/framework-repo/CLAUDE.md" .

# Create .claude structure
mkdir -p .claude/{agents,hooks,output-styles,commands,templates}

# Copy framework components
echo "  Copying universal hooks..."
cp "$CLAUDE_PROJECTS_DIR"/.claude/hooks/universal-*.sh .claude/hooks/ 2>/dev/null || echo "    No universal hooks found"

echo "  Copying framework hooks..."
for hook in "$CLAUDE_PROJECTS_DIR"/.claude/hooks/framework-*.sh \
            "$CLAUDE_PROJECTS_DIR"/.claude/hooks/pre-framework-*.sh \
            "$CLAUDE_PROJECTS_DIR"/.claude/hooks/post-framework-*.sh \
            "$CLAUDE_PROJECTS_DIR"/.claude/hooks/prompt-framework-*.sh \
            "$CLAUDE_PROJECTS_DIR"/.claude/hooks/stop-framework-*.sh; do
    [ -f "$hook" ] && cp "$hook" .claude/hooks/
done

# Copy framework output style
cp "$SPRINT_DIR/02-operations/framework-repo/.claude/output-styles/framework.md" .claude/output-styles/

# Create settings template
cat > .claude/templates/settings.json << 'EOF'
{
  "theme": "dark",
  "telemetry": false,
  "allowedTools": [
    "Read", "Write", "Edit", "MultiEdit",
    "Bash", "Task", "WebSearch", "WebFetch",
    "Glob", "Grep", "NotebookEdit", "ExitPlanMode",
    "BashOutput", "KillShell", "TodoWrite"
  ]
}
EOF

echo "✅ Framework repository prepared"

# ============================================
# BUILDER REPOSITORY
# ============================================
echo ""
echo "📦 Preparing BUILDER repository..."
cd "$DEPLOYMENT_DIR/builder"

# Copy README
cp "$SPRINT_DIR/02-operations/builder-repo/README.md" .

# Create .claude structure
mkdir -p .claude/{agents,hooks,output-styles}

# Copy builder output style
if [ -f "$CLAUDE_PROJECTS_DIR/projects/claude-projects-development/.claude/output-styles/claude-projects-builder.md" ]; then
    cp "$CLAUDE_PROJECTS_DIR/projects/claude-projects-development/.claude/output-styles/claude-projects-builder.md" .claude/output-styles/
    echo "  ✅ Copied claude-projects-builder output style"
fi

# Copy specialist agents from claude-projects-development
AGENTS_DIR="$CLAUDE_PROJECTS_DIR/projects/claude-projects-development/.claude/agents"
if [ -d "$AGENTS_DIR" ]; then
    echo "  Copying specialist agents..."
    for agent in "$AGENTS_DIR"/claude-projects-*.md; do
        if [ -f "$agent" ]; then
            cp "$agent" .claude/agents/
            echo "    ✅ $(basename "$agent")"
        fi
    done
fi

# Copy development hooks
echo "  Copying development hooks..."
cp "$CLAUDE_PROJECTS_DIR"/.claude/hooks/claude-projects-development-*.sh .claude/hooks/ 2>/dev/null || echo "    No development hooks found"

echo "✅ Builder repository prepared"

# ============================================
# PROJECTS REPOSITORY
# ============================================
echo ""
echo "📦 Preparing PROJECTS repository..."
cd "$DEPLOYMENT_DIR/projects"

# Copy README
cp "$SPRINT_DIR/02-operations/projects-repo/README.md" .

# Create domain directories
mkdir -p deep-research app-prototyping lean-canvas claude-projects-development

# Select example projects (you'll need to manually choose the best ones)
echo "  ⚠️  MANUAL STEP NEEDED: Copy example projects"
echo "     Suggested examples to copy:"
echo "     - $CLAUDE_PROJECTS_DIR/projects/deep-research/*"
echo "     - $CLAUDE_PROJECTS_DIR/projects/app-prototyping/*"
echo "     - $CLAUDE_PROJECTS_DIR/projects/lean-canvas/*"

# Create placeholder files for now
echo "# Deep Research Example" > deep-research/README.md
echo "# App Prototyping Example" > app-prototyping/README.md
echo "# Lean Canvas Example" > lean-canvas/README.md

echo "✅ Projects repository structure prepared (add examples manually)"

# ============================================
# SUMMARY
# ============================================
echo ""
echo "=============================================="
echo "📊 DEPLOYMENT SUMMARY"
echo "=============================================="
echo ""
echo "Repositories prepared at: $DEPLOYMENT_DIR"
echo ""
echo "Next steps:"
echo "1. Review the content in each repository"
echo "2. Add example projects to the projects repo"
echo "3. Test the installation locally"
echo "4. Commit and push each repository:"
echo ""
echo "   cd $DEPLOYMENT_DIR/framework"
echo "   git add . && git commit -m 'Initial framework package' && git push"
echo ""
echo "   cd $DEPLOYMENT_DIR/builder"
echo "   git add . && git commit -m 'Initial builder tools' && git push"
echo ""
echo "   cd $DEPLOYMENT_DIR/projects"
echo "   git add . && git commit -m 'Initial project examples' && git push"
echo ""
echo "5. Test installation:"
echo "   cd /tmp && git clone https://github.com/claude-projects/framework test"
echo "   cd test && claude"
echo "   > 'Install claude-projects framework'"
echo ""
echo "✅ Deployment preparation complete!"