#!/bin/bash

# Domain Migration Script
# Sprint 11: CLAUDE.md Optimization
# Purpose: Migrate a domain from old CLAUDE.md format to new optimized format

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get domain parameter
DOMAIN=$1
if [ -z "$DOMAIN" ]; then
    echo -e "${RED}Error: Domain name required${NC}"
    echo "Usage: $0 <domain-name>"
    echo "Example: $0 deep-research"
    exit 1
fi

# Get the framework root directory
FRAMEWORK_ROOT="$HOME/GitHub/claude-projects"
if [ ! -d "$FRAMEWORK_ROOT" ]; then
    echo -e "${RED}Error: Framework root not found at $FRAMEWORK_ROOT${NC}"
    exit 1
fi

cd "$FRAMEWORK_ROOT"

DOMAIN_PATH="projects/$DOMAIN"

# Check if domain exists
if [ ! -d "$DOMAIN_PATH" ]; then
    echo -e "${RED}Error: Domain '$DOMAIN' not found at $DOMAIN_PATH${NC}"
    exit 1
fi

echo -e "${BLUE}Migrating domain: $DOMAIN${NC}"
echo "Domain path: $DOMAIN_PATH"
echo

# Find existing CLAUDE.md
OLD_FILE=""
if [ -f "$DOMAIN_PATH/CLAUDE.md" ]; then
    OLD_FILE="$DOMAIN_PATH/CLAUDE.md"
    echo "Found CLAUDE.md at domain root"
elif [ -f "$DOMAIN_PATH/.claude/CLAUDE.md" ]; then
    OLD_FILE="$DOMAIN_PATH/.claude/CLAUDE.md"
    echo "Found CLAUDE.md in .claude directory"
else
    echo -e "${YELLOW}Warning: No existing CLAUDE.md found for domain '$DOMAIN'${NC}"
    echo "Creating new configuration from template..."
fi

# Extract information from old file if it exists
if [ -n "$OLD_FILE" ]; then
    echo
    echo "Extracting information from existing CLAUDE.md..."

    # Try to extract current sprint info
    CURRENT_SPRINT=$(grep -A2 "Current Sprint" "$OLD_FILE" 2>/dev/null | grep "Sprint" | head -1 || echo "")
    ACTIVE_PROJECTS=$(grep -A5 "## Projects" "$OLD_FILE" 2>/dev/null | grep "^- " || echo "")

    echo -e "${GREEN}✓${NC} Information extracted"
fi

# Determine domain type and registry
DOMAIN_TYPE="user"
REGISTRY="public"

# Special cases
if [[ "$DOMAIN" == "claude-projects-development" ]]; then
    DOMAIN_TYPE="framework"
    REGISTRY="private"
elif [[ "$DOMAIN" == "framework" ]]; then
    DOMAIN_TYPE="framework"
    REGISTRY="public"
fi

# Determine output style name
OUTPUT_STYLE="$DOMAIN"
if [[ "$DOMAIN" == "claude-projects-development" ]]; then
    OUTPUT_STYLE="claude-projects-builder"
fi

# Create new minimal CLAUDE.md
echo
echo "Creating new minimal CLAUDE.md..."

# Capitalize first letter of domain for title
DOMAIN_TITLE=$(echo "$DOMAIN" | sed 's/^./\U&/; s/-/ /g; s/ ./\U&/g')

cat > "$DOMAIN_PATH/CLAUDE.md" << EOF
# $DOMAIN_TITLE Domain Configuration

**Domain**: $DOMAIN
**Style**: $OUTPUT_STYLE
**Version**: 4.0
**Type**: $DOMAIN_TYPE
**Registry**: $REGISTRY

See STATUS.md for project state and sprint tracking
EOF

echo -e "${GREEN}✓${NC} Created new minimal CLAUDE.md (8 lines)"

# Create STATUS.md
echo
echo "Creating STATUS.md for state tracking..."

# Get current date
CURRENT_DATE=$(date +%Y-%m-%d)

cat > "$DOMAIN_PATH/STATUS.md" << EOF
# $DOMAIN_TITLE Status

## Active Sprint
- **Number**: TBD
- **Name**: TBD
- **Phase**: TBD
- **Started**: TBD

## Projects

### Active
| Project | Description | Sprint | Status |
|---------|------------|--------|--------|
| TBD | To be updated | - | - |

### Archived
| Project | Completed | Final Sprint |
|---------|-----------|--------------|
| - | - | - |

## Recent Changes

### Migration ($CURRENT_DATE)
- Migrated to optimized CLAUDE.md format (Version 4.0)
- Created STATUS.md for state tracking
- Separated configuration from state

## Known Issues

| Issue | Impact | Workaround | Sprint |
|-------|--------|------------|--------|
| None | - | - | - |

## Hook Configuration

Using standard framework hooks plus domain-specific hooks.
See .claude/hooks/ for implementations.

---

*Note: This file tracks domain state and is NOT sent to Claude Code.*
*Configuration is in CLAUDE.md*
EOF

# Add extracted information if available
if [ -n "$CURRENT_SPRINT" ]; then
    echo >> "$DOMAIN_PATH/STATUS.md"
    echo "## Previous Sprint Information" >> "$DOMAIN_PATH/STATUS.md"
    echo "$CURRENT_SPRINT" >> "$DOMAIN_PATH/STATUS.md"
fi

if [ -n "$ACTIVE_PROJECTS" ]; then
    echo >> "$DOMAIN_PATH/STATUS.md"
    echo "## Previous Project List" >> "$DOMAIN_PATH/STATUS.md"
    echo "$ACTIVE_PROJECTS" >> "$DOMAIN_PATH/STATUS.md"
fi

echo -e "${GREEN}✓${NC} Created STATUS.md for state tracking"

# Create backup of old file if it exists
if [ -n "$OLD_FILE" ]; then
    BACKUP_NAME="${OLD_FILE}.backup-$(date +%Y%m%d-%H%M%S)"
    cp "$OLD_FILE" "$BACKUP_NAME"
    echo
    echo -e "${GREEN}✓${NC} Old CLAUDE.md backed up to:"
    echo "  $BACKUP_NAME"
fi

# Summary
echo
echo "=================================="
echo -e "${GREEN}Migration Complete!${NC}"
echo "=================================="
echo "Domain: $DOMAIN"
echo "New files created:"
echo "  - $DOMAIN_PATH/CLAUDE.md (8 lines)"
echo "  - $DOMAIN_PATH/STATUS.md (state tracking)"
echo
echo "Configuration:"
echo "  Domain Type: $DOMAIN_TYPE"
echo "  Registry: $REGISTRY"
echo "  Output Style: $OUTPUT_STYLE"
echo
echo "Next steps:"
echo "1. Review the new files"
echo "2. Update STATUS.md with current project information"
echo "3. Test domain operations"
echo "4. Remove backup file once validated"
echo