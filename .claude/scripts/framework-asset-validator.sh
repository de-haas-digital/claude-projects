#!/bin/bash

# Asset Validator - Quality assurance before distribution
# Ensures framework assets meet quality standards before distribution
# Performs syntax, metadata, size, and security validation

set -e

# Configuration
REPO_ROOT="/Users/stephan/GitHub/claude-projects"
LOG_FILE="$REPO_ROOT/.claude/logs/asset-validator.log"
MAX_LINES=500  # Framework standard

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Ensure log directory exists
mkdir -p "$(dirname "$LOG_FILE")"

# Logging function
log_validation() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$LOG_FILE"
    echo -e "${BLUE}[VALIDATOR]${NC} $message"
}

# Validate file exists and is readable
validate_file_access() {
    local file_path="$1"

    if [[ ! -f "$file_path" ]]; then
        log_validation "ERROR: File does not exist: $file_path"
        return 1
    fi

    if [[ ! -r "$file_path" ]]; then
        log_validation "ERROR: File is not readable: $file_path"
        return 1
    fi

    return 0
}

# Validate file size against framework standards
validate_file_size() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    # Get line count
    local line_count=$(wc -l < "$file_path" 2>/dev/null || echo 0)

    if [[ $line_count -eq 0 ]]; then
        log_validation "ERROR: File is empty: $filename"
        return 1
    fi

    if [[ $line_count -gt $MAX_LINES ]]; then
        log_validation "WARNING: File exceeds $MAX_LINES lines ($line_count): $filename"
        return 2  # Warning, but allow to proceed
    fi

    log_validation "Size check passed: $filename ($line_count lines)"
    return 0
}

# Validate naming conventions
validate_naming_convention() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    # Check for kebab-case naming (framework standard)
    if [[ ! "$filename" =~ ^[a-z0-9]+(-[a-z0-9]+)*\.(md|sh|json)$ ]]; then
        log_validation "WARNING: Filename not in kebab-case: $filename"
        return 2  # Warning
    fi

    # Check for reserved patterns
    case "$filename" in
        "test"*|"temp"*|"tmp"*|"backup"*|"old"*)
            log_validation "WARNING: Filename suggests temporary/test file: $filename"
            return 2
            ;;
    esac

    log_validation "Naming convention check passed: $filename"
    return 0
}

# Validate shell script syntax
validate_shell_syntax() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    if [[ "$filename" != *.sh ]]; then
        return 0  # Skip non-shell files
    fi

    # Check for bash shebang
    local first_line=$(head -n 1 "$file_path")
    if [[ ! "$first_line" =~ ^#!/bin/bash$ ]] && [[ ! "$first_line" =~ ^#!/usr/bin/env\ bash$ ]]; then
        log_validation "WARNING: Missing or incorrect bash shebang in $filename"
        return 2
    fi

    # Syntax check
    if ! bash -n "$file_path" 2>/dev/null; then
        log_validation "ERROR: Bash syntax error in $filename"
        return 1
    fi

    # Check for 'set -e' (error handling)
    if ! grep -q "set -e" "$file_path"; then
        log_validation "WARNING: Missing 'set -e' in $filename"
        return 2
    fi

    log_validation "Shell syntax check passed: $filename"
    return 0
}

# Validate markdown structure for agents and output-styles
validate_markdown_structure() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    if [[ "$filename" != *.md ]]; then
        return 0  # Skip non-markdown files
    fi

    # Check for required metadata based on file type
    if [[ "$filename" == *"-agent.md" ]] || [[ "$file_path" == *"/agents/"* ]]; then
        validate_agent_metadata "$file_path"
        return $?
    elif [[ "$file_path" == *"/output-styles/"* ]]; then
        validate_output_style_metadata "$file_path"
        return $?
    fi

    return 0
}

# Validate agent metadata structure
validate_agent_metadata() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    # Check for required YAML frontmatter
    if ! head -10 "$file_path" | grep -q "^---$"; then
        log_validation "WARNING: Missing YAML frontmatter in agent: $filename"
        return 2
    fi

    # Check for required fields in agent
    local required_fields=("name" "description")
    for field in "${required_fields[@]}"; do
        if ! grep -q "^$field:" "$file_path"; then
            log_validation "WARNING: Missing required field '$field' in agent: $filename"
            return 2
        fi
    done

    log_validation "Agent metadata check passed: $filename"
    return 0
}

