# Ready to Commit - Installation Support Updates

## Summary of Changes

We've implemented a clean README architecture that solves the multiple-README conflict:

### The Solution:
- **Framework README** → Becomes the main `~/GitHub/claude-projects/README.md`
- **Builder README** → Gets installed to `~/GitHub/claude-projects/docs/BUILDER.md`
- **Projects README** → Gets installed to `~/GitHub/claude-projects/docs/PROJECTS.md`

### Benefits:
1. No README conflicts - each has its own location
2. Framework README serves as hub with links to extended docs
3. Links only work if components are installed (self-documenting)
4. Clean separation of concerns

## Files Modified

### Framework Repository
- `README.md` - Updated with links to docs/BUILDER.md and docs/PROJECTS.md
- Hidden Claude instructions updated to:
  - Create docs/ directory
  - Copy README.md to root (as main README)

### Builder Repository
- `README.md` - Hidden instructions updated to copy to docs/BUILDER.md

### Projects Repository
- `README.md` - Hidden instructions updated to copy to docs/PROJECTS.md

## Commit Instructions

### 1. Framework Repository
```bash
cd ~/GitHub/claude-projects-deployment/framework
git add README.md
git commit -m "feat: Update README architecture with docs links

- Framework README becomes main hub
- Links to builder/projects docs (when installed)
- Updated installation instructions for docs/ structure"

git push origin main
```

### 2. Builder Repository
```bash
cd ~/GitHub/claude-projects-deployment/builder
git add README.md
git commit -m "feat: Update installation to copy README to docs/

- README now installs to docs/BUILDER.md
- Prevents conflict with main framework README"

git push origin main
```

### 3. Projects Repository
```bash
cd ~/GitHub/claude-projects-deployment/projects
git add README.md
git commit -m "feat: Update installation to copy README to docs/

- README now installs to docs/PROJECTS.md
- Prevents conflict with main framework README"

git push origin main
```

## Testing the Installation

After pushing, test the complete installation:

```bash
# Clean test
rm -rf /tmp/claude-test
mkdir /tmp/claude-test
cd /tmp/claude-test

# Install framework
git clone https://github.com/claude-projects/framework
cd framework
claude
> "Install claude-projects framework"

# Check structure
ls ~/GitHub/claude-projects/
ls ~/GitHub/claude-projects/docs/  # Should be empty initially

# Install builder
cd /tmp/claude-test
git clone https://github.com/claude-projects/builder
cd builder
claude
> "Install builder tools"

# Check docs/
ls ~/GitHub/claude-projects/docs/  # Should show BUILDER.md

# Install projects
cd /tmp/claude-test
git clone https://github.com/claude-projects/projects
cd projects
claude
> "Install example projects"

# Check final structure
ls ~/GitHub/claude-projects/docs/  # Should show BUILDER.md and PROJECTS.md

# Verify README links work
cat ~/GitHub/claude-projects/README.md | grep docs/
```

## What This Achieves

1. **Clean Architecture**: No README conflicts during installation
2. **Progressive Documentation**: Links appear as components are installed
3. **Single Source of Truth**: Framework README is the main hub
4. **Intuitive Structure**: docs/ folder clearly contains extended documentation

## Note

The other files (.mcp.json, CLAUDE.md, MCP-SETUP.md, .claude/*) remain as they were - they're already properly configured for installation.