#!/bin/bash
# pre-write-validate-structure.sh
# Validates project structure follows claude-projects standards
# Returns: 0 (success), 2 (block operation), 1 (warning)

# Performance: Start time for <1 second requirement
START_TIME=$(date +%s.%N)

# Function to check execution time and exit if taking too long
check_timeout() {
    CURRENT_TIME=$(date +%s.%N)
    ELAPSED=$(echo "$CURRENT_TIME - $START_TIME" | bc -l 2>/dev/null || echo "0.5")
    if (( $(echo "$ELAPSED > 0.9" | bc -l 2>/dev/null || echo "0") )); then
        echo "⚠️  Hook timeout - allowing operation to proceed"
        exit 0
    fi
}

# Standard structure folders (REQUIRED)
STANDARD_FOLDERS=(
    "/00-pm/"
    "/01-architecture/" 
    "/02-sprints/"
    "/99-research/"
)

# Methodology-specific folders (BLOCKED)
METHODOLOGY_FOLDERS=(
    # Lean Startup
    "/01-build/" "/02-measure/" "/03-learn/"
    # Double Diamond
    "/01-discover/" "/02-define/" "/03-develop/" "/04-deliver/"
    # Design Thinking
    "/01-empathize/" "/02-define/" "/03-ideate/" "/04-prototype/" "/05-test/"
    # Agile phases (allow 02-sprints/ but block others)
    "/01-planning/" "/03-review/" "/04-retrospective/"
    # Scrum events (block specific event folders)
    "/01-sprint-planning/" "/02-daily-standups/" "/03-sprint-review/" "/04-retrospectives/"
    # Waterfall
    "/01-requirements/" "/02-design/" "/03-implementation/" "/04-testing/" "/05-deployment/" "/06-maintenance/"
)

# Check if we're working with a project directory
if [[ "$1" == *"projects/"* ]]; then
    PROJECT_PATH="$1"
    
    # Quick timeout check
    check_timeout
    
    # Extract the part after projects/domain/project-name/
    # This handles paths like: /path/to/projects/domain/project-name/02-sprints/file.md
    if [[ "$PROJECT_PATH" =~ projects/[^/]+/[^/]+(/.*) ]]; then
        RELATIVE_PATH="${BASH_REMATCH[1]}"
        
        # Check if we're in a standard folder (ALLOWED)
        for std_folder in "${STANDARD_FOLDERS[@]}"; do
            if [[ "$RELATIVE_PATH" == $std_folder* ]]; then
                # Good - using standard structure
                exit 0
            fi
        done
        
        # Check for methodology-specific folders (BLOCKED)
        for method_folder in "${METHODOLOGY_FOLDERS[@]}"; do
            if [[ "$RELATIVE_PATH" == $method_folder* ]]; then
                echo "❌ BLOCKED: Methodology-specific folder detected: $method_folder"
                echo ""
                echo "📋 Use standard claude-projects structure instead:"
                echo "   • 00-pm/          - Project management files"
                echo "   • 01-architecture/ - System design and architecture"
                echo "   • 02-sprints/     - Sprint-based work (any methodology)"
                echo "   • 99-research/    - Continuous research and findings"
                echo ""
                echo "💡 Your methodology should determine CONTENT, not STRUCTURE."
                echo "   Place methodology-specific work inside 02-sprints/ folders."
                echo ""
                echo "   Example: 02-sprints/sprint-01/01-build/ ✅"
                echo "   Instead: 01-build/ ❌"
                exit 2  # Block the operation
            fi
        done
        
        # Check if creating a new numbered phase folder (potential methodology leak)
        if [[ "$RELATIVE_PATH" =~ ^/[0-9]{2}-[a-zA-Z-]+/ ]]; then
            FOLDER_NAME=$(echo "$RELATIVE_PATH" | sed -n 's|^/\([0-9]\{2\}-[a-zA-Z-]*\)/.*|\1|p')
            if [[ "$FOLDER_NAME" != "00-pm" && "$FOLDER_NAME" != "01-architecture" && "$FOLDER_NAME" != "02-sprints" && "$FOLDER_NAME" != "99-research" ]]; then
                echo "⚠️  WARNING: Non-standard numbered folder detected: $FOLDER_NAME/"
                echo "Consider using standard structure or placing inside 02-sprints/"
                echo "Allowing operation to proceed..."
                exit 1  # Warning but allow
            fi
        fi
    fi
fi

# Performance check before exit
check_timeout

# All validations passed
exit 0