# Validate output-style metadata structure
validate_output_style_metadata() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    # Check for YAML frontmatter or structured content
    if ! head -20 "$file_path" | grep -E "(^---|^#.*Style|^You are)" >/dev/null; then
        log_validation "WARNING: Missing structured content in output-style: $filename"
        return 2
    fi

    log_validation "Output-style metadata check passed: $filename"
    return 0
}

# Content security scanning
validate_content_security() {
    local file_path="$1"
    local filename=$(basename "$file_path")

    # Check for potential security issues
    local security_patterns=(
        "password"
        "secret"
        "token"
        "api.key"
        "private.key"
        "ssh.*key"
        "/Users/[a-zA-Z]+"  # Hard-coded user paths
        "127\.0\.0\.1"      # Localhost IPs
        "localhost"
    )

    for pattern in "${security_patterns[@]}"; do
        if grep -i -E "$pattern" "$file_path" >/dev/null 2>&1; then
            # Allow some exceptions
            case "$pattern" in
                "/Users/[a-zA-Z]+")
                    # Allow if it's in comments or documentation
                    if grep -E "^#.*$pattern|^\*.*$pattern" "$file_path" >/dev/null; then
                        continue
                    fi
                    ;;
            esac

            log_validation "WARNING: Potential security issue found in $filename: pattern '$pattern'"
            return 2
        fi
    done

    log_validation "Content security check passed: $filename"
    return 0
}

# Main validation function
validate_asset() {
    local file_path="$1"
    local filename=$(basename "$file_path")
    local overall_result=0

    log_validation "Starting validation for: $filename"

    # Run all validation checks
    local checks=(
        "validate_file_access"
        "validate_file_size"
        "validate_naming_convention"
        "validate_shell_syntax"
        "validate_markdown_structure"
        "validate_content_security"
    )

    for check in "${checks[@]}"; do
        if "$check" "$file_path"; then
            continue
        else
            local check_result=$?
            if [[ $check_result -eq 1 ]]; then
                # Error - fail validation
                overall_result=1
            elif [[ $check_result -eq 2 ]] && [[ $overall_result -eq 0 ]]; then
                # Warning - note but don't fail
                overall_result=2
            fi
        fi
    done

    # Report results
    case $overall_result in
        0)
            log_validation "✅ Validation PASSED: $filename"
            ;;
        1)
            log_validation "❌ Validation FAILED: $filename"
            ;;
        2)
            log_validation "⚠️  Validation PASSED with warnings: $filename"
            ;;
    esac

    return $overall_result
}

# Batch validation function
validate_batch() {
    local assets=("$@")
    local total=${#assets[@]}
    local passed=0
    local warned=0
    local failed=0

    log_validation "Starting batch validation of $total assets"

    for asset in "${assets[@]}"; do
        if validate_asset "$asset"; then
            local result=$?
            case $result in
                0) ((passed++)) ;;
                2) ((warned++)) ;;
            esac
        else
            ((failed++))
        fi
    done

    log_validation "Batch validation complete: $passed passed, $warned warned, $failed failed"

    if [[ $failed -gt 0 ]]; then
        return 1
    elif [[ $warned -gt 0 ]]; then
        return 2
    else
        return 0
    fi
}

# Command line interface
main() {
    local command="$1"

    case "$command" in
        "validate")
            if [[ -z "$2" ]]; then
                echo "Usage: $0 validate <file_path>"
                exit 1
            fi
            validate_asset "$2"
            ;;
        "batch")
            shift  # Remove 'batch' argument
            if [[ $# -eq 0 ]]; then
                echo "Usage: $0 batch <file1> [file2] [...]"
                exit 1
            fi
            validate_batch "$@"
            ;;
        "--help"|"help")
            echo "Asset Validator - Quality assurance for framework assets"
            echo ""
            echo "Usage: $0 <command> [arguments]"
            echo ""
            echo "Commands:"
            echo "  validate <file>        Validate single asset"
            echo "  batch <file1> [...]    Validate multiple assets"
            echo "  help                   Show this help"
            echo ""
            echo "Exit codes:"
            echo "  0 - Validation passed"
            echo "  1 - Validation failed (errors found)"
            echo "  2 - Validation passed with warnings"
            ;;
        *)
            echo "Unknown command: $command"
            echo "Use '$0 help' for usage information"
            exit 1
            ;;
    esac
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi