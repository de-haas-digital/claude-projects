# Fresh Repository Setup Guide

## Overview

Start with completely fresh repositories for a clean implementation of the single-repo strategy.

## Step 1: Create Fresh Repository

### On GitHub:
1. Create new repository: `claude-projects`
2. Make it public or private based on your needs
3. DO NOT initialize with README (we'll push existing content)
4. No .gitignore or license (we have these already)

## Step 2: Initialize Local Repository

```bash
# Navigate to your local claude-projects directory
cd ~/GitHub/claude-projects

# Remove existing git remotes (if any)
git remote remove origin 2>/dev/null || true

# Add the fresh repository as origin
git remote add origin https://github.com/YOUR_USERNAME/claude-projects.git

# Verify remote
git remote -v
```

## Step 3: Prepare for Initial Push

```bash
# Ensure everything is committed locally
git add .
git commit -m "Initial commit: Claude Projects Framework - single repository structure"

# Create fresh main branch
git branch -M main
```

## Step 4: Push to Fresh Repository

```bash
# Push to the new repository
git push -u origin main

# Verify push succeeded
git log --oneline -5
```

## Step 5: Verify Repository Structure

On GitHub, verify:
- `.claude/` directory with framework components
- `projects/` directory with all domains
- Each domain has its own `.claude/` directory
- MANIFEST files are present (for future reference)
- Documentation is complete

## Future Repository Creation (When Splitting)

When ready to split into multiple repositories:

### 1. Create Fresh Development Repository
```bash
# On GitHub: Create claude-projects-development
# Then locally:
git remote add development https://github.com/YOUR_USERNAME/claude-projects-development.git
```

### 2. Create Fresh Projects Repository
```bash
# On GitHub: Create claude-projects-projects
# Then locally:
git remote add projects https://github.com/YOUR_USERNAME/claude-projects-projects.git
```

### 3. Run Distribution Engine
```bash
# Activate distribution engine
./ops/switch-distribution-mode.sh multi-repo

# Run distribution
./ops/builder-distribution-engine.sh

# Push to respective repositories
git push development development:main
git push projects projects:main
```

## Benefits of Fresh Start

1. **Clean History**: No confusing commits about "switching strategies"
2. **Clear Intent**: Repository purpose evident from first commit
3. **No Legacy Issues**: No old branches or tags to manage
4. **Simple Timeline**: Clear progression if/when you split later

## Rollback Plan

If something goes wrong:
1. The old repositories still exist (just disconnected)
2. Local files are unchanged
3. Can reconnect to old repos if needed:
   ```bash
   git remote add old-origin https://github.com/YOUR_USERNAME/old-repo.git
   git fetch old-origin
   ```

## Important Notes

- **No file changes**: This is just changing git remotes
- **Preserve local work**: All your local files remain exactly as they are
- **MANIFEST files**: Keep these even though inactive - they document the future split
- **Distribution engine**: Remains in codebase but set to single-repo mode

## Verification Checklist

- [ ] Fresh repository created on GitHub
- [ ] Local repository points to new remote
- [ ] All files successfully pushed
- [ ] Repository structure correct on GitHub
- [ ] No missing components
- [ ] Documentation accessible
- [ ] Can clone fresh and everything works