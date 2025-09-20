# Sprint 38: Implementation Checklist

## Current Status
- ✅ Scripts renamed with prefixes (framework-*, builder-*)
- ✅ Hook renamed (universal-auto-distribute → builder-auto-distribute)
- ✅ Sprint 39 created for office-tools domain
- ⏸️ Paused deletion of duplicates (waiting for office-tools completion)

## Execution Order

### Step 1: Complete Sprint 39 (Office Tools)
**Why**: Need to create office-tools domain before removing duplicates
- [ ] Build office-tools domain structure
- [ ] Consolidate Excel and PPT consultants
- [ ] Create commands
- [ ] Test functionality

### Step 2: Clean Up Duplicates (61 files)
**Location**: `projects/*/.claude/hooks/*framework-*.sh`
```bash
# Delete all duplicate framework hooks
find projects/*/.claude/hooks -name "*framework-*.sh" -type f -delete
```

### Step 3: Delete Duplicate Agents (8 files)
```bash
# Remove framework-excel-consultant.md duplicates
rm projects/claude-projects-development/.claude/agents/framework-excel-consultant.md
rm projects/claude-projects-development/.claude/agents/framework-slide-consultant.md
rm projects/deep-research/.claude/agents/framework-excel-consultant.md
rm projects/deep-research/.claude/agents/framework-slide-consultant.md
rm projects/lean-canvas/.claude/agents/framework-excel-consultant.md
rm projects/lean-canvas/.claude/agents/framework-slide-consultant.md
rm projects/templates/.claude/agents/framework-excel-consultant.md
rm projects/templates/.claude/agents/framework-slide-consultant.md
```

### Step 4: Move Installation Hooks
```bash
# Move from root to installation domain
mv .claude/hooks/post-installation-system-gap-detector.sh \
   projects/installation-system/.claude/hooks/
mv .claude/hooks/post-installation-system-verify.sh \
   projects/installation-system/.claude/hooks/
mv .claude/hooks/pre-installation-system-gap-detector.sh \
   projects/installation-system/.claude/hooks/
```

### Step 5: Create Repository Structures
```bash
# Prepare three directory structures for repositories
mkdir -p /tmp/distribution/{framework,builder,projects}

# Framework repo
cp -r .claude /tmp/distribution/framework/
cp -r .obsidian /tmp/distribution/framework/
cp -r .message-bus /tmp/distribution/framework/
cp -r ops /tmp/distribution/framework/
cp -r docs /tmp/distribution/framework/
cp CLAUDE.md README.md *.md /tmp/distribution/framework/
cp -r projects/installation-system /tmp/distribution/framework/domains/
cp -r projects/deep-research /tmp/distribution/framework/domains/
cp -r projects/lean-canvas /tmp/distribution/framework/domains/
cp -r projects/communication /tmp/distribution/framework/domains/
cp -r projects/office-tools /tmp/distribution/framework/domains/  # After Sprint 39

# Builder repo (selective)
mkdir -p /tmp/distribution/builder/.claude/{agents,hooks,scripts,output-styles,commands}
cp .claude/agents/claude-projects-*.md /tmp/distribution/builder/.claude/agents/
cp .claude/hooks/builder-*.sh /tmp/distribution/builder/.claude/hooks/
cp .claude/scripts/builder-*.sh /tmp/distribution/builder/.claude/scripts/
cp projects/claude-projects-development/.claude/output-styles/claude-projects-builder.md \
   /tmp/distribution/builder/.claude/output-styles/

# Projects repo (user work)
cp -r projects/claude-projects-development/mvp* /tmp/distribution/projects/claude-projects-development/
cp -r projects/deep-research/kuka* /tmp/distribution/projects/deep-research/
```

### Step 6: Prepare Git Commits

#### For Framework Repository
```bash
cd /tmp/distribution/framework
git init
git remote add origin https://github.com/claude-projects/framework
git add .
git commit -m "feat: Core framework with 5 domains and renamed scripts

- Renamed all scripts with framework-* prefix
- Includes installation-system domain
- Includes deep-research domain
- Includes lean-canvas domain
- Includes communication domain
- Includes office-tools domain (new)
- Added .obsidian and .message-bus systems

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>"
```

#### For Builder Repository
```bash
cd /tmp/distribution/builder
git init
git remote add origin https://github.com/claude-projects/builder
git add .
git commit -m "feat: Builder meta-system and distribution tools

- claude-projects-* agents for meta-building
- builder-* distribution scripts
- builder-auto-distribute hook
- claude-projects-builder output style

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>"
```

#### For Projects Repository
```bash
cd /tmp/distribution/projects
git init
git remote add origin https://github.com/claude-projects/projects
git add .
git commit -m "feat: Project implementations and client work

- claude-projects-development sprints 1-39
- KUKA sustainable innovations research
- All project management documentation

Note: This is private client work

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>"
```

## Final Validation

### Pre-Push Checklist
- [ ] No client names in framework repo
- [ ] No secrets in any repo
- [ ] Builder scripts have builder- prefix
- [ ] Framework scripts have framework- prefix
- [ ] Office-tools domain created and tested
- [ ] All duplicates removed
- [ ] Each repo has correct .gitignore
- [ ] Test basic functionality in each repo

### Push Commands
```bash
# Push to all repositories
cd /tmp/distribution/framework && git push -u origin main
cd /tmp/distribution/builder && git push -u origin main
cd /tmp/distribution/projects && git push -u origin main
```

## Rollback Plan
If anything goes wrong:
1. Keep original in /Users/stephan/GitHub/claude-projects
2. Restore from backups if needed
3. Reset remote repositories if necessary