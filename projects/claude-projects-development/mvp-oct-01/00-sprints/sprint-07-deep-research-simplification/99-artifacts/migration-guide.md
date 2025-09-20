# Deep Research Migration Guide

## Overview

This guide helps you migrate existing deep-research projects to the new simplified structure introduced in Sprint 07.

## What's Changed

### Agent Simplification
- **Question Refiner**: Now ONLY refines questions (no sprint planning)
- **Sprint Planner**: Handles ALL sprint planning and structure creation
- **Knowledge Builder**: Sprint-aware with automatic context detection
- **Synthesizer**: Writes to dedicated reports directory

### New Sprint Structure
```
sprint-XX-{slug}/
├── 01-plan/            # Planning phase (unchanged)
├── 02-search/          # Search execution (unchanged)
├── 03-validate/        # Validation (unchanged)
├── 04-iterate/         # Iteration (unchanged)
├── 05-reports/         # NEW: Final deliverables
│   ├── research-synthesis.md
│   ├── executive-summary.md
│   └── recommendations.md
└── 99-research/        # NEW: Sprint-specific knowledge
    ├── knowledge-graph.md
    ├── citations.md
    └── raw-notes.md
```

### Parent Research Structure
```
projects/deep-research/{project}/
└── 99-research/
    └── index.md        # NEW: Links to all sprint research
```

## Migration Options

### Option 1: Manual Migration (Recommended for Small Projects)

**Step 1: Add New Directories**
```bash
cd projects/deep-research/YOUR-PROJECT

# For each existing sprint
for sprint in 00-sprints/sprint-*; do
    mkdir -p "$sprint/05-reports"
    mkdir -p "$sprint/99-research"
done
```

**Step 2: Move Existing Reports**
```bash
# Move synthesis to reports directory
for sprint in 00-sprints/sprint-*; do
    if [ -f "$sprint/04-iterate/synthesis.md" ]; then
        cp "$sprint/04-iterate/synthesis.md" "$sprint/05-reports/research-synthesis.md"
    fi
done
```

**Step 3: Create Parent Index**
```bash
cat > 99-research/index.md << 'EOF'
# Research Knowledge Index

## Sprint Research Directories

### Sprint 01: [Name]
- **Path**: `00-sprints/sprint-01-*/99-research/`
- **Reports**: `00-sprints/sprint-01-*/05-reports/`
- **Key Findings**: [Add summary]

[Add more sprints as needed]
EOF
```

### Option 2: Automated Migration Script

Save this as `migrate-deep-research.sh`:

```bash
#!/bin/bash

PROJECT_DIR="$1"

if [ -z "$PROJECT_DIR" ]; then
    echo "Usage: ./migrate-deep-research.sh /path/to/project"
    exit 1
fi

cd "$PROJECT_DIR" || exit 1

echo "Migrating project: $(basename $PROJECT_DIR)"

# Create new directories for all sprints
for sprint in 00-sprints/sprint-*; do
    if [ -d "$sprint" ]; then
        echo "Processing: $sprint"

        # Create new directories
        mkdir -p "$sprint/05-reports"
        mkdir -p "$sprint/99-research"

        # Copy synthesis if exists
        if [ -f "$sprint/04-iterate/synthesis.md" ]; then
            cp "$sprint/04-iterate/synthesis.md" "$sprint/05-reports/research-synthesis.md"
            echo "  ✅ Copied synthesis to 05-reports"
        fi

        # Create sprint research index
        cat > "$sprint/99-research/index.md" << EOF
# Sprint Research Repository

This directory contains sprint-specific knowledge and research artifacts.

## Contents
- knowledge-graph.md: Concept relationships
- citations.md: Source references
- raw-notes.md: Working notes
EOF
        echo "  ✅ Created sprint research index"
    fi
done

# Create parent research index
cat > 99-research/index.md << 'EOF'
# Research Knowledge Index

## Sprint Research Directories

EOF

# Add each sprint to parent index
for sprint in 00-sprints/sprint-*; do
    if [ -d "$sprint" ]; then
        sprint_name=$(basename "$sprint")
        echo "### $sprint_name" >> 99-research/index.md
        echo "- **Path**: \`$sprint/99-research/\`" >> 99-research/index.md
        echo "- **Reports**: \`$sprint/05-reports/\`" >> 99-research/index.md
        echo "" >> 99-research/index.md
    fi
done

echo "✅ Migration complete!"
```

**Run the script:**
```bash
chmod +x migrate-deep-research.sh
./migrate-deep-research.sh projects/deep-research/YOUR-PROJECT
```

## Post-Migration Checklist

### Verify Structure
- [ ] Each sprint has `05-reports/` directory
- [ ] Each sprint has `99-research/` directory
- [ ] Parent `99-research/index.md` exists
- [ ] Original files remain intact

### Test Functionality
- [ ] Run a new research query
- [ ] Verify reports go to `05-reports/`
- [ ] Verify knowledge goes to `99-research/`
- [ ] Check parent index updates

### Update Workflows
- [ ] Update any custom scripts referencing old paths
- [ ] Update documentation referencing synthesis location
- [ ] Notify team members of structure changes

## FAQ

### Q: Will migration break existing sprints?
**A:** No. Migration adds new directories without modifying existing files. Old sprints continue working.

### Q: Do I need to migrate all projects at once?
**A:** No. Projects can be migrated individually as needed. New projects automatically use the new structure.

### Q: What happens to existing synthesis files?
**A:** They're copied (not moved) to the new location. Originals remain for backward compatibility.

### Q: Can I rollback if needed?
**A:** Yes. Simply delete the new directories (`05-reports/`, sprint-level `99-research/`). Original structure remains intact.

## Benefits After Migration

### Clearer Organization
- Final reports separate from working files
- Sprint research isolated but discoverable
- Parent index provides navigation

### Better Agent Performance
- Question refiner is faster (simplified)
- Sprint planner handles structure properly
- Knowledge builder knows where to write

### Improved User Experience
- Clear separation of concerns
- Easy to find deliverables
- Better research continuity

## Support

If you encounter issues during migration:
1. Check that you're in the correct project directory
2. Ensure you have write permissions
3. Verify no files are locked or in use
4. Review test results in Sprint 07 documentation

## Examples

### Before Migration
```
sprint-01-initial/
├── 01-plan/
├── 02-search/
├── 03-validate/
├── 04-iterate/
│   └── synthesis.md    # Report mixed with iteration
└── 99-artifacts/
```

### After Migration
```
sprint-01-initial/
├── 01-plan/
├── 02-search/
├── 03-validate/
├── 04-iterate/
│   └── synthesis.md    # Original preserved
├── 05-reports/         # NEW: Clear deliverables location
│   └── research-synthesis.md
└── 99-research/        # NEW: Sprint knowledge
    └── index.md
```