#!/bin/bash

# Repository Synchronization Script
# Maintains proper separation between framework and development repos

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Repository paths (dynamically detected)
FRAMEWORK_DIR="${FRAMEWORK_DIR:-$HOME/GitHub/claude-projects}"
DEVELOPMENT_DIR="${DEVELOPMENT_DIR:-$HOME/GitHub/claude-projects-development}"

echo -e "${GREEN}Repository Synchronization Tool${NC}"
echo "================================"

# Function to sync public components from development to framework
sync_to_framework() {
    echo -e "${YELLOW}Syncing public components to framework...${NC}"
    
    # Sync public domain examples
    echo "• Syncing app-prototyping domain..."
    rsync -av --delete \
        "$DEVELOPMENT_DIR/projects/app-prototyping/" \
        "$FRAMEWORK_DIR/projects/app-prototyping/"
    
    echo "• Syncing deep-research domain..."
    rsync -av --delete \
        "$DEVELOPMENT_DIR/projects/deep-research/" \
        "$FRAMEWORK_DIR/projects/deep-research/"
    
    # Sync public output-styles
    echo "• Syncing public output-styles..."
    cp "$DEVELOPMENT_DIR/.claude/output-styles/app-prototyping-rapid.md" \
       "$FRAMEWORK_DIR/.claude/output-styles/" 2>/dev/null || true
    cp "$DEVELOPMENT_DIR/.claude/output-styles/deep-research.md" \
       "$FRAMEWORK_DIR/.claude/output-styles/" 2>/dev/null || true
    
    # Sync public agents
    echo "• Syncing public agents..."
    cp "$DEVELOPMENT_DIR/.claude/agents/deep-research-"*.md \
       "$FRAMEWORK_DIR/.claude/agents/" 2>/dev/null || true
    
    # Sync basic hooks
    echo "• Syncing basic hooks..."
    cp "$DEVELOPMENT_DIR/.claude/hooks/pre-write-validate-"*.sh \
       "$FRAMEWORK_DIR/.claude/hooks/" 2>/dev/null || true
    cp "$DEVELOPMENT_DIR/.claude/hooks/post-write-trigger-"*.sh \
       "$FRAMEWORK_DIR/.claude/hooks/" 2>/dev/null || true
    
    # Update framework CLAUDE.md (keep framework version)
    echo "• Keeping framework CLAUDE.md (not syncing from development)"
    
    echo -e "${GREEN}✓ Public components synced to framework${NC}"
}

# Function to check what would be synced
dry_run() {
    echo -e "${YELLOW}Checking what would be synced...${NC}"
    
    echo -e "\n${GREEN}Files that would be copied to framework:${NC}"
    
    # Check domains
    echo -e "\n📁 Domain projects:"
    ls -la "$DEVELOPMENT_DIR/projects/" | grep -E "(app-prototyping|deep-research)"
    
    # Check output-styles
    echo -e "\n📄 Public output-styles:"
    ls -la "$DEVELOPMENT_DIR/.claude/output-styles/" | grep -E "(app-prototyping|deep-research)"
    
    # Check agents
    echo -e "\n🤖 Public agents:"
    ls -la "$DEVELOPMENT_DIR/.claude/agents/" | grep "deep-research-"
    
    echo -e "\n${RED}Files that would NOT be synced:${NC}"
    echo "• projects/claude-projects-development/ (private)"
    echo "• ops/ directory (private operations)"
    echo "• builder/ directory (meta-architecture)"
    echo "• .claude/output-styles/claude-projects-builder.md (internal)"
    echo "• DEV-GUIDE.md (team documentation)"
}

# Function to verify current state
status() {
    echo -e "${YELLOW}Repository Status${NC}"
    
    echo -e "\n${GREEN}Framework Repository:${NC}"
    echo "Path: $FRAMEWORK_DIR"
    echo "Projects: $(ls "$FRAMEWORK_DIR/projects" 2>/dev/null | wc -l) domains"
    echo "Output-styles: $(ls "$FRAMEWORK_DIR/.claude/output-styles" 2>/dev/null | wc -l) files"
    echo "Agents: $(ls "$FRAMEWORK_DIR/.claude/agents" 2>/dev/null | wc -l) files"
    echo "Hooks: $(ls "$FRAMEWORK_DIR/.claude/hooks" 2>/dev/null | wc -l) files"
    
    echo -e "\n${GREEN}Development Repository:${NC}"
    echo "Path: $DEVELOPMENT_DIR"
    echo "Projects: $(ls "$DEVELOPMENT_DIR/projects" 2>/dev/null | wc -l) domains"
    echo "Sprints: $(ls "$DEVELOPMENT_DIR/projects/claude-projects-development/mvp/00-pm/05-sprints" 2>/dev/null | wc -l) sprints"
    echo "Has ops/: $([ -d "$DEVELOPMENT_DIR/ops" ] && echo "Yes ✓" || echo "No ✗")"
    echo "Has builder/: $([ -d "$DEVELOPMENT_DIR/builder" ] && echo "Yes ✓" || echo "No ✗")"
}

# Main script logic
case "${1:-status}" in
    sync)
        sync_to_framework
        ;;
    dry-run)
        dry_run
        ;;
    status)
        status
        ;;
    *)
        echo "Usage: $0 {sync|dry-run|status}"
        echo ""
        echo "  sync     - Sync public components from development to framework"
        echo "  dry-run  - Show what would be synced without making changes"
        echo "  status   - Show current repository status"
        exit 1
        ;;
esac