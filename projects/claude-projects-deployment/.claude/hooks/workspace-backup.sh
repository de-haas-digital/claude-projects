#!/bin/bash
# workspace-backup.sh
# Purpose: Create automatic backups of critical workspace files
# Part of: Claude Projects DevOps Protection System

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${1}${2}${NC}" >&2
}

# Configuration
BACKUP_ROOT="${CLAUDE_BACKUP_ROOT:-$HOME/.claude-backups}"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="$BACKUP_ROOT/$TIMESTAMP"
LATEST_LINK="$BACKUP_ROOT/latest"

# Paths to backup (based on MANIFEST files)
FRAMEWORK_ITEMS=(
    ".obsidian"
    "ops"
    "CLAUDE.md"
    ".mcp.json"
)

BUILDER_ITEMS=(
    ".claude/agents"
    ".claude/scripts"
    ".claude/hooks"
    ".claude/output-styles"
    ".claude/commands"
    ".claude/settings.json"
)

PROJECT_ITEMS=(
    "projects"
)

# Function to get size of item
get_size() {
    local item="$1"
    if [[ -e "$item" ]]; then
        du -sh "$item" 2>/dev/null | cut -f1
    else
        echo "0"
    fi
}

# Function to backup a single item
backup_item() {
    local item="$1"
    local category="$2"

    if [[ ! -e "$item" ]]; then
        return 1
    fi

    local dest_dir="$BACKUP_DIR/$category"
    mkdir -p "$dest_dir"

    local size=$(get_size "$item")
    log "$NC" "  📁 $item ($size)"

    if cp -R "$item" "$dest_dir/" 2>/dev/null; then
        return 0
    else
        log "$YELLOW" "    ⚠️  Failed to backup $item"
        return 1
    fi
}

# Function to create restore script
create_restore_script() {
    cat > "$BACKUP_DIR/restore.sh" << 'EOF'
#!/bin/bash
# Restore script for Claude Projects workspace backup

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$(pwd)}"

echo "🔄 Restoring backup from: $SCRIPT_DIR"
echo "📍 Target directory: $TARGET_DIR"
echo ""

# Ask for confirmation
read -p "⚠️  This will overwrite existing files. Continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Restore cancelled."
    exit 1
fi

# Restore framework items
if [[ -d "$SCRIPT_DIR/framework" ]]; then
    echo "Restoring framework items..."
    cp -R "$SCRIPT_DIR/framework/"* "$TARGET_DIR/" 2>/dev/null || true
fi

# Restore builder items
if [[ -d "$SCRIPT_DIR/builder" ]]; then
    echo "Restoring builder items..."
    for item in "$SCRIPT_DIR/builder/"*; do
        if [[ -d "$item" ]]; then
            dest="$TARGET_DIR/.claude/$(basename "$item")"
            mkdir -p "$(dirname "$dest")"
            cp -R "$item" "$dest" 2>/dev/null || true
        elif [[ -f "$item" ]]; then
            cp "$item" "$TARGET_DIR/.claude/" 2>/dev/null || true
        fi
    done
fi

# Restore project items
if [[ -d "$SCRIPT_DIR/projects" ]]; then
    echo "Restoring project items..."
    cp -R "$SCRIPT_DIR/projects" "$TARGET_DIR/" 2>/dev/null || true
fi

echo "✅ Restore complete!"
echo ""
echo "💡 Tip: Run 'git status' to see what changed"
EOF

    chmod +x "$BACKUP_DIR/restore.sh"
}

