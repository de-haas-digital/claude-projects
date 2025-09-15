#!/bin/bash
# <!-- <metadata>
#   <hook>
#     <name>pre-framework-enforce-sprint-structure</name>
#     <classification>Framework (Public)</classification>
#     <event>PreToolUse</event>
#     <purpose>Enforce complete sprint structure with ceremony state</purpose>
#     <domain>framework</domain>
#     <performance>3-5s (Framework tier)</performance>
#     <exit_codes>0=success, 2=block</exit_codes>
#     <sprint>Sprint 02 - Tag/Trigger Standards</sprint>
#   </hook>
# </metadata> -->

# <!-- <critical>
#   <behavioral_triggers>
#     MUST validate ceremony state exists before any sprint work
#     MUST block ALL operations if .ceremony-state.json missing
#     MUST enforce design approval gates for phase transitions
#     NEVER allow work in sprint directories without proper ceremony state
#     ALWAYS permit creation of .ceremony-state.json itself
#     ALWAYS validate initialization flag is true before proceeding
#   </behavioral_triggers>
# </critical> -->

set -e

# Get file path from arguments
FILE_PATH="$1"

# Skip if no file path
if [[ -z "$FILE_PATH" ]]; then
  exit 0
fi

# Check if writing to a sprint directory (either structure)
if [[ "$FILE_PATH" =~ /(00-sprints|05-sprints)/sprint-[0-9]+ ]]; then
  echo "Sprint directory detected in: $FILE_PATH"

  # Extract sprint directory path
  # Use grep and dirname to extract sprint directory more reliably
  SPRINT_NAME=$(echo "$FILE_PATH" | grep -oE "sprint-[0-9]+[^/]*" | head -1)
  if [[ -n "$SPRINT_NAME" ]]; then
    SPRINT_DIR=$(echo "$FILE_PATH" | sed "s|\(.*/${SPRINT_NAME}\).*|\1|")
  else
    SPRINT_DIR=""
  fi

  if [[ -z "$SPRINT_DIR" ]]; then
    exit 0
  fi

  echo "Sprint directory: $SPRINT_DIR"

  # Check for ceremony state file
  STATE_FILE="$SPRINT_DIR/.ceremony-state.json"

  # If creating the ceremony state file itself, allow it
  if [[ "$FILE_PATH" == "$STATE_FILE" ]]; then
    echo "Creating ceremony state file"
    exit 0
  fi

  # If ceremony state doesn't exist, block ALL other operations
  if [[ ! -f "$STATE_FILE" ]]; then
    echo ""
    echo "CEREMONY STATE MISSING!"
    echo ""
    echo "Sprint directory exists but lacks required .ceremony-state.json"
    echo ""
    echo "Required sprint structure:"
    echo "  $SPRINT_DIR/"
    echo "  ├── README.md"
    echo "  ├── .ceremony-state.json  ← MISSING!"
    echo "  ├── 01-{phase}/"
    echo "  └── 99-artifacts/"
    echo ""
    echo "To fix, create .ceremony-state.json with:"
    echo '{'
    echo '  "sprint": "'$(basename "$SPRINT_DIR")'",'
    echo '  "initialized": true,'
    echo '  "created": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'",'
    echo '  "ceremonies": {'
    echo '    "sprint_init": {"completed": true, "timestamp": "'$(date -u +%Y-%m-%dT%H:%M:%SZ)'"},'
    echo '    "design_approval": {"completed": false, "required": true},'
    echo '    "validation": {"completed": false, "required": true},'
    echo '    "sprint_close": {"completed": false, "required": true}'
    echo '  },'
    echo '  "current_phase": 1,'
    echo '  "workflow": "5-phase-architecture"'
    echo '}'
    echo ""
    exit 2  # Block operation
  fi

  # Check ceremony state validity
  if command -v jq >/dev/null 2>&1; then
    INITIALIZED=$(jq -r '.initialized // false' "$STATE_FILE" 2>/dev/null || echo "false")

    if [[ "$INITIALIZED" != "true" ]]; then
      echo ""
      echo "SPRINT NOT PROPERLY INITIALIZED!"
      echo "   State file exists but initialized=false"
      echo "   Complete sprint initialization ceremony first"
      echo ""
      exit 2
    fi

    # Check current phase for approval gates
    CURRENT_PHASE=$(jq -r '.current_phase // 1' "$STATE_FILE" 2>/dev/null || echo "1")
    DESIGN_APPROVED=$(jq -r '.ceremonies.design_approval.completed // false' "$STATE_FILE" 2>/dev/null || echo "false")

    # If in phase 3+ and design not approved, block
    if [[ "$CURRENT_PHASE" -ge 3 ]] && [[ "$DESIGN_APPROVED" != "true" ]]; then
      if [[ ! "$FILE_PATH" =~ 01-architecture/ ]]; then
        echo ""
        echo "DESIGN APPROVAL REQUIRED!"
        echo ""
        echo "Current phase: $CURRENT_PHASE"
        echo "Design approval: NOT COMPLETED"
        echo ""
        echo "Cannot proceed to implementation without design approval."
        echo "Complete Phase 2 design documents and get approval first."
        echo ""
        exit 2
      fi
    fi
  fi

  echo "Sprint structure validated"
fi

exit 0