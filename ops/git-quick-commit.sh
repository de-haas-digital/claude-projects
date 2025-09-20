#!/bin/bash
# Quick commit with message

if [ -z "$1" ]; then
    echo "Usage: $0 'commit message'"
    exit 1
fi

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get current directory
CURRENT_DIR=$(pwd)

# Determine which repo we're in
if [[ "$CURRENT_DIR" == *"Documents/GitHub/framework"* ]]; then
    REPO="Framework"
elif [[ "$CURRENT_DIR" == *"Documents/GitHub/builder"* ]]; then
    REPO="Builder"
elif [[ "$CURRENT_DIR" == *"Documents/GitHub/template"* ]]; then
    REPO="Template"
elif [[ "$CURRENT_DIR" == *"GitHub/claude-projects"* ]]; then
    REPO="Main"
else
    REPO="Unknown"
fi

echo -e "${YELLOW}Committing to $REPO repository...${NC}"

# Stage all changes
git add .

# Show what will be committed
echo -e "\n${YELLOW}Changes to be committed:${NC}"
git status -s

# Commit with message
git commit -m "$1"

# Push to remote
echo -e "\n${YELLOW}Pushing to remote...${NC}"
git push

echo -e "\n${GREEN}✓ Done!${NC}"
