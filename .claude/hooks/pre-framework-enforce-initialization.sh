#!/bin/bash
# Hook: pre-framework-enforce-initialization.sh
# Classification: Framework (Public)
# Event: PreToolUse
# Purpose: Ensure initialization ceremony completes before work begins
# Domain: framework
# Performance: 3-5s (Sprint 56 framework tier)
# Exit codes: 0=success, 2=block

set -e

# Extract file path from command arguments
FILE_PATH=""
for arg in "$@"; do
  if [[ "$arg" =~ ^[^-] ]] && [[ -n "$arg" ]]; then
    FILE_PATH="$arg"
    break
  fi
done

# Skip if no valid file path
if [[ -z "$FILE_PATH" ]]; then
  exit 0
fi

# Check if we are working in a sprint or project directory
if [[ "$FILE_PATH" =~ (sprint-[0-9]+|projects/[^/]+/[^/]+) ]]; then
  # Extract work directory
  if [[ "$FILE_PATH" =~ projects/([^/]+)/([^/]+)/ ]]; then
    WORK_DIR="projects/${BASH_REMATCH[1]}/${BASH_REMATCH[2]}"
  elif [[ "$FILE_PATH" =~ (sprint-[0-9]+[^/]*) ]]; then
    WORK_DIR="${BASH_REMATCH[1]}"
  else
    exit 0
  fi

  STATE_FILE="$WORK_DIR/.ceremony-state.json"

  # Check if already initialized
  if [ -f "$STATE_FILE" ]; then
    if command -v jq >/dev/null 2>&1; then
      INITIALIZED=$(jq -r ".initialized // false" "$STATE_FILE" 2>/dev/null)
      if [ "$INITIALIZED" = "true" ]; then
        exit 0  # Already initialized
      fi
    fi
  fi

  # Allow initialization files to be created
  if [[ "$FILE_PATH" =~ (README\.md|00-pm/01-status\.md|\.ceremony-state\.json)$ ]]; then
    exit 0  # Part of initialization ceremony
  fi

  # Block other work - minimal output as requested
  echo "🚀 Sprint initialization required"
  exit 2
fi

exit 0