#!/bin/bash
# Domain style initializer
# This script is called after Claude Code starts to set the output-style

# Get the current directory to determine domain
CURRENT_DIR=$(pwd)
DOMAIN=""

# Detect domain from path
if [[ "$CURRENT_DIR" == *"claude-projects-development"* ]]; then
    DOMAIN="claude-projects-builder"
elif [[ "$CURRENT_DIR" == *"deep-research"* ]]; then
    DOMAIN="deep-research"
elif [[ "$CURRENT_DIR" == *"app-prototyping"* ]]; then
    DOMAIN="app-prototyping-rapid"
fi

# If domain detected, suggest the command
if [ -n "$DOMAIN" ]; then
    echo "Domain detected: $DOMAIN"
    echo "Run this command to activate the output-style:"
    echo ""
    echo "  /output-style $DOMAIN"
    echo ""
fi