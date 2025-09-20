# Hook Path Resolution Fix

## Problem Statement

Hooks are being executed from the wrong location:
```
PreToolUse:Write [$PWD/.claude/hooks/pre-framework-approval-enforcement.sh]
failed with non-blocking status code 127: /bin/sh:
/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp/00-sprints/.claude/hooks/pre-framework-approval-enforcement.sh: No such file or directory
```

The system is looking for hooks in `$PWD/.claude/hooks/` instead of the domain's `.claude/hooks/` directory.

## Root Cause

Claude Code is trying to execute hooks from the current working directory (`00-sprints/`) rather than from the domain directory structure.

## Solution

### Correct Hook Resolution Path

Hooks should resolve in this order:

1. **Domain hooks**: `/Users/stephan/GitHub/claude-projects/projects/{domain}/.claude/hooks/`
2. **Universal hooks**: `/Users/stephan/GitHub/claude-projects/.claude/hooks/` (distributed to domains)
3. **NOT from PWD**: Never from `$PWD/.claude/hooks/`

### Implementation Fix

#### 1. Hook Executor Update

```bash
#!/bin/bash
# hook-executor.sh - Correctly resolve and execute hooks

# Determine domain from path
get_domain_from_path() {
  local current_path="$PWD"

  # Check if we're in a projects/{domain} structure
  if [[ "$current_path" =~ projects/([^/]+) ]]; then
    echo "${BASH_REMATCH[1]}"
  else
    echo ""
  fi
}

# Find hook in correct location
find_hook() {
  local hook_name="$1"
  local domain=$(get_domain_from_path)

  # Priority 1: Domain-specific hook
  if [[ -n "$domain" ]]; then
    local domain_hook="$HOME/GitHub/claude-projects/projects/$domain/.claude/hooks/$hook_name"
    if [[ -x "$domain_hook" ]]; then
      echo "$domain_hook"
      return 0
    fi
  fi

  # Priority 2: Universal hook (copied to domain)
  # These are distributed by claude-terminal to domain directories

  # NOT: Never use $PWD/.claude/hooks

  return 1
}

# Execute hook with proper context
execute_hook() {
  local event="$1"
  local hook_pattern="${event}-*.sh"

  local domain=$(get_domain_from_path)
  if [[ -z "$domain" ]]; then
    echo "⚠️  Not in a domain directory, skipping hooks"
    return 0
  fi

  local hooks_dir="$HOME/GitHub/claude-projects/projects/$domain/.claude/hooks"

  if [[ ! -d "$hooks_dir" ]]; then
    echo "ℹ️  No hooks directory for domain: $domain"
    return 0
  fi

  # Execute all matching hooks
  for hook in "$hooks_dir"/$hook_pattern; do
    if [[ -x "$hook" ]]; then
      echo "🪝 Executing: $(basename "$hook")"
      "$hook"
      local exit_code=$?

      if [[ $exit_code -eq 2 ]]; then
        echo "🛑 Hook blocked execution"
        return 2
      elif [[ $exit_code -ne 0 ]]; then
        echo "⚠️  Hook warning (exit code: $exit_code)"
      fi
    fi
  done

  return 0
}
```

#### 2. Settings.json Configuration

Update domain settings to use absolute paths:

```json
{
  "hooks": {
    "pre-write": [
      {
        "pattern": "*.sh",
        "command": "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/hooks/pre-framework-validate-structure.sh"
      }
    ],
    "post-write": [
      {
        "pattern": "sprint-*/README.md",
        "command": "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/hooks/post-framework-trigger-validation.sh"
      }
    ]
  }
}
```

#### 3. Environment Variable Solution

Set domain context via environment:

```bash
# Set domain context
export CLAUDE_DOMAIN="claude-projects-development"
export CLAUDE_HOOKS_DIR="$HOME/GitHub/claude-projects/projects/$CLAUDE_DOMAIN/.claude/hooks"

# Claude Code can then use
HOOK_PATH="$CLAUDE_HOOKS_DIR/$HOOK_NAME"
```

### Migration Path

#### Step 1: Update Hook References

```bash
#!/bin/bash
# migrate-hook-paths.sh

# Find all settings.json files
find "$HOME/GitHub/claude-projects/projects" -name "settings.json" -path "*/.claude/*" | while read -r settings_file; do
  echo "Updating: $settings_file"

  # Extract domain from path
  domain=$(echo "$settings_file" | sed -n 's|.*/projects/\([^/]*\)/.*|\1|p')

  # Update hook paths to use absolute paths
  jq --arg domain "$domain" '
    .hooks |= with_entries(
      .value |= map(
        if .command | startswith("./") or startswith("../") then
          .command = "/Users/stephan/GitHub/claude-projects/projects/\($domain)/.claude/hooks/" + (.command | split("/")[-1])
        else
          .
        end
      )
    )
  ' "$settings_file" > "${settings_file}.tmp"

  mv "${settings_file}.tmp" "$settings_file"
done
```

#### Step 2: Create Hook Registry

```json
{
  "version": "2.0",
  "domains": {
    "claude-projects-development": {
      "path": "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development",
      "hooks_dir": "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/hooks",
      "active_hooks": [
        "pre-framework-validate-structure.sh",
        "post-framework-trigger-validation.sh",
        "pre-framework-approval-enforcement.sh"
      ]
    },
    "deep-research": {
      "path": "/Users/stephan/GitHub/claude-projects/projects/deep-research",
      "hooks_dir": "/Users/stephan/GitHub/claude-projects/projects/deep-research/.claude/hooks",
      "active_hooks": [
        "pre-research-validate-plan.sh",
        "post-research-check-quality.sh"
      ]
    },
    "lean-canvas": {
      "path": "/Users/stephan/GitHub/claude-projects/projects/lean-canvas",
      "hooks_dir": "/Users/stephan/GitHub/claude-projects/projects/lean-canvas/.claude/hooks",
      "active_hooks": [
        "pre-canvas-validate-structure.sh",
        "post-canvas-check-iteration.sh",
        "post-canvas-wait-for-research.sh"
      ]
    }
  }
}
```

### Testing

#### Test Hook Resolution

```bash
#!/bin/bash
# test-hook-resolution.sh

# Test from different directories
test_dirs=(
  "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints"
  "/Users/stephan/GitHub/claude-projects/projects/deep-research/test-project"
  "/Users/stephan/GitHub/claude-projects/projects/lean-canvas/startup-validator"
)

for dir in "${test_dirs[@]}"; do
  echo "Testing from: $dir"
  cd "$dir"

  # Get domain
  domain=$(echo "$dir" | sed -n 's|.*/projects/\([^/]*\)/.*|\1|p')
  echo "  Domain: $domain"

  # Check hook directory
  hooks_dir="$HOME/GitHub/claude-projects/projects/$domain/.claude/hooks"
  if [[ -d "$hooks_dir" ]]; then
    echo "  ✅ Hooks directory exists"
    ls -la "$hooks_dir" | grep -c "\.sh$" | xargs echo "  Found hooks:"
  else
    echo "  ❌ No hooks directory"
  fi

  echo
done
```

### Immediate Workaround

Until the fix is deployed, use this workaround:

```bash
# Create symlink from working directory to domain hooks
ln -s /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude \
      /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/.claude

# Or set alias in shell
alias claude-code='CLAUDE_HOOKS_DIR=/Users/stephan/GitHub/claude-projects/projects/$(basename $(dirname $(dirname $PWD)))/.claude/hooks claude-code'
```

## Impact

This fix ensures:
1. Hooks execute from correct domain directory
2. No "file not found" errors
3. Consistent hook execution regardless of PWD
4. Proper domain isolation
5. Universal hooks work via distribution

## Rollout Plan

1. **Phase 1**: Update hook resolution logic in Claude Code
2. **Phase 2**: Migrate existing hook configurations
3. **Phase 3**: Update documentation
4. **Phase 4**: Test across all domains
5. **Phase 5**: Remove workarounds