# Function to create backup summary
create_summary() {
    local total_size=$(du -sh "$BACKUP_DIR" 2>/dev/null | cut -f1)

    cat > "$BACKUP_DIR/BACKUP_INFO.md" << EOF
# Claude Projects Workspace Backup

**Created**: $(date '+%Y-%m-%d %H:%M:%S')
**Total Size**: $total_size
**Location**: $BACKUP_DIR

## Contents

### Framework Items
$(for item in "${FRAMEWORK_ITEMS[@]}"; do
    if [[ -e "$BACKUP_DIR/framework/$(basename "$item")" ]]; then
        echo "- ✅ $item"
    fi
done)

### Builder Items
$(for item in "${BUILDER_ITEMS[@]}"; do
    local base=$(basename "$item")
    if [[ -e "$BACKUP_DIR/builder/$base" ]]; then
        echo "- ✅ $item"
    fi
done)

### Project Items
$(for item in "${PROJECT_ITEMS[@]}"; do
    if [[ -e "$BACKUP_DIR/projects" ]]; then
        echo "- ✅ $item"
    fi
done)

## Restore Instructions

To restore this backup:

\`\`\`bash
# Option 1: Use the restore script
$BACKUP_DIR/restore.sh

# Option 2: Restore to a specific directory
$BACKUP_DIR/restore.sh /path/to/target

# Option 3: Manual restore
cp -R $BACKUP_DIR/framework/* /target/
cp -R $BACKUP_DIR/builder/* /target/.claude/
cp -R $BACKUP_DIR/projects /target/
\`\`\`

## Git Information

Current branch: $(git branch --show-current 2>/dev/null || echo "unknown")
Last commit: $(git log -1 --format="%h %s" 2>/dev/null || echo "unknown")
EOF
}

# Main backup function
perform_backup() {
    log "$BLUE" "🔐 Claude Projects Workspace Backup"
    log "$NC" "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Create backup directory
    mkdir -p "$BACKUP_DIR"

    # Backup framework items
    log "$GREEN" "\n📦 Backing up Framework items:"
    local framework_count=0
    for item in "${FRAMEWORK_ITEMS[@]}"; do
        if backup_item "$item" "framework"; then
            ((framework_count++))
        fi
    done

    # Backup builder items
    log "$GREEN" "\n📦 Backing up Builder items:"
    local builder_count=0
    for item in "${BUILDER_ITEMS[@]}"; do
        if backup_item "$item" "builder"; then
            ((builder_count++))
        fi
    done

    # Backup project items
    log "$GREEN" "\n📦 Backing up Project items:"
    local project_count=0
    for item in "${PROJECT_ITEMS[@]}"; do
        if backup_item "$item" "projects"; then
            ((project_count++))
        fi
    done

    # Create restore script
    create_restore_script

    # Create backup summary
    create_summary

    # Update latest symlink
    ln -sfn "$BACKUP_DIR" "$LATEST_LINK"

    # Summary
    local total_items=$((framework_count + builder_count + project_count))
    local total_size=$(du -sh "$BACKUP_DIR" 2>/dev/null | cut -f1)

    log "$NC" "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    log "$GREEN" "✅ Backup Complete!"
    log "$NC" "📍 Location: $BACKUP_DIR"
    log "$NC" "📊 Items backed up: $total_items"
    log "$NC" "💾 Total size: $total_size"
    log "$NC" "🔧 Restore script: $BACKUP_DIR/restore.sh"
    log "$NC" "🔗 Latest backup: $LATEST_LINK"

    # Return backup directory path
    echo "$BACKUP_DIR"
}

# Cleanup old backups (keep last N)
cleanup_old_backups() {
    local keep_count="${CLAUDE_BACKUP_KEEP:-10}"

    if [[ -d "$BACKUP_ROOT" ]]; then
        local backup_count=$(find "$BACKUP_ROOT" -maxdepth 1 -type d -name "20*" | wc -l)

        if [[ $backup_count -gt $keep_count ]]; then
            log "$YELLOW" "\n🧹 Cleaning up old backups (keeping last $keep_count)..."

            # Get list of backups to delete (oldest first)
            local to_delete=$(find "$BACKUP_ROOT" -maxdepth 1 -type d -name "20*" | sort | head -n $((backup_count - keep_count)))

            for backup in $to_delete; do
                log "$NC" "  Removing: $(basename "$backup")"
                rm -rf "$backup"
            done
        fi
    fi
}

# Main execution
main() {
    # Check if we're in a git repository
    if ! git rev-parse --git-dir &>/dev/null; then
        log "$YELLOW" "⚠️  Warning: Not in a git repository"
    fi

    # Perform backup
    BACKUP_PATH=$(perform_backup)

    # Cleanup old backups
    cleanup_old_backups

    # Exit with success
    exit 0
}

# Run main function
main "$@"