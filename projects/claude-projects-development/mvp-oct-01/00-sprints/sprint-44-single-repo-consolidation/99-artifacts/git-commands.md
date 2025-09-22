# Git Commands for Single Repository Setup

## Quick Setup (Copy & Paste)

```bash
# 1. First, ensure your local work is saved
git add .
git commit -m "Pre-consolidation checkpoint"

# 2. Remove any existing remotes
git remote remove origin 2>/dev/null || true
git remote remove framework 2>/dev/null || true
git remote remove builder 2>/dev/null || true
git remote remove projects 2>/dev/null || true

# 3. Add fresh repository (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/claude-projects.git

# 4. Set main branch and push
git branch -M main
git push -u origin main
```

## Detailed Commands with Explanations

### Check Current State
```bash
# See current remotes
git remote -v

# Check current branch
git branch

# See uncommitted changes
git status

# View recent commits
git log --oneline -10
```

### Prepare Local Repository
```bash
# Stage all changes
git add .

# Commit with clear message
git commit -m "feat: Consolidate to single repository strategy"

# Ensure on main branch
git checkout -b main 2>/dev/null || git checkout main
```

### Connect to Fresh Repository
```bash
# Remove old remotes (ignore errors if they don't exist)
git remote | xargs -n1 git remote remove 2>/dev/null || true

# Add new single remote
git remote add origin https://github.com/YOUR_USERNAME/claude-projects.git

# Verify new remote
git remote -v
# Should show:
# origin  https://github.com/YOUR_USERNAME/claude-projects.git (fetch)
# origin  https://github.com/YOUR_USERNAME/claude-projects.git (push)
```

### Push to New Repository
```bash
# Force push to establish main branch (first time only)
git push -u origin main --force

# Future pushes are simple
git push
```

### Verify Success
```bash
# Check push succeeded
git status
# Should show: "Your branch is up to date with 'origin/main'"

# View remote branches
git branch -r
# Should show: origin/main

# Test clone (optional)
cd /tmp
git clone https://github.com/YOUR_USERNAME/claude-projects.git test-clone
ls -la test-clone/
rm -rf test-clone
```

## Troubleshooting

### If push is rejected:
```bash
# Option 1: Force push (if you're sure)
git push -u origin main --force

# Option 2: Pull and merge first
git pull origin main --allow-unrelated-histories
git push origin main
```

### If authentication fails:
```bash
# Use personal access token
git remote set-url origin https://YOUR_TOKEN@github.com/YOUR_USERNAME/claude-projects.git

# Or use SSH
git remote set-url origin git@github.com:YOUR_USERNAME/claude-projects.git
```

### If you need to revert:
```bash
# Go back to old remote
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/old-repo.git
git fetch origin
git reset --hard origin/main
```

## Future: Setting Up Multiple Repositories

When ready to split (save for later):

```bash
# Add additional remotes
git remote add development https://github.com/YOUR_USERNAME/claude-projects-development.git
git remote add projects https://github.com/YOUR_USERNAME/claude-projects-projects.git

# Push specific directories (would use distribution engine)
# This is just for reference - use the actual distribution engine
```

## Best Practices

1. **Always commit before changing remotes**
2. **Keep the old repository around** (just don't use it)
3. **Document the switch** in your commit message
4. **Verify push succeeded** before deleting anything
5. **Test with a fresh clone** to ensure everything works

## One-Liner for Brave Souls

```bash
git add . && \
git commit -m "Consolidate to single repository" && \
git remote remove origin 2>/dev/null; \
git remote add origin https://github.com/YOUR_USERNAME/claude-projects.git && \
git push -u origin main --force
```

⚠️ **Warning**: The one-liner force pushes. Make sure you have a backup!