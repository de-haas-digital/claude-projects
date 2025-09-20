#!/bin/bash

# CLAUDE.md Configuration Backup Script
# Sprint 11: CLAUDE.md Optimization
# Purpose: Create complete backup of all CLAUDE.md files before migration

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Get the framework root directory
FRAMEWORK_ROOT="$HOME/GitHub/claude-projects"
if [ ! -d "$FRAMEWORK_ROOT" ]; then
    echo -e "${RED}Error: Framework root not found at $FRAMEWORK_ROOT${NC}"
    exit 1
fi

cd "$FRAMEWORK_ROOT"

# Create backup directory with timestamp
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="$FRAMEWORK_ROOT/.claude-backup-sprint11-$TIMESTAMP"

echo -e "${GREEN}Creating CLAUDE.md backup...${NC}"
echo "Backup directory: $BACKUP_DIR"
echo

mkdir -p "$BACKUP_DIR"

# Backup master CLAUDE.md
if [ -f "CLAUDE.md" ]; then
    cp "CLAUDE.md" "$BACKUP_DIR/"
    echo -e "${GREEN}✓${NC} Backed up master CLAUDE.md"
else
    echo -e "${YELLOW}⚠${NC} Master CLAUDE.md not found"
fi

# Backup domain configurations
echo
echo "Backing up domain configurations..."

for domain_path in projects/*/; do
    if [ -d "$domain_path" ]; then
        domain_name=$(basename "$domain_path")
        echo -n "  Processing $domain_name... "

        # Create domain backup directory
        mkdir -p "$BACKUP_DIR/projects/$domain_name"

        backed_up=false

        # Check for domain-level CLAUDE.md
        if [ -f "$domain_path/CLAUDE.md" ]; then
            cp "$domain_path/CLAUDE.md" "$BACKUP_DIR/projects/$domain_name/"
            backed_up=true
        fi

        # Check for .claude/CLAUDE.md
        if [ -f "$domain_path/.claude/CLAUDE.md" ]; then
            mkdir -p "$BACKUP_DIR/projects/$domain_name/.claude"
            cp "$domain_path/.claude/CLAUDE.md" "$BACKUP_DIR/projects/$domain_name/.claude/"
            backed_up=true
        fi

        if [ "$backed_up" = true ]; then
            echo -e "${GREEN}✓${NC}"
        else
            echo -e "${YELLOW}no CLAUDE.md found${NC}"
        fi
    fi
done

# Create backup manifest
echo
echo "Creating backup manifest..."

cat > "$BACKUP_DIR/MANIFEST.txt" << EOF
CLAUDE.md Backup Manifest
========================
Date: $(date)
Sprint: 11 - CLAUDE.md Optimization
Backup ID: sprint11-$TIMESTAMP

Files Backed Up:
EOF

# List all backed up files
find "$BACKUP_DIR" -name "*.md" -type f | while read -r file; do
    rel_path="${file#$BACKUP_DIR/}"
    echo "  - $rel_path" >> "$BACKUP_DIR/MANIFEST.txt"
done

# Count statistics
TOTAL_FILES=$(find "$BACKUP_DIR" -name "*.md" -type f | wc -l)
TOTAL_SIZE=$(du -sh "$BACKUP_DIR" | cut -f1)

cat >> "$BACKUP_DIR/MANIFEST.txt" << EOF

Statistics:
  Total files: $TOTAL_FILES
  Total size: $TOTAL_SIZE

To restore from this backup, run:
  ./rollback-claude-configs.sh $BACKUP_DIR
EOF

# Create symlink to latest backup
ln -sfn "$BACKUP_DIR" "$FRAMEWORK_ROOT/.claude-backup-latest"

# Summary
echo
echo "=================================="
echo -e "${GREEN}Backup Complete!${NC}"
echo "=================================="
echo "Backup location: $BACKUP_DIR"
echo "Total files backed up: $TOTAL_FILES"
echo "Total backup size: $TOTAL_SIZE"
echo
echo "Latest backup symlink: .claude-backup-latest"
echo
echo "To restore from this backup, run:"
echo "  ./rollback-claude-configs.sh $BACKUP_DIR"
echo