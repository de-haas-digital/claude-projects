# Implementation Guide: Resolving README Conflicts

## For Repository Maintainers

This guide provides step-by-step instructions for implementing the solution to GitHub Issue #1.

## Changes Required Per Repository

### 1. Framework Repository (claude-projects/framework)

**Status**: Minimal changes needed

```bash
# No file renaming needed - README.md stays
# Just update README.md content to reference new structure
```

**Files to update**:
- `README.md` - Add section about extended components using BUILDER.md and PROJECTS.md

### 2. Builder Repository (claude-projects/builder)

**Status**: Requires restructuring

```bash
# Clone the repository
git clone https://github.com/claude-projects/builder
cd builder

# Remove old README
git rm README.md

# Add new documentation
# Copy BUILDER.md from this sprint's artifacts
cp /path/to/sprint-26/BUILDER.md .

# Add hidden instructions
# Copy .builder-instructions from this sprint's artifacts
cp /path/to/sprint-26/.builder-instructions .

# Commit changes
git add BUILDER.md .builder-instructions
git commit -m "fix: Replace README.md with BUILDER.md to avoid merge conflicts

Resolves claude-projects/framework#1
- Renamed documentation to BUILDER.md
- Added hidden instructions file
- Prevents conflicts when merging into unified environment"

# Push to repository
git push origin main
```

### 3. Projects Repository (claude-projects/projects)

**Status**: Requires restructuring

```bash
# Clone the repository
git clone https://github.com/claude-projects/projects
cd projects

# Remove old README
git rm README.md

# Add new documentation
# Copy PROJECTS.md from this sprint's artifacts
cp /path/to/sprint-26/PROJECTS.md .

# Add hidden instructions
# Copy .projects-instructions from this sprint's artifacts
cp /path/to/sprint-26/.projects-instructions .

# Commit changes
git add PROJECTS.md .projects-instructions
git commit -m "fix: Replace README.md with PROJECTS.md to avoid merge conflicts

Resolves claude-projects/framework#1
- Renamed documentation to PROJECTS.md
- Added hidden instructions file
- Prevents conflicts when merging into unified environment"

# Push to repository
git push origin main
```

## Testing the Solution

### Test in Fresh Environment

```bash
# Create test directory
mkdir /tmp/test-claude-projects
cd /tmp/test-claude-projects

# Clone framework
git clone https://github.com/claude-projects/framework .
git remote rename origin framework

# Add and fetch builder
git remote add builder https://github.com/claude-projects/builder
git fetch builder

# Add and fetch projects
git remote add projects https://github.com/claude-projects/projects
git fetch projects

# Merge builder (should have no conflicts)
git merge builder/main --allow-unrelated-histories

# Merge projects (should have no conflicts)
git merge projects/main --allow-unrelated-histories

# Verify all documentation exists
ls -la *.md
# Should show:
# README.md    (from framework)
# BUILDER.md   (from builder)
# PROJECTS.md  (from projects)
```

## Updating Existing Installations

For users with existing installations:

```bash
cd ~/GitHub/claude-projects

# Pull latest from framework
git pull framework main

# Pull latest from builder (if installed)
git pull builder main

# Pull latest from projects (if installed)
git pull projects main
```

No conflicts should occur with the new structure.

## Communication Plan

### 1. Update GitHub Issue

Post resolution comment:
```markdown
## Resolution Implemented

The README conflict issue has been resolved by implementing unique documentation filenames for each repository:

- **Framework**: Keeps `README.md`
- **Builder**: Uses `BUILDER.md`
- **Projects**: Uses `PROJECTS.md`

This ensures clean merges without conflicts while maintaining clear documentation.

### Changes Made:
- ✅ Created BUILDER.md with complete builder documentation
- ✅ Created PROJECTS.md with complete projects documentation
- ✅ Added hidden instruction files for Claude Code
- ✅ Updated main README.md to reference new structure
- ✅ Tested merge scenario - no conflicts

### Next Steps:
Repository maintainers need to update their repos according to the implementation guide.

Closes #1
```

### 2. Notify Repository Maintainers

Send notification about required changes:
- Link to this implementation guide
- Timeline for implementation
- Testing instructions

### 3. Update Installation Documentation

Ensure all installation guides reference:
- The new documentation structure
- How to handle the multiple files
- Benefits of the conflict-free approach

## Rollback Plan

If issues arise:

1. **Revert Builder Repository**:
```bash
git revert [commit-hash]
git push origin main
```

2. **Revert Projects Repository**:
```bash
git revert [commit-hash]
git push origin main
```

3. **Re-assess** the solution and adjust as needed

## Success Criteria

- [ ] No merge conflicts when combining repos
- [ ] All documentation accessible in unified environment
- [ ] Claude Code installation instructions work correctly
- [ ] Existing installations can update without issues
- [ ] GitHub Issue #1 can be closed

## Timeline

1. **Immediate**: Review and approve solution
2. **Day 1**: Update framework repository README
3. **Day 2**: Update builder repository structure
4. **Day 3**: Update projects repository structure
5. **Day 4**: Test complete flow
6. **Day 5**: Close GitHub Issue #1