#!/bin/bash

# CLAUDE.md Configuration Rollback Script
# Sprint 11: CLAUDE.md Optimization
# Purpose: Rollback to a previous backup of CLAUDE.md configurations

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get backup directory parameter
BACKUP_DIR=$1
if [ -z "$BACKUP_DIR" ]; then
    echo -e "${RED}Error: Backup directory required${NC}"
    echo "Usage: $0 <backup-directory>"
    echo
    echo "Available backups:"
    ls -d "$HOME/GitHub/claude-projects"/.claude-backup-* 2>/dev/null || echo "  No backups found"
    exit 1
fi

# Check if backup directory exists
if [ ! -d "$BACKUP_DIR" ]; then
    echo -e "${RED}Error: Backup directory not found: $BACKUP_DIR${NC}"
    exit 1
fi

# Check for manifest
if [ ! -f "$BACKUP_DIR/MANIFEST.txt" ]; then
    echo -e "${YELLOW}Warning: No manifest found in backup directory${NC}"
    echo "This may not be a valid CLAUDE.md backup"
    read -p "Continue anyway? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Rollback cancelled"
        exit 1
    fi
fi

# Get the framework root directory
FRAMEWORK_ROOT="$HOME/GitHub/claude-projects"
if [ ! -d "$FRAMEWORK_ROOT" ]; then
    echo -e "${RED}Error: Framework root not found at $FRAMEWORK_ROOT${NC}"
    exit 1
fi

cd "$FRAMEWORK_ROOT"

echo -e "${BLUE}Rolling back CLAUDE.md configurations${NC}"
echo "Backup source: $BACKUP_DIR"
echo

# Display manifest if available
if [ -f "$BACKUP_DIR/MANIFEST.txt" ]; then
    echo "Backup information:"
    grep -E "Date:|Sprint:|Backup ID:" "$BACKUP_DIR/MANIFEST.txt"
    echo
fi

# Confirmation
echo -e "${YELLOW}⚠ This will overwrite current CLAUDE.md files!${NC}"
read -p "Are you sure you want to rollback? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Rollback cancelled"
    exit 1
fi

# Create pre-rollback backup
echo
echo "Creating pre-rollback backup..."
PRE_ROLLBACK_DIR=".claude-backup-pre-rollback-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$PRE_ROLLBACK_DIR"

# Backup current files before rollback
if [ -f "CLAUDE.md" ]; then
    cp "CLAUDE.md" "$PRE_ROLLBACK_DIR/"
    echo -e "${GREEN}✓${NC} Backed up current master CLAUDE.md"
fi

for domain_path in projects/*/; do
    if [ -d "$domain_path" ]; then
        domain_name=$(basename "$domain_path")

        if [ -f "$domain_path/CLAUDE.md" ] || [ -f "$domain_path/.claude/CLAUDE.md" ]; then
            mkdir -p "$PRE_ROLLBACK_DIR/projects/$domain_name"

            [ -f "$domain_path/CLAUDE.md" ] && cp "$domain_path/CLAUDE.md" "$PRE_ROLLBACK_DIR/projects/$domain_name/"

            if [ -f "$domain_path/.claude/CLAUDE.md" ]; then
                mkdir -p "$PRE_ROLLBACK_DIR/projects/$domain_name/.claude"
                cp "$domain_path/.claude/CLAUDE.md" "$PRE_ROLLBACK_DIR/projects/$domain_name/.claude/"
            fi

            echo -e "${GREEN}✓${NC} Backed up current $domain_name configuration"
        fi
    fi
done

echo "Pre-rollback backup saved to: $PRE_ROLLBACK_DIR"

# Perform rollback
echo
echo "Performing rollback..."

# Restore master CLAUDE.md
if [ -f "$BACKUP_DIR/CLAUDE.md" ]; then
    cp "$BACKUP_DIR/CLAUDE.md" CLAUDE.md
    echo -e "${GREEN}✓${NC} Restored master CLAUDE.md"
else
    echo -e "${YELLOW}⚠${NC} No master CLAUDE.md in backup"
fi

# Restore domain configurations
restored_count=0
for backup_domain in "$BACKUP_DIR/projects/"*/; do
    if [ -d "$backup_domain" ]; then
        domain_name=$(basename "$backup_domain")

        echo -n "  Restoring $domain_name... "

        # Restore domain-level CLAUDE.md
        if [ -f "$backup_domain/CLAUDE.md" ]; then
            mkdir -p "projects/$domain_name"
            cp "$backup_domain/CLAUDE.md" "projects/$domain_name/"
            restored_count=$((restored_count + 1))
        fi

        # Restore .claude/CLAUDE.md
        if [ -f "$backup_domain/.claude/CLAUDE.md" ]; then
            mkdir -p "projects/$domain_name/.claude"
            cp "$backup_domain/.claude/CLAUDE.md" "projects/$domain_name/.claude/"
            restored_count=$((restored_count + 1))
        fi

        echo -e "${GREEN}✓${NC}"
    fi
done

# Remove any STATUS.md files that were created during migration
echo
echo "Cleaning up migration artifacts..."
for domain_path in projects/*/; do
    if [ -f "$domain_path/STATUS.md" ]; then
        # Check if STATUS.md contains migration marker
        if grep -q "Migrated to optimized CLAUDE.md format" "$domain_path/STATUS.md" 2>/dev/null; then
            rm "$domain_path/STATUS.md"
            echo -e "${GREEN}✓${NC} Removed STATUS.md from $(basename "$domain_path")"
        fi
    fi
done

# Validate restoration
echo
echo "Validating restoration..."

validation_errors=0

# Check master CLAUDE.md
if [ -f "CLAUDE.md" ]; then
    if grep -q "Framework Version:" CLAUDE.md; then
        echo -e "${GREEN}✓${NC} Master CLAUDE.md validated"
    else
        echo -e "${YELLOW}⚠${NC} Master CLAUDE.md may be incomplete"
        validation_errors=$((validation_errors + 1))
    fi
else
    echo -e "${RED}✗${NC} Master CLAUDE.md not found"
    validation_errors=$((validation_errors + 1))
fi

# Check for at least one domain configuration
domain_count=$(find projects -name "CLAUDE.md" -type f | wc -l)
if [ "$domain_count" -gt 0 ]; then
    echo -e "${GREEN}✓${NC} Found $domain_count domain configuration(s)"
else
    echo -e "${YELLOW}⚠${NC} No domain configurations found"
fi

# Summary
echo
echo "=================================="
if [ "$validation_errors" -eq 0 ]; then
    echo -e "${GREEN}Rollback Complete!${NC}"
else
    echo -e "${YELLOW}Rollback Complete with Warnings${NC}"
fi
echo "=================================="
echo "Restored from: $BACKUP_DIR"
echo "Files restored: $((restored_count + 1))"
echo "Pre-rollback backup: $PRE_ROLLBACK_DIR"
echo
echo "Next steps:"
echo "1. Verify framework operations"
echo "2. Test domain detection"
echo "3. Check hook execution"
echo
if [ "$validation_errors" -gt 0 ]; then
    echo -e "${YELLOW}Note: Some validation warnings detected.${NC}"
    echo "Please verify framework functionality."
fi
echo