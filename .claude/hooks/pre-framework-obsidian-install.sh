#!/bin/bash
# pre-framework-obsidian-install.sh
# Classification: Framework (Public)
# Event: PreToolUse
# Purpose: Validate prerequisites for Obsidian Terminal integration
# Domain: framework
# Performance: 5-10 seconds
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Sprint 56 timeout enforcement
timeout 10 bash -c '
    # Main logic with 8-second sub-timeout
    timeout 8 bash << "VALIDATION_EOF"

# Check if this is bash tool execution that might be Obsidian installation
if [[ "$CLAUDE_TOOL_NAME" == "Bash" ]]; then
    # Check if command contains Obsidian installation keywords
    if echo "$CLAUDE_TOOL_PARAMS" | grep -q -E "(obsidian|terminal|install.*obsidian|setup.*obsidian)"; then
        echo "🔍 Validating Obsidian Terminal installation prerequisites..."

        # Function to check Node.js version
        check_node_version() {
            if ! command -v node &>/dev/null; then
                echo "❌ Node.js not found. Please install Node.js 18+ first."
                return 1
            fi

            local node_version=$(node --version | sed "s/v//" | cut -d. -f1)
            local required_version=18

            if [[ $node_version -lt $required_version ]]; then
                echo "❌ Node.js version $node_version found, but version $required_version+ required."
                echo "Current: $(node --version)"
                echo "Please upgrade Node.js: https://nodejs.org/"
                return 1
            fi

            echo "✅ Node.js $(node --version) meets requirements"
            return 0
        }

        # Function to check npm availability
        check_npm() {
            if ! command -v npm &>/dev/null; then
                echo "❌ npm not found. Please install npm."
                return 1
            fi

            echo "✅ npm $(npm --version) available"
            return 0
        }

        # Function to check git availability
        check_git() {
            if ! command -v git &>/dev/null; then
                echo "❌ git not found. Please install git."
                return 1
            fi

            echo "✅ git $(git --version | cut -d" " -f3) available"
            return 0
        }

        # Function to validate framework structure
        check_framework_structure() {
            local framework_root=$(pwd)
            local required_dirs=(
                ".claude"
                "projects"
            )
            local required_files=(
                "CLAUDE.md"
            )

            # Check directories
            for dir in "${required_dirs[@]}"; do
                if [[ ! -d "$framework_root/$dir" ]]; then
                    echo "❌ Missing required directory: $dir"
                    return 1
                fi
            done

            # Check files
            for file in "${required_files[@]}"; do
                if [[ ! -f "$framework_root/$file" ]]; then
                    echo "❌ Missing required file: $file"
                    return 1
                fi
            done

            echo "✅ Framework structure validated"
            return 0
        }

        # Function to backup existing Obsidian configs
        backup_existing_configs() {
            local obsidian_dir=".obsidian"
            local backup_dir=".obsidian.backup.$(date +%Y%m%d_%H%M%S)"

            if [[ -d "$obsidian_dir" ]]; then
                echo "📋 Backing up existing Obsidian configuration..."
                cp -r "$obsidian_dir" "$backup_dir"
                echo "✅ Backup created at $backup_dir"
            else
                echo "ℹ️ No existing Obsidian configuration found"
            fi
            return 0
        }

        # Function to check available disk space
        check_disk_space() {
            local required_mb=100
            local available_kb=$(df . | tail -1 | awk "{print \$4}")
            local available_mb=$((available_kb / 1024))

            if [[ $available_mb -lt $required_mb ]]; then
                echo "❌ Insufficient disk space. Required: ${required_mb}MB, Available: ${available_mb}MB"
                return 1
            fi

            echo "✅ Sufficient disk space available (${available_mb}MB)"
            return 0
        }

        # Function to check internet connectivity
        check_internet() {
            if ! curl -s --connect-timeout 5 https://github.com >/dev/null; then
                echo "⚠️ Warning: Cannot reach GitHub. Plugin download may fail."
                return 1
            fi

            echo "✅ Internet connectivity verified"
            return 0
        }

        # Run all prerequisite checks
        local validation_errors=0

        echo "Running prerequisite validation..."

        # Critical checks (block on failure)
        check_node_version || validation_errors=$((validation_errors + 1))
        check_npm || validation_errors=$((validation_errors + 1))
        check_git || validation_errors=$((validation_errors + 1))
        check_framework_structure || validation_errors=$((validation_errors + 1))
        check_disk_space || validation_errors=$((validation_errors + 1))

        # Warning checks (warn but allow)
        if ! check_internet; then
            echo "⚠️ Proceeding with limited connectivity"
        fi

        # Backup existing configs
        backup_existing_configs

        # Exit based on validation results
        if [[ $validation_errors -gt 0 ]]; then
            echo ""
            echo "❌ Prerequisite validation failed with $validation_errors errors."
            echo "Please resolve the issues above before proceeding with Obsidian Terminal installation."
            exit 2  # Block execution
        else
            echo ""
            echo "✅ All prerequisites validated successfully!"
            echo "Ready to proceed with Obsidian Terminal installation."
            exit 0  # Allow execution
        fi
    fi
fi

# Not an Obsidian installation command, allow execution
exit 0

VALIDATION_EOF
'

exit 0  # Success