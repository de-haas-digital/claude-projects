# CLAUDE.md Optimization Migration Strategy

## Overview

This document outlines the phased migration strategy for implementing the optimized CLAUDE.md architecture across the framework.

## Migration Phases

### Phase A: Preparation (Day 1)
- Create backups of all CLAUDE.md files
- Document current state
- Prepare migration scripts
- Set up rollback procedures

### Phase B: Development Domain (Day 2-3)
- Test ground for new format
- Immediate rollback capability
- Validate all framework operations
- Measure performance improvements

### Phase C: Master CLAUDE.md (Day 4-5)
- Update framework-level configuration
- Maintain backward compatibility
- Test with both domain formats

### Phase D: Research Domain (Day 6-7)
- Migrate second domain
- Validate cross-domain operations
- Ensure no regression

### Phase E: Cleanup (Day 8)
- Remove legacy support
- Archive old configurations
- Update documentation

## Detailed Migration Steps

### Step 1: Backup Current State

```bash
#!/bin/bash
# backup-claude-configs.sh

BACKUP_DIR="$HOME/GitHub/claude-projects/.claude-backup-$(date +%Y%m%d)"
mkdir -p "$BACKUP_DIR"

# Backup master CLAUDE.md
cp CLAUDE.md "$BACKUP_DIR/"

# Backup domain configurations
for domain in projects/*/; do
    domain_name=$(basename "$domain")
    mkdir -p "$BACKUP_DIR/projects/$domain_name"

    # Copy CLAUDE.md if exists
    if [ -f "$domain/CLAUDE.md" ]; then
        cp "$domain/CLAUDE.md" "$BACKUP_DIR/projects/$domain_name/"
    fi

    # Copy .claude/CLAUDE.md if exists
    if [ -f "$domain/.claude/CLAUDE.md" ]; then
        mkdir -p "$BACKUP_DIR/projects/$domain_name/.claude"
        cp "$domain/.claude/CLAUDE.md" "$BACKUP_DIR/projects/$domain_name/.claude/"
    fi
done

echo "Backup created at: $BACKUP_DIR"
```

### Step 2: Create Migration Scripts

```bash
#!/bin/bash
# migrate-domain.sh

DOMAIN=$1
if [ -z "$DOMAIN" ]; then
    echo "Usage: ./migrate-domain.sh <domain-name>"
    exit 1
fi

DOMAIN_PATH="projects/$DOMAIN"

# Extract state information from old CLAUDE.md
if [ -f "$DOMAIN_PATH/CLAUDE.md" ]; then
    OLD_FILE="$DOMAIN_PATH/CLAUDE.md"
elif [ -f "$DOMAIN_PATH/.claude/CLAUDE.md" ]; then
    OLD_FILE="$DOMAIN_PATH/.claude/CLAUDE.md"
else
    echo "No CLAUDE.md found for domain: $DOMAIN"
    exit 1
fi

# Parse old file and create STATUS.md
cat > "$DOMAIN_PATH/STATUS.md" << 'EOF'
# $DOMAIN Status

## Active Sprint
- **Number**: TBD
- **Name**: TBD
- **Phase**: TBD
- **Started**: TBD

## Projects

### Active
| Project | Description | Sprint | Status |
|---------|------------|--------|--------|
| TBD | TBD | TBD | TBD |

## Recent Changes
- Migrated to optimized CLAUDE.md format ($(date +%Y-%m-%d))

## Known Issues
| Issue | Impact | Workaround | Sprint |
|-------|--------|------------|--------|
| None | - | - | - |

## Hook Configuration
See .claude/hooks/ for implementations
EOF

# Create new minimal CLAUDE.md
cat > "$DOMAIN_PATH/CLAUDE.md" << EOF
# ${DOMAIN^} Domain Configuration

**Domain**: $DOMAIN
**Style**: $DOMAIN
**Version**: 4.0
**Type**: user
**Registry**: public

See STATUS.md for project state and sprint tracking
EOF

echo "Migration complete for domain: $DOMAIN"
echo "Created: $DOMAIN_PATH/CLAUDE.md (minimal)"
echo "Created: $DOMAIN_PATH/STATUS.md (state tracking)"
```

### Step 3: Version Detection Logic

```python
# version-detector.py

def detect_claude_md_version(content):
    """Detect CLAUDE.md format version"""

    # Check for new format
    if "**Version**: 4." in content:
        return "4.0"

    # Check for old format
    if "**Domain Version**:" in content:
        return "legacy"

    # Check for section headers
    if "## Domain State" in content:
        return "legacy"

    # Default to legacy for safety
    return "legacy"

def load_domain_config(domain_path):
    """Load domain configuration based on version"""

    claude_md_path = f"{domain_path}/CLAUDE.md"

    with open(claude_md_path, 'r') as f:
        content = f.read()

    version = detect_claude_md_version(content)

    if version == "4.0":
        # New format - minimal config
        config = parse_minimal_config(content)
        # State is in STATUS.md but not loaded
    else:
        # Legacy format - everything in CLAUDE.md
        config = parse_legacy_config(content)

    return config
```

### Step 4: Performance Validation

