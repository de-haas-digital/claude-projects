# GitHub CLI (gh) Setup Documentation

## Issue Resolution
**Root Cause**: The `gh` CLI tool was not accessible in the PATH, causing GitHub operations to fail.

## Solution Implemented

### 1. Discovery
- Found `gh` CLI already installed via Homebrew at `/opt/homebrew/bin/gh`
- Version: gh version 2.79.0 (2025-09-08)
- Already authenticated with GitHub account

### 2. Current Status
- **Location**: `/opt/homebrew/bin/gh`
- **Authentication**: Active and working
- **Account**: de-haas-digital
- **Token Scopes**: gist, read:org, repo, workflow

### 3. Usage in Claude Code

Since `/opt/homebrew/bin` is not in Claude Code's PATH, use the full path:

```bash
/opt/homebrew/bin/gh issue list
/opt/homebrew/bin/gh pr create
/opt/homebrew/bin/gh repo view
```

### 4. Alternative Solution (if needed)

Create an alias in your shell configuration:
```bash
alias gh='/opt/homebrew/bin/gh'
```

Or add to PATH in your shell rc file:
```bash
export PATH="/opt/homebrew/bin:$PATH"
```

## Testing Commands

```bash
# Check version
/opt/homebrew/bin/gh --version

# Check authentication
/opt/homebrew/bin/gh auth status

# List issues (when in a repo)
/opt/homebrew/bin/gh issue list

# List PRs
/opt/homebrew/bin/gh pr list
```

## Framework Integration

For Claude Code operations requiring GitHub CLI:
1. Always use the full path: `/opt/homebrew/bin/gh`
2. The CLI is already authenticated and ready to use
3. No additional setup required

## Common Operations

### Working with Issues
```bash
# List issues
/opt/homebrew/bin/gh issue list

# View specific issue
/opt/homebrew/bin/gh issue view <number>

# Create new issue
/opt/homebrew/bin/gh issue create --title "Title" --body "Description"
```

### Working with Pull Requests
```bash
# List PRs
/opt/homebrew/bin/gh pr list

# Create PR
/opt/homebrew/bin/gh pr create --title "Title" --body "Description"

# Check PR status
/opt/homebrew/bin/gh pr status
```

### Working with Repositories
```bash
# View repo info
/opt/homebrew/bin/gh repo view

# List user repos
/opt/homebrew/bin/gh repo list <username>
```