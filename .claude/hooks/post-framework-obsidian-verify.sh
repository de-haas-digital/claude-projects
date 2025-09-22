#!/bin/bash
# post-framework-obsidian-verify.sh
# Classification: Framework (Public)
# Event: PostToolUse
# Purpose: Verify Obsidian Terminal plugin installation and configuration
# Domain: framework
# Performance: 10-15 seconds
# Exit codes: 0=success, 2=block, 1=warning

set -e  # Exit on error

# Sprint 56 timeout enforcement
timeout 15 bash -c '
    # Main logic with 12-second sub-timeout
    timeout 12 bash << "VERIFICATION_EOF"

# Check if this was bash tool execution that might have been Obsidian installation
if [[ "$CLAUDE_TOOL_NAME" == "Bash" ]]; then
    # Check if command contained Obsidian installation keywords
    if echo "$CLAUDE_TOOL_PARAMS" | grep -q -E "(obsidian|terminal|install.*obsidian|setup.*obsidian)"; then
        echo "🔍 Verifying Obsidian Terminal installation..."

        # Function to validate Terminal plugin installation
        validate_plugin_installation() {
            local plugin_dir=".obsidian/plugins/terminal"
            local required_files=(
                "manifest.json"
                "main.js"
            )

            echo "Checking Terminal plugin installation..."

            # Check if plugin directory exists
            if [[ ! -d "$plugin_dir" ]]; then
                echo "❌ Terminal plugin directory not found: $plugin_dir"
                return 1
            fi

            # Check required plugin files
            for file in "${required_files[@]}"; do
                if [[ ! -f "$plugin_dir/$file" ]]; then
                    echo "❌ Required plugin file missing: $file"
                    return 1
                fi
            done

            # Validate manifest.json structure
            if ! python3 -c "import json; json.load(open(\"$plugin_dir/manifest.json\"))" 2>/dev/null; then
                echo "❌ Invalid manifest.json structure"
                return 1
            fi

            echo "✅ Terminal plugin files validated"
            return 0
        }

        # Function to check hidden files visibility configuration
        check_hidden_files_config() {
            local app_config=".obsidian/app.json"

            echo "Checking hidden files visibility configuration..."

            if [[ -f "$app_config" ]]; then
                # Check if showUnsupportedFiles is enabled
                if grep -q "\"showUnsupportedFiles\".*true" "$app_config" 2>/dev/null; then
                    echo "✅ Hidden files visibility enabled"
                    return 0
                else
                    echo "⚠️ Hidden files visibility may not be configured"
                    echo "ℹ️ You may need to enable hidden files in Obsidian settings manually"
                    return 1
                fi
            else
                echo "⚠️ Obsidian app.json not found"
                echo "ℹ️ Hidden files configuration may need manual setup"
                return 1
            fi
        }

        # Function to verify Claude domain selector
        verify_domain_selector() {
            local selector_script=".obsidian/plugins/terminal/claude-domain-selector.sh"

            echo "Checking Claude domain selector..."

            if [[ ! -f "$selector_script" ]]; then
                echo "❌ Domain selector script not found: $selector_script"
                return 1
            fi

            if [[ ! -x "$selector_script" ]]; then
                echo "❌ Domain selector script not executable"
                return 1
            fi

            # Basic syntax check
            if ! bash -n "$selector_script" 2>/dev/null; then
                echo "❌ Domain selector script has syntax errors"
                return 1
            fi

            echo "✅ Domain selector script validated"
            return 0
        }

        # Function to verify Claude can launch
        verify_claude_launch() {
            echo "Checking Claude Code availability..."

            local claude_commands=("claude" "claude-code" "@anthropic-ai/claude-code")
            local claude_found=false

            for cmd in "${claude_commands[@]}"; do
                if command -v "$cmd" &>/dev/null; then
                    echo "✅ Claude Code found: $cmd"

                    # Test version command (quick check)
                    if timeout 3 "$cmd" --version &>/dev/null; then
                        echo "✅ Claude Code responds to version check"
                    else
                        echo "⚠️ Claude Code found but may not be responding properly"
                    fi
                    claude_found=true
                    break
                fi
            done

            if ! $claude_found; then
                echo "❌ Claude Code not found in PATH"
                echo "ℹ️ Install Claude Code: npm install -g @anthropic-ai/claude-code"
                return 1
            fi

            return 0
        }

        # Function to check terminal profile configuration
        check_terminal_profile() {
            local profile_config=".obsidian/plugins/terminal/data.json"

            echo "Checking terminal profile configuration..."

            if [[ ! -f "$profile_config" ]]; then
                echo "❌ Terminal profile configuration not found: $profile_config"
                return 1
            fi

            # Validate JSON structure
            if ! python3 -c "import json; json.load(open(\"$profile_config\"))" 2>/dev/null; then
                echo "❌ Invalid terminal profile JSON structure"
                return 1
            fi

            # Check for Claude terminal profile
            if grep -q "claudeTerminal\|Claude.*Terminal" "$profile_config" 2>/dev/null; then
                echo "✅ Claude terminal profile configured"
                return 0
            else
                echo "⚠️ Claude terminal profile not found in configuration"
                return 1
            fi
        }

        # Function to verify MCP configuration
        verify_mcp_config() {
            local mcp_config=".mcp.json"

            echo "Checking MCP server configuration..."

            if [[ ! -f "$mcp_config" ]]; then
                echo "ℹ️ MCP configuration not found (optional)"
                return 0
            fi

            # Validate JSON structure
            if ! python3 -c "import json; json.load(open(\"$mcp_config\"))" 2>/dev/null; then
                echo "⚠️ Invalid MCP configuration JSON structure"
                return 1
            fi

            echo "✅ MCP configuration validated"
            return 0
        }

        # Function to test framework components visibility
        test_framework_visibility() {
            echo "Checking framework components visibility..."

            local framework_components=(
                ".claude"
                ".obsidian"
                ".mcp.json"
                "CLAUDE.md"
            )

            local visible_count=0
            for component in "${framework_components[@]}"; do
                if [[ -e "$component" ]]; then
                    echo "✅ Component visible: $component"
                    visible_count=$((visible_count + 1))
                else
                    echo "⚠️ Component not found: $component"
                fi
            done

            if [[ $visible_count -eq ${#framework_components[@]} ]]; then
                echo "✅ All framework components visible"
                return 0
            else
                echo "⚠️ Some framework components may not be visible"
                return 1
            fi
        }

        # Run all verification checks
        local verification_errors=0
        local verification_warnings=0

        echo "Running post-installation verification..."

        # Critical verifications (count as errors)
        validate_plugin_installation || verification_errors=$((verification_errors + 1))
        verify_domain_selector || verification_errors=$((verification_errors + 1))
        verify_claude_launch || verification_errors=$((verification_errors + 1))

        # Important verifications (count as warnings)
        check_hidden_files_config || verification_warnings=$((verification_warnings + 1))
        check_terminal_profile || verification_warnings=$((verification_warnings + 1))
        test_framework_visibility || verification_warnings=$((verification_warnings + 1))

        # Optional verifications
        verify_mcp_config

        # Report results
        echo ""
        echo "=== Verification Summary ==="

        if [[ $verification_errors -eq 0 ]]; then
            echo "✅ Core installation verified successfully!"

            if [[ $verification_warnings -eq 0 ]]; then
                echo "✅ All optional components configured perfectly!"
                echo ""
                echo "🎉 Obsidian Terminal integration is ready!"
                echo ""
                echo "Next steps:"
                echo "1. Open Obsidian"
                echo "2. Enable the Terminal plugin in Community plugins"
                echo "3. Open terminal with Ctrl/Cmd + \`"
                echo "4. Select \"Claude Terminal\" profile"
                echo "5. Choose your domain and start coding!"
                exit 0
            else
                echo "⚠️ Installation successful with $verification_warnings minor issues"
                echo "ℹ️ The integration will work, but some features may need manual configuration"
                exit 1  # Warning - works but not perfect
            fi
        else
            echo "❌ Installation verification failed with $verification_errors critical errors"
            echo "Please review the issues above and retry the installation"
            exit 2  # Block - critical issues found
        fi
    fi
fi

# Not an Obsidian installation command, allow continuation
exit 0

VERIFICATION_EOF
'

exit 0  # Success