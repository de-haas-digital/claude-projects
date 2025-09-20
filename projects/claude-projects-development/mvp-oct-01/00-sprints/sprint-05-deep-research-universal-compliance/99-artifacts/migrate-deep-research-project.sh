#!/bin/bash

# migrate-deep-research-project.sh
# Migrates legacy deep-research projects to universal sprint-based structure
# Usage: ./migrate-deep-research-project.sh /path/to/project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check arguments
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No project path provided${NC}"
    echo "Usage: $0 /path/to/deep-research/project"
    exit 1
fi

PROJECT_PATH="$1"
PROJECT_NAME=$(basename "$PROJECT_PATH")

# Validate project exists
if [ ! -d "$PROJECT_PATH" ]; then
    echo -e "${RED}Error: Project directory does not exist: $PROJECT_PATH${NC}"
    exit 1
fi

echo -e "${BLUE}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}  Deep Research Project Migration to Universal Structure${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${YELLOW}Project:${NC} $PROJECT_NAME"
echo -e "${YELLOW}Path:${NC} $PROJECT_PATH"
echo ""

# Check if already migrated
if [ -d "$PROJECT_PATH/00-sprints" ]; then
    echo -e "${GREEN}✓ Project already has 00-sprints directory${NC}"
    echo -e "${YELLOW}Checking if migration is needed...${NC}"

    # Check if old structure still exists
    if [ ! -d "$PROJECT_PATH/01-plan" ] && [ ! -d "$PROJECT_PATH/02-search" ]; then
        echo -e "${GREEN}✓ Project appears to be already migrated${NC}"
        exit 0
    fi
fi

# Detect legacy structure
echo -e "${YELLOW}Detecting legacy structure...${NC}"
LEGACY_DIRS=()
for dir in 01-plan 02-search 03-validate 04-iterate; do
    if [ -d "$PROJECT_PATH/$dir" ]; then
        LEGACY_DIRS+=("$dir")
        echo -e "  Found: $dir/"
    fi
done

if [ ${#LEGACY_DIRS[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ No legacy directories found. Creating new sprint structure...${NC}"
else
    echo -e "${YELLOW}Found ${#LEGACY_DIRS[@]} legacy directories to migrate${NC}"
fi

# Create backup
BACKUP_DIR="$PROJECT_PATH/.backup-$(date +%Y%m%d-%H%M%S)"
echo ""
echo -e "${YELLOW}Creating backup at: $BACKUP_DIR${NC}"
mkdir -p "$BACKUP_DIR"

# Backup legacy directories
for dir in "${LEGACY_DIRS[@]}"; do
    if [ -d "$PROJECT_PATH/$dir" ]; then
        cp -r "$PROJECT_PATH/$dir" "$BACKUP_DIR/"
        echo -e "  Backed up: $dir/"
    fi
done

# Determine topic from existing content or project name
TOPIC="$PROJECT_NAME"
if [ -f "$PROJECT_PATH/01-plan/refined-questions.md" ]; then
    # Try to extract topic from refined questions
    FIRST_LINE=$(head -n 1 "$PROJECT_PATH/01-plan/refined-questions.md" 2>/dev/null || echo "")
    if [[ $FIRST_LINE == *"Research Topic:"* ]]; then
        TOPIC=$(echo "$FIRST_LINE" | sed 's/.*Research Topic: *//' | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
    fi
fi

# Create sprint structure
SPRINT_DIR="$PROJECT_PATH/00-sprints/sprint-01-$TOPIC"
echo ""
echo -e "${YELLOW}Creating sprint structure: sprint-01-$TOPIC${NC}"
mkdir -p "$SPRINT_DIR"

# Move legacy directories into sprint
echo -e "${YELLOW}Migrating directories to sprint...${NC}"
for dir in "${LEGACY_DIRS[@]}"; do
    if [ -d "$PROJECT_PATH/$dir" ]; then
        mv "$PROJECT_PATH/$dir" "$SPRINT_DIR/"
        echo -e "  ${GREEN}✓${NC} Moved $dir/ → 00-sprints/sprint-01-$TOPIC/$dir/"
    fi
done

# Create missing sprint directories
echo -e "${YELLOW}Creating missing sprint directories...${NC}"
for dir in 01-plan 02-search 03-validate 04-iterate 99-artifacts; do
    if [ ! -d "$SPRINT_DIR/$dir" ]; then
        mkdir -p "$SPRINT_DIR/$dir"
        echo -e "  ${GREEN}✓${NC} Created $dir/"
    fi
done

# Create sprint README if it doesn't exist
if [ ! -f "$SPRINT_DIR/README.md" ]; then
    echo -e "${YELLOW}Creating sprint README...${NC}"
    cat > "$SPRINT_DIR/README.md" << EOF
# Sprint 01: $TOPIC

## Research Topic
Migrated from legacy deep-research structure

## Migration Details
- **Migrated on**: $(date +"%Y-%m-%d %H:%M:%S")
- **Original project**: $PROJECT_NAME
- **Migration script**: migrate-deep-research-project.sh

## Methodology
- 4-phase workflow: PLAN → SEARCH → VALIDATE → ITERATE
- Parallel execution with multiple dimensions
- Deep research depth

## Sprint Structure
- 01-plan/ - Question refinement and strategy
- 02-search/ - Parallel search execution
- 03-validate/ - Fact-checking and validation
- 04-iterate/ - Synthesis and expansion
- 99-artifacts/ - Sprint deliverables

## Status
This sprint was migrated from the legacy structure and may need ceremony state initialization.
EOF
    echo -e "  ${GREEN}✓${NC} Created README.md"
fi

# Create ceremony state
echo -e "${YELLOW}Creating ceremony state...${NC}"
cat > "$SPRINT_DIR/.ceremony-state.json" << EOF
{
  "sprint": "sprint-01-$TOPIC",
  "description": "Migrated research: $TOPIC",
  "state": "in-progress",
  "phases": {
    "init": {
      "status": "completed",
      "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    },
    "plan": {
      "status": "completed",
      "note": "Migrated from legacy structure"
    },
    "search": {
      "status": "completed",
      "note": "Migrated from legacy structure"
    },
    "validate": {
      "status": "completed",
      "note": "Migrated from legacy structure"
    },
    "iterate": {
      "status": "in-progress"
    },
    "close": {
      "status": "pending"
    }
  },
  "metadata": {
    "migration": "from-legacy-structure",
    "migration_date": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "original_project": "$PROJECT_NAME"
  }
}
EOF
echo -e "  ${GREEN}✓${NC} Created .ceremony-state.json"

# Ensure required project directories exist
echo ""
echo -e "${YELLOW}Ensuring universal project structure...${NC}"
for dir in 00-pm 00-sprints 99-research; do
    if [ ! -d "$PROJECT_PATH/$dir" ]; then
        mkdir -p "$PROJECT_PATH/$dir"
        echo -e "  ${GREEN}✓${NC} Created $dir/"
    fi
done

# Move knowledge graph to project level if exists in sprint
if [ -d "$SPRINT_DIR/99-research/knowledge-graph" ]; then
    echo -e "${YELLOW}Moving knowledge graph to project level...${NC}"
    if [ ! -d "$PROJECT_PATH/99-research" ]; then
        mkdir -p "$PROJECT_PATH/99-research"
    fi
    mv "$SPRINT_DIR/99-research/knowledge-graph" "$PROJECT_PATH/99-research/"
    echo -e "  ${GREEN}✓${NC} Moved knowledge-graph/ to project level"
fi

# Summary
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  ✓ Migration Complete!${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${GREEN}Summary:${NC}"
echo -e "  • Project: $PROJECT_NAME"
echo -e "  • Sprint created: sprint-01-$TOPIC"
echo -e "  • Directories migrated: ${#LEGACY_DIRS[@]}"
echo -e "  • Backup location: $BACKUP_DIR"
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo -e "  1. Review migrated structure in $SPRINT_DIR"
echo -e "  2. Verify all files were moved correctly"
echo -e "  3. Remove backup after verification: rm -rf $BACKUP_DIR"
echo -e "  4. Continue research with new sprint: sprint-02-{new-topic}"
echo ""
echo -e "${BLUE}New Structure:${NC}"
echo -e "  $PROJECT_PATH/"
echo -e "  ├── 00-pm/"
echo -e "  ├── 00-sprints/"
echo -e "  │   └── sprint-01-$TOPIC/"
echo -e "  │       ├── .ceremony-state.json"
echo -e "  │       ├── README.md"
echo -e "  │       ├── 01-plan/"
echo -e "  │       ├── 02-search/"
echo -e "  │       ├── 03-validate/"
echo -e "  │       ├── 04-iterate/"
echo -e "  │       └── 99-artifacts/"
echo -e "  └── 99-research/"
echo ""