# MANIFEST Conflict Prevention Architecture

## The Problem
In our merged workspace, we have:
- **Development MANIFESTs** (controlling framework distribution)
- **User MANIFESTs** (controlling project-specific rules)
- Risk of overwrites when syncing between repositories

---

## Solution: Layered MANIFEST System

### 1. Three-Tier MANIFEST Hierarchy

```
claude-projects/
├── .claude/
│   └── MANIFEST.root.md           # [IMMUTABLE] Root framework rules
│
├── .manifest/                     # [PROTECTED] Distribution control
│   ├── framework.manifest.md      # Framework distribution rules
│   ├── builder.manifest.md        # Builder distribution rules
│   └── projects.manifest.lock     # Locked - no distribution allowed
│
└── projects/
    └── {domain}/
        └── .claude/
            └── MANIFEST.local.md   # [USER] Local workspace rules
```

### Hierarchy Rules
1. **ROOT** (highest priority) - Framework security rules
2. **DISTRIBUTION** (middle) - Repository-specific rules
3. **LOCAL** (lowest) - User workspace preferences

---

## 2. MANIFEST Naming Convention

Prevent overwrites through explicit naming:

```bash
# System MANIFESTs (protected, git-tracked)
MANIFEST.root.md          # Never modified by users
MANIFEST.framework.md     # Framework distribution
MANIFEST.builder.md       # Builder distribution
MANIFEST.projects.md      # Projects blocking rules

# User MANIFESTs (local, gitignored)
MANIFEST.local.md         # User's local rules
MANIFEST.workspace.md     # Workspace overrides
MANIFEST.override.md      # Temporary overrides
```

---

## 3. MANIFEST Merge Strategy

### The Merge Engine

```bash
#!/bin/bash
# manifest-merge-engine.sh

merge_manifests() {
    local output=".manifest/compiled.manifest"

    # Step 1: Start with ROOT (immutable)
    cp .claude/MANIFEST.root.md "$output"

    # Step 2: Layer distribution rules (if in dev mode)
    if [[ "$WORKSPACE_MODE" == "development" ]]; then
        append_manifest .manifest/framework.manifest.md "$output"
        append_manifest .manifest/builder.manifest.md "$output"
    fi

    # Step 3: Apply user's local rules (never overwrites system)
    if [[ -f "MANIFEST.local.md" ]]; then
        append_manifest MANIFEST.local.md "$output" "user"
    fi

    # Step 4: Compile and validate
    validate_manifest "$output"
}

append_manifest() {
    local source=$1
    local target=$2
    local scope=${3:-system}

    echo "# --- LAYER: $scope ---" >> "$target"

    # Parse and append, respecting hierarchy
    while read -r rule; do
        if ! conflicts_with_root "$rule"; then
            echo "$rule" >> "$target"
        else
            log_warning "Rule blocked by ROOT: $rule"
        fi
    done < "$source"
}
```

---

## 4. Gitignore Strategy

### Protected Files (git-tracked)
```gitignore
# .gitignore - These ARE tracked
!.claude/MANIFEST.root.md
!.manifest/*.manifest.md
!.manifest/*.lock
```

### User Files (git-ignored)
```gitignore
# These are NEVER tracked
MANIFEST.local.md
MANIFEST.workspace.md
MANIFEST.override.md
.manifest/compiled.manifest
.manifest/*.tmp
```

---

## 5. Workspace Mode Detection

### Automatic Mode Detection

```bash
#!/bin/bash
# detect-workspace-mode.sh

detect_mode() {
    # Check 1: Are we in a distribution workflow?
    if [[ -n "$GITHUB_WORKFLOW" ]]; then
        echo "distribution"
        return
    fi

    # Check 2: Do we have builder tools?
    if [[ -d ".claude/scripts" ]] && [[ -f ".manifest/builder.manifest.md" ]]; then
        echo "development"
        return
    fi

    # Check 3: Are we in a user project?
    if [[ -d "00-sprints" ]] || [[ -d "00-pm" ]]; then
        echo "user-project"
        return
    fi

    echo "standard"
}

WORKSPACE_MODE=$(detect_mode)
export WORKSPACE_MODE
```

---

## 6. Conflict Resolution Rules

### Priority Matrix

| Conflict Type | ROOT | DISTRIBUTION | LOCAL | Resolution |
|--------------|------|--------------|-------|------------|
| Security block | ✅ | ❌ | ❌ | ROOT wins |
| Distribution target | ✅ | ✅ | ❌ | DISTRIBUTION wins |
| Local preference | ✅ | ❌ | ✅ | LOCAL applies |
| New rule | ❌ | ❌ | ✅ | LOCAL accepted |