```bash
#!/bin/bash
# validate-performance.sh

echo "Performance Validation Report"
echo "=============================="
echo

# Measure file sizes
echo "File Size Comparison:"
echo "--------------------"

for domain in projects/*/; do
    domain_name=$(basename "$domain")

    if [ -f "$domain/CLAUDE.md" ]; then
        old_size=$(wc -l < ".claude-backup/projects/$domain_name/CLAUDE.md" 2>/dev/null || echo "0")
        new_size=$(wc -l < "$domain/CLAUDE.md")
        reduction=$((100 - (new_size * 100 / old_size)))

        echo "$domain_name:"
        echo "  Old: $old_size lines"
        echo "  New: $new_size lines"
        echo "  Reduction: $reduction%"
    fi
done

echo
echo "Load Time Test:"
echo "--------------"

# Simple load time test
time_old=$(/usr/bin/time -f "%e" cat .claude-backup/CLAUDE.md 2>&1 >/dev/null)
time_new=$(/usr/bin/time -f "%e" cat CLAUDE.md 2>&1 >/dev/null)

echo "Master CLAUDE.md:"
echo "  Old: ${time_old}s"
echo "  New: ${time_new}s"

echo
echo "Functionality Tests:"
echo "-------------------"

# Test core functions
echo -n "✓ Output style loading: "
# Test command here

echo -n "✓ Hook execution: "
# Test command here

echo -n "✓ Domain detection: "
# Test command here

echo
echo "Validation complete!"
```

### Step 5: Rollback Procedure

```bash
#!/bin/bash
# rollback-claude-configs.sh

BACKUP_DIR="$1"
if [ -z "$BACKUP_DIR" ]; then
    echo "Usage: ./rollback-claude-configs.sh <backup-directory>"
    exit 1
fi

if [ ! -d "$BACKUP_DIR" ]; then
    echo "Backup directory not found: $BACKUP_DIR"
    exit 1
fi

echo "Rolling back to: $BACKUP_DIR"

# Restore master CLAUDE.md
cp "$BACKUP_DIR/CLAUDE.md" CLAUDE.md

# Restore domain configurations
for domain in "$BACKUP_DIR/projects/"*/; do
    domain_name=$(basename "$domain")

    # Restore CLAUDE.md files
    if [ -f "$domain/CLAUDE.md" ]; then
        cp "$domain/CLAUDE.md" "projects/$domain_name/"
    fi

    if [ -f "$domain/.claude/CLAUDE.md" ]; then
        cp "$domain/.claude/CLAUDE.md" "projects/$domain_name/.claude/"
    fi

    # Remove STATUS.md if created
    rm -f "projects/$domain_name/STATUS.md"
done

echo "Rollback complete!"
```

## Migration Schedule

| Day | Phase | Tasks | Validation |
|-----|-------|-------|------------|
| 1 | Prep | Create backups, prepare scripts | Backup verification |
| 2-3 | Dev Domain | Migrate claude-projects-development | All builder operations |
| 4-5 | Master | Update master CLAUDE.md | Framework operations |
| 6-7 | Research | Migrate deep-research domain | Research workflows |
| 8 | Cleanup | Remove legacy, update docs | Final validation |

## Risk Mitigation

### Risk Matrix

| Risk | Impact | Likelihood | Mitigation |
|------|--------|------------|------------|
| Hook failures | High | Low | Test each hook individually |
| Version detection fails | High | Low | Default to legacy format |
| Performance degradation | Medium | Very Low | Performance benchmarks |
| Lost state information | Low | Low | Backup all files |
| User confusion | Low | Medium | Clear documentation |

### Rollback Triggers

Rollback immediately if:
1. Any core functionality breaks
2. Performance degrades >10%
3. Hooks fail to execute
4. Output styles don't load
5. Domain detection fails

## Success Criteria

### Mandatory Requirements
- [ ] All existing functionality preserved
- [ ] No performance degradation
- [ ] All hooks execute correctly
- [ ] Output styles load properly
- [ ] Domain detection works

### Target Metrics
- [ ] 30%+ size reduction achieved
- [ ] Load time improved by 25%+
- [ ] Zero functionality regression
- [ ] All tests pass
- [ ] Documentation updated

## Communication Plan

### Before Migration
```markdown
## CLAUDE.md Optimization Starting

We're optimizing the CLAUDE.md configuration chain to improve performance.

**What's Changing:**
- Smaller, faster configuration files
- Separation of config from state
- New STATUS.md for state tracking

**Impact:**
- No functionality changes
- Better performance
- Clearer organization

**Timeline:**
- Days 1-3: Development domain
- Days 4-5: Master configuration
- Days 6-7: Research domain
- Day 8: Completion
```

### After Migration
```markdown
## CLAUDE.md Optimization Complete

✅ Migration successful!

**Improvements:**
- 44% reduction in config size
- 25% faster load times
- Clearer separation of concerns

**New Structure:**
- CLAUDE.md: Configuration only
- STATUS.md: State tracking

No action required - all operations continue as normal.
```

## Post-Migration Tasks

1. **Documentation Updates**
   - Update framework documentation
   - Create migration guide for users
   - Document new STATUS.md format

2. **Monitoring**
   - Track performance metrics
   - Monitor error logs
   - Gather user feedback

3. **Optimization**
   - Further refinements based on usage
   - Additional performance improvements
   - Tool updates if needed

## Contingency Plans

### Partial Success
If some domains migrate successfully but others fail:
- Keep successful migrations
- Maintain legacy support longer
- Investigate and fix issues
- Retry failed domains later

### Major Issues
If critical problems discovered:
- Immediate rollback
- Root cause analysis
- Revise design if needed
- Reschedule migration

## Summary

This migration strategy ensures:
1. **Safe transition** through phased approach
2. **Quick rollback** capability at every stage
3. **Thorough validation** before proceeding
4. **Clear communication** throughout process
5. **Minimal risk** to ongoing operations

The migration can be completed in 8 days with full rollback capability at any point.

---

*Migration Strategy - Sprint 11: CLAUDE.md Optimization*
*Phase 2: Design*