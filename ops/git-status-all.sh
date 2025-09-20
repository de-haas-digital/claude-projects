#!/bin/bash
# Check status of all repos

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}=== Main Repository ===${NC}"
cd ~/GitHub/claude-projects && git status -s

echo -e "\n${YELLOW}=== Framework Repository ===${NC}"
cd ~/Documents/GitHub/framework && git status -s

echo -e "\n${YELLOW}=== Builder Repository ===${NC}"
cd ~/Documents/GitHub/builder && git status -s

echo -e "\n${YELLOW}=== Template Repository ===${NC}"
cd ~/Documents/GitHub/template && git status -s