### Examples

```yaml
# MANIFEST.root.md (ALWAYS WINS)
block:
  - pattern: "**/00-sprints/**"  # This can NEVER be overridden
  - pattern: "**/*secret*"

# MANIFEST.framework.md (DISTRIBUTION)
push:
  - pattern: "framework-*"
    targets: ["builder", "projects"]

# MANIFEST.local.md (USER)
local:
  - disable: "auto-sync"         # Only affects local behavior
  - workspace: "development"
```

---

## 7. Sync Protection Mechanism

### Pre-Sync Validation

```bash
#!/bin/bash
# pre-sync-validate.sh

before_sync() {
    # Create backup
    backup_manifests

    # Compile current state
    compile_manifests

    # Simulate merge
    simulate_incoming_changes

    # Check for conflicts
    if detect_manifest_conflicts; then
        echo "⚠️  MANIFEST conflict detected!"
        echo "Options:"
        echo "1. Keep local (skip incoming MANIFEST changes)"
        echo "2. Accept remote (backup local to MANIFEST.local.backup)"
        echo "3. Merge manually (open merge tool)"

        read -p "Choice [1-3]: " choice
        handle_conflict_resolution "$choice"
    fi
}
```

### Post-Sync Recovery

```bash
#!/bin/bash
# post-sync-recovery.sh

after_sync() {
    # Verify MANIFESTs intact
    if ! validate_manifest_integrity; then
        echo "❌ MANIFEST corruption detected"
        restore_manifest_backup
    fi

    # Reapply local preferences
    if [[ -f "MANIFEST.local.md" ]]; then
        reapply_local_manifest
    fi

    # Log sync event
    log_manifest_sync
}
```

---

## 8. Version Control Strategy

### Separate Branches for MANIFESTs

```bash
# Distribution branch (protected)
distribution/main
  └── .manifest/*.manifest.md  # Official distribution rules

# Development branch
development/main
  └── .manifest/*.manifest.md  # Dev distribution rules
  └── MANIFEST.local.md        # Not committed

# User branches
feature/user-work
  └── MANIFEST.local.md        # Not committed
  └── Project files
```

### Merge Strategy

```bash
# .git/config
[merge "manifest"]
    name = "MANIFEST merge driver"
    driver = .claude/scripts/manifest-merge-driver.sh %O %A %B %L

# .gitattributes
.manifest/*.manifest.md merge=manifest
MANIFEST.root.md merge=ours  # Always keep local ROOT
```

---

## 9. MANIFEST Validation Hooks

### Git Hooks

```bash
#!/bin/bash
# .git/hooks/pre-commit

# Prevent committing user MANIFESTs
if git diff --cached --name-only | grep -E "MANIFEST\.(local|workspace|override)\.md"; then
    echo "❌ Cannot commit user MANIFESTs"
    exit 1
fi

# Validate system MANIFESTs
for manifest in $(git diff --cached --name-only | grep "\.manifest\.md$"); do
    if ! validate_manifest_syntax "$manifest"; then
        echo "❌ Invalid MANIFEST syntax: $manifest"
        exit 1
    fi
done
```

---

## 10. User Experience

### Simple Commands for Users

```bash
# Check MANIFEST status
./manifest status
> ROOT: Protected ✅
> DISTRIBUTION: Active (development mode) ✅
> LOCAL: Applied ✅
> No conflicts detected

# View effective rules
./manifest show
> Showing compiled rules (3 layers merged)
> ...

# Add local rule
./manifest add-local --block="my-private-folder/*"
> Added to MANIFEST.local.md

# Test distribution
./manifest test --file="framework-util.sh"
> Would distribute to: builder, projects
> Blocked by: none
> Status: ALLOWED ✅

# Backup MANIFESTs
./manifest backup
> Backed up to .manifest/backup/2025-09-19/
```

---

## Summary

This architecture prevents MANIFEST overwrites through:

1. **Explicit naming** - Different names for different purposes
2. **Layered hierarchy** - ROOT → DISTRIBUTION → LOCAL
3. **Smart merging** - Respects priorities, prevents conflicts
4. **Git protection** - System tracked, user ignored
5. **Validation hooks** - Catches issues before they occur
6. **Backup/restore** - Always recoverable
7. **Clear separation** - Dev vs user workspace detection
8. **Conflict resolution** - Interactive when needed
9. **Version control** - Merge drivers and strategies
10. **Simple UX** - Easy commands for users

The system ensures that development distribution rules and user workspace preferences coexist without conflicts.