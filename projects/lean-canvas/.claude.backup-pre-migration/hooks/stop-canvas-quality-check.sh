#!/bin/bash
# stop-canvas-quality-check.sh
# Classification: Domain (Private)
# Event: Stop
# Purpose: Final canvas quality validation before session end
# Domain: lean-canvas
# Performance: 25-30 seconds
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Check for timeout command availability and set up compatibility
TIMEOUT_CMD=""
if command -v timeout >/dev/null 2>&1; then
    TIMEOUT_CMD="timeout"
elif command -v gtimeout >/dev/null 2>&1; then
    TIMEOUT_CMD="gtimeout"
fi

# Function to run with timeout if available, otherwise run directly
run_with_timeout() {
    local seconds="$1"
    shift

    if [[ -n "$TIMEOUT_CMD" ]]; then
        $TIMEOUT_CMD "$seconds" "$@"
    else
        # Run without timeout but with time tracking for performance awareness
        echo "⏱️  Note: Running without timeout - performance monitoring active"
        "$@"
    fi
}

# Sprint 56 timeout enforcement - 60 second maximum with performance monitoring
run_with_timeout 60 bash -c '
    # Initialize validation results
    VALIDATION_ERRORS=0
    VALIDATION_WARNINGS=0
    QUALITY_REPORT=""

    echo "🔍 Starting final canvas quality validation..."

    # Function to add quality report entry
    add_report() {
        local level="$1"
        local message="$2"
        QUALITY_REPORT="$QUALITY_REPORT\n[$level] $message"

        case "$level" in
            "ERROR")
                VALIDATION_ERRORS=$((VALIDATION_ERRORS + 1))
                ;;
            "WARNING")
                VALIDATION_WARNINGS=$((VALIDATION_WARNINGS + 1))
                ;;
            "INFO")
                # Just informational
                ;;
        esac
    }

    # Function to safely count lines, handling empty input
    safe_count() {
        local input="$1"
        if [[ -z "$input" ]]; then
            echo "0"
        else
            echo "$input" | wc -l | tr -d '\'' '\''
        fi
    }

    # Function to check canvas file completeness
    check_canvas_completeness() {
        local canvas_dir="$1"
        local canvas_file="$2"

        if [[ ! -f "$canvas_file" ]]; then
            add_report "ERROR" "Main canvas file not found: $canvas_file"
            return
        fi

        # Check for all 9 segments
        local segments=(
            "Problem"
            "Customer Segments"
            "Unique Value Proposition"
            "Solution"
            "Channels"
            "Revenue Streams"
            "Cost Structure"
            "Key Metrics"
            "Unfair Advantage"
        )

        local missing_segments=0
        local empty_segments=0

        for segment in "${segments[@]}"; do
            if ! grep -q "# $segment" "$canvas_file" && ! grep -q "## $segment" "$canvas_file"; then
                add_report "ERROR" "Missing segment: $segment"
                missing_segments=$((missing_segments + 1))
            else
                # Check if segment has meaningful content (more than just headings)
                local segment_content
                segment_content=$(grep -A 10 "# $segment\|## $segment" "$canvas_file" | grep -v "^#" | grep -v "^$" | wc -l | tr -d '\'' '\'')
                if [[ $segment_content -lt 2 ]]; then
                    add_report "WARNING" "Segment '\''$segment'\'' appears empty or lacks detail"
                    empty_segments=$((empty_segments + 1))
                fi
            fi
        done

        if [[ $missing_segments -eq 0 ]]; then
            add_report "INFO" "All 9 canvas segments present ✓"
        fi

        if [[ $empty_segments -gt 0 ]]; then
            add_report "WARNING" "$empty_segments segments need more detailed content"
        fi
    }

    # Function to validate hypothesis clarity
    check_hypothesis_clarity() {
        local project_dir="$1"

        # Look for hypothesis files
        local hypothesis_files
        hypothesis_files=$(find "$project_dir" -path "*/01-hypothesis/*" -name "*.md" 2>/dev/null || true)
        local canvas_segments
        canvas_segments=$(find "$project_dir" -path "*/01-canvas-segments/*" -name "*.md" 2>/dev/null || true)

        if [[ -z "$hypothesis_files" && -z "$canvas_segments" ]]; then
            add_report "WARNING" "No hypothesis documentation found - consider documenting key assumptions"
            return
        fi

        local hypothesis_count=0
        local testable_count=0

        # Check hypothesis files for testable assumptions
        while IFS= read -r file; do
            [[ -z "$file" ]] && continue
            hypothesis_count=$((hypothesis_count + 1))

            # Check for validation plans or testable elements
            if grep -q "Validation Plan\|validation\|test\|experiment\|interview" "$file"; then
                testable_count=$((testable_count + 1))
            fi
        done <<< "$hypothesis_files$canvas_segments"

        if [[ $hypothesis_count -gt 0 ]]; then
            add_report "INFO" "Found $hypothesis_count hypothesis documents"

            if [[ $testable_count -eq 0 ]]; then
                add_report "WARNING" "Hypotheses lack validation plans - add testing methodology"
            else
                add_report "INFO" "$testable_count hypotheses have validation frameworks ✓"
            fi
        fi
    }

    # Function to check validation status
    check_validation_status() {
        local project_dir="$1"

        # Look for validation files
        local validation_files
        validation_files=$(find "$project_dir" -path "*/03-validation/*" -name "*.md" 2>/dev/null || true)
        local experiment_files
        experiment_files=$(find "$project_dir" -name "*experiment*" -o -name "*interview*" -o -name "*feedback*" 2>/dev/null || true)

        if [[ -z "$validation_files" && -z "$experiment_files" ]]; then
            add_report "WARNING" "No validation experiments documented - canvas remains unvalidated"
            return
        fi

        local completed_experiments=0
        local total_experiments=0

        # Count validation activities
        while IFS= read -r file; do
            [[ -z "$file" ]] && continue
            total_experiments=$((total_experiments + 1))

            # Check for completion indicators
            if grep -q "completed\|results\|findings\|conclusion" "$file"; then
                completed_experiments=$((completed_experiments + 1))
            fi
        done <<< "$validation_files$experiment_files"

        if [[ $total_experiments -gt 0 ]]; then
            add_report "INFO" "Found $total_experiments validation activities"

            if [[ $completed_experiments -eq 0 ]]; then
                add_report "WARNING" "No completed validation experiments found"
            else
                add_report "INFO" "$completed_experiments/$total_experiments validation activities completed ✓"
            fi
        fi
    }

    # Function to check iteration completeness
    check_iteration_completeness() {
        local project_dir="$1"

        # Look for iteration files
        local iteration_files
        iteration_files=$(find "$project_dir" -path "*/04-iteration/*" -name "*.md" 2>/dev/null || true)
        local version_files
        version_files=$(find "$project_dir" -name "*v[0-9]*" -name "*.md" 2>/dev/null || true)

        # Count canvas versions safely
        local version_count
        if [[ -n "$version_files" ]]; then
            version_count=$(echo "$version_files" | grep -c "canvas" || echo "0")
        else
            version_count=0
        fi

        if [[ $version_count -gt 1 ]]; then
            add_report "INFO" "Canvas has $version_count iterations - shows learning progress ✓"
        elif [[ $version_count -eq 1 ]]; then
            add_report "WARNING" "Only one canvas version found - consider iteration based on feedback"
        else
            add_report "WARNING" "No versioned canvas files found - implement version control"
        fi

        # Check for learning documentation
        if [[ -n "$iteration_files" ]]; then
            local learning_docs
            learning_docs=$(safe_count "$iteration_files")
            add_report "INFO" "Found $learning_docs iteration documents"
        fi
    }

    # Function to check research integration
    check_research_integration() {
        local project_dir="$1"

        # Look for research files
        local research_dir="$project_dir/99-research"

        if [[ ! -d "$research_dir" ]]; then
            add_report "INFO" "No research directory found - using light research mode"
            return
        fi

        local research_files
        research_files=$(find "$research_dir" -name "*.md" 2>/dev/null || true)
        local research_count
        research_count=$(safe_count "$research_files")

        if [[ $research_count -gt 0 ]]; then
            add_report "INFO" "Research integration active with $research_count research documents ✓"

            # Check for deep-research integration
            if [[ -d "$research_dir/deep-research" ]]; then
                local deep_research_files
                deep_research_files=$(find "$research_dir/deep-research" -name "*.md" 2>/dev/null || true)
                local deep_research_count
                deep_research_count=$(safe_count "$deep_research_files")
                if [[ $deep_research_count -gt 0 ]]; then
                    add_report "INFO" "Deep research integration active with $deep_research_count documents ✓"
                fi
            fi
        else
            add_report "INFO" "Research directory present but no research files found"
        fi
    }

    # Function to check version control and documentation
    check_documentation_completeness() {
        local project_dir="$1"

        # Check project management documentation
        local pm_dir="$project_dir/00-pm"
        if [[ -d "$pm_dir" ]]; then
            local pm_files
            pm_files=$(find "$pm_dir" -name "*.md" 2>/dev/null | wc -l | tr -d '\'' '\'')
            if [[ $pm_files -gt 0 ]]; then
                add_report "INFO" "Project management documentation present ✓"
            else
                add_report "WARNING" "Project management directory exists but lacks documentation"
            fi
        else
            add_report "ERROR" "Missing required 00-pm directory"
        fi

        # Check sprint documentation
        local sprints_dir="$project_dir/00-sprints"
        if [[ -d "$sprints_dir" ]]; then
            local sprint_dirs
            sprint_dirs=$(find "$sprints_dir" -type d -name "sprint-*" 2>/dev/null | wc -l | tr -d '\'' '\'')
            if [[ $sprint_dirs -gt 0 ]]; then
                add_report "INFO" "Sprint structure present with $sprint_dirs sprints ✓"

                # Check for ceremony state files
                local ceremony_files
                ceremony_files=$(find "$sprints_dir" -name ".ceremony-state.json" 2>/dev/null | wc -l | tr -d '\'' '\'')
                if [[ $ceremony_files -gt 0 ]]; then
                    add_report "INFO" "Ceremony tracking active ✓"
                else
                    add_report "WARNING" "Missing ceremony state tracking files"
                fi
            else
                add_report "WARNING" "Sprints directory exists but no sprint folders found"
            fi
        else
            add_report "ERROR" "Missing required 00-sprints directory"
        fi
    }

    # Main validation logic
    echo "📊 Performing comprehensive canvas quality assessment..."

    # Find the current project directory
    PROJECT_DIR=""
    CURRENT_DIR=$(pwd)

    # Check if we are in a lean-canvas project
    if [[ "$CURRENT_DIR" == */projects/lean-canvas/* ]]; then
        # Extract project directory
        PROJECT_DIR=$(echo "$CURRENT_DIR" | grep -o ".*/projects/lean-canvas/[^/]*" | head -1)
    else
        add_report "WARNING" "Not currently in a lean-canvas project directory"
        PROJECT_DIR="$CURRENT_DIR"
    fi

    echo "🎯 Validating project: $PROJECT_DIR"

    # Find main canvas file
    CANVAS_FILE=""

    # Look for current-canvas.md first
    if [[ -f "$PROJECT_DIR/current-canvas.md" ]]; then
        CANVAS_FILE="$PROJECT_DIR/current-canvas.md"
    elif [[ -f "$PROJECT_DIR/canvas-template.md" ]]; then
        CANVAS_FILE="$PROJECT_DIR/canvas-template.md"
    else
        # Look for any canvas file
        CANVAS_FILE=$(find "$PROJECT_DIR" -name "*canvas*.md" | head -1 || echo "")
    fi

    # Run all quality checks
    echo "1️⃣ Checking canvas completeness..."
    check_canvas_completeness "$PROJECT_DIR" "$CANVAS_FILE"

    echo "2️⃣ Validating hypothesis clarity..."
    check_hypothesis_clarity "$PROJECT_DIR"

    echo "3️⃣ Checking validation status..."
    check_validation_status "$PROJECT_DIR"

    echo "4️⃣ Reviewing iteration completeness..."
    check_iteration_completeness "$PROJECT_DIR"

    echo "5️⃣ Validating research integration..."
    check_research_integration "$PROJECT_DIR"

    echo "6️⃣ Checking documentation completeness..."
    check_documentation_completeness "$PROJECT_DIR"

    # Generate final quality report
    echo ""
    echo "📋 === CANVAS QUALITY REPORT ==="
    echo -e "$QUALITY_REPORT"
    echo ""
    echo "📈 QUALITY SUMMARY:"
    echo "   Errors: $VALIDATION_ERRORS"
    echo "   Warnings: $VALIDATION_WARNINGS"
    echo ""

    # Session completion feedback
    if [[ $VALIDATION_ERRORS -eq 0 ]]; then
        if [[ $VALIDATION_WARNINGS -eq 0 ]]; then
            echo "🎉 EXCELLENT: Canvas meets all quality standards!"
            echo "   ✅ All 9 segments properly documented"
            echo "   ✅ Clear hypotheses and validation plans"
            echo "   ✅ Proper project structure and documentation"
            echo "   ✅ Ready for next validation phase"
        else
            echo "✅ GOOD: Canvas structure complete with minor improvements needed"
            echo "   📝 Consider addressing $VALIDATION_WARNINGS warning(s) for optimal quality"
            echo "   🔄 Canvas is ready for validation experiments"
        fi
    else
        echo "⚠️  NEEDS IMPROVEMENT: Canvas has structural issues requiring attention"
        echo "   🔧 Address $VALIDATION_ERRORS error(s) before proceeding"
        echo "   📋 Review quality report above for specific improvements"
    fi

    echo ""
    echo "🚀 Session completed - Canvas quality validation finished"

    # Determine exit code
    if [[ $VALIDATION_ERRORS -gt 0 ]]; then
        echo "❌ Blocking session completion due to critical errors"
        exit 2  # Block
    elif [[ $VALIDATION_WARNINGS -gt 0 ]]; then
        echo "⚠️  Session completed with warnings - consider improvements"
        exit 1  # Warning
    else
        echo "✅ Session completed successfully - excellent quality!"
        exit 0  # Success
    fi
'

# Handle timeout result
RESULT=$?

# If the timeout was reached, that's a performance issue
if [[ $RESULT -eq 124 ]]; then
    echo "❌ Canvas quality check timed out - performance issue detected"
    echo "🔧 Consider optimizing canvas structure or reducing validation scope"
    exit 2
fi

exit $RESULT