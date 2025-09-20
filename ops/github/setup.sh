#!/bin/bash

# setup.sh - Initial GitHub configuration and repository setup
# Part of the simplified GitHub integration system

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Help function
show_help() {
    cat << EOF
setup.sh - Initial GitHub Configuration and Repository Setup

USAGE:
    setup.sh [OPTIONS] [ACTION]

ACTIONS:
    init            Initialize new repository with GitHub integration
    configure       Configure existing repository for GitHub operations
    team            Set up team access and collaboration settings
    templates       Install GitHub templates (issues, PRs, etc.)
    workflows       Set up GitHub Actions workflows
    hooks           Configure git hooks for quality automation
    all             Perform complete setup (default)

OPTIONS:
    -r, --repo REPO         GitHub repository (owner/repo format)
    -n, --name NAME         Repository name for new repositories
    -d, --description DESC  Repository description
    -p, --private          Create private repository
    -t, --team TEAM         Team name for access configuration
    -l, --license LICENSE   License type (mit, apache, gpl, etc.)
    -f, --force            Overwrite existing configuration
    -y, --yes              Answer yes to all prompts
    -v, --verbose          Verbose output with detailed steps
    -h, --help             Show this help message

EXAMPLES:
    # Complete setup for new repository
    setup.sh init -n "my-project" -d "My awesome project"

    # Configure existing repository
    setup.sh configure -r "owner/repo"

    # Set up team collaboration
    setup.sh team -t "developers" -r "owner/repo"

    # Install just the templates
    setup.sh templates

    # Complete setup with private repository
    setup.sh all -n "secret-project" -p -l mit

FEATURES:
    - Repository initialization with best practices
    - GitHub templates for issues and pull requests
    - Quality automation workflows
    - Team access and collaboration setup
    - Integration with cpd-quality and github-ops
    - Git hooks for automated quality checks
EOF
}

# Parse command line arguments
ACTION="all"
REPO=""
NAME=""
DESCRIPTION=""
PRIVATE=false
TEAM=""
LICENSE=""
FORCE=false
YES=false
VERBOSE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        init|configure|team|templates|workflows|hooks|all)
            ACTION="$1"
            shift
            ;;
        -r|--repo)
            REPO="$2"
            shift 2
            ;;
        -n|--name)
            NAME="$2"
            shift 2
            ;;
        -d|--description)
            DESCRIPTION="$2"
            shift 2
            ;;
        -p|--private)
            PRIVATE=true
            shift
            ;;
        -t|--team)
            TEAM="$2"
            shift 2
            ;;
        -l|--license)
            LICENSE="$2"
            shift 2
            ;;
        -f|--force)
            FORCE=true
            shift
            ;;
        -y|--yes)
            YES=true
            shift
            ;;
        -v|--verbose)
            VERBOSE=true
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Prompt for user input with default
prompt_input() {
    local prompt="$1"
    local default="$2"
    local var_name="$3"
    
    if [[ "$YES" == "true" ]]; then
        eval "$var_name=\"$default\""
        return
    fi
    
    local input
    read -p "$prompt [$default]: " input
    eval "$var_name=\"${input:-$default}\""
}

# Confirm action with user
confirm_action() {
    local message="$1"
    
    if [[ "$YES" == "true" ]]; then
        return 0
    fi
    
    local response
    read -p "$message (y/N): " response
    case "$response" in
        [yY][eE][sS]|[yY])
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

# Auto-detect repository from git remote
detect_repo() {
    if [[ -z "$REPO" ]]; then
        log "Auto-detecting repository from git remote..."
        
        if cd "$PROJECT_ROOT" 2>/dev/null && git remote -v >/dev/null 2>&1; then
            local origin_url=$(git remote get-url origin 2>/dev/null || echo "")
            if [[ "$origin_url" =~ github\.com[:/]([^/]+/[^/]+)(\.git)?$ ]]; then
                REPO="${BASH_REMATCH[1]}"
                log "Detected repository: $REPO"
            else
                warn "Could not parse GitHub repository from remote URL: $origin_url"
            fi
        else
            log "Not in a git repository - will set up new repository"
        fi
    fi
}

# Initialize new repository
init_repository() {
    log "Initializing new GitHub repository..."
    
    # Gather repository information
    if [[ -z "$NAME" ]]; then
        prompt_input "Repository name" "$(basename "$PROJECT_ROOT")" "NAME"
    fi
    
    if [[ -z "$DESCRIPTION" ]]; then
        prompt_input "Repository description" "A Claude Code project" "DESCRIPTION"
    fi
    
    if [[ -z "$LICENSE" ]]; then
        prompt_input "License type (mit/apache/gpl/none)" "mit" "LICENSE"
    fi
    
    # Set up local git repository if not already initialized
    cd "$PROJECT_ROOT"
    if [[ ! -d ".git" ]]; then
        log "Initializing git repository..."
        git init
        success "Git repository initialized"
    fi
    
    # Create basic project structure
    setup_project_structure
    
    # Create initial files
    create_initial_files
    
    log "Repository initialization prepared"
    log "Use github-ops agent to create the GitHub repository with these settings:"
    log "  Name: $NAME"
    log "  Description: $DESCRIPTION"
    log "  Private: $PRIVATE"
    log "  License: $LICENSE"
}

# Set up project structure
setup_project_structure() {
    log "Setting up project structure..."
    
    # Create essential directories
    mkdir -p .github/{workflows,ISSUE_TEMPLATE,PULL_REQUEST_TEMPLATE}
    mkdir -p .claude/{agents,output-styles}
    mkdir -p projects/
    mkdir -p ops/github/
    mkdir -p docs/
    
    if [[ "$VERBOSE" == "true" ]]; then
        log "Created directory structure"
    fi
}

# Create initial files
create_initial_files() {
    log "Creating initial configuration files..."
    
    # Create .gitignore if it doesn't exist
    if [[ ! -f ".gitignore" || "$FORCE" == "true" ]]; then
        cat > .gitignore << 'EOF'
# Claude Code
.claude/tmp/
tmp/
*.log

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
*.swo

# Dependencies
node_modules/
vendor/

# Environment
.env
.env.local
EOF
        success "Created .gitignore"
    fi
    
    # Create basic README.md if it doesn't exist
    if [[ ! -f "README.md" || "$FORCE" == "true" ]]; then
        cat > README.md << EOF
# $NAME

$DESCRIPTION

## Getting Started

This is a Claude Code project. To get started:

1. Ensure you have Claude Code CLI installed
2. Review the project structure in the \`projects/\` directory
3. Check available agents in \`.claude/agents/\`
4. Explore output-styles in \`.claude/output-styles/\`

## GitHub Integration

This project is set up with GitHub operations automation:

- **Issues**: Automated sync with local backlogs
- **Pull Requests**: Streamlined creation and management
- **Quality**: Automated quality checks and validation
- **Metrics**: Sprint and project reporting

Use the \`github-ops\` agent for all GitHub-related operations.

## Documentation

- Project documentation is in \`docs/\`
- Agent documentation is embedded in agent files
- See \`CLAUDE.md\` for project-specific Claude Code configuration

## Contributing

1. Create a feature branch
2. Make your changes
3. Run quality checks: \`ops/github/quality-check.sh\`
4. Create a pull request: \`ops/github/create-pr.sh\`

## License

$(if [[ "$LICENSE" != "none" ]]; then echo "This project is licensed under the $LICENSE license."; else echo "All rights reserved."; fi)
EOF
        success "Created README.md"
    fi
    
    # Create CLAUDE.md if it doesn't exist
    if [[ ! -f "CLAUDE.md" || "$FORCE" == "true" ]]; then
        cat > CLAUDE.md << 'EOF'
# Claude Code Project Configuration

## Project Guidelines
- Use github-ops agent for all GitHub operations
- Run quality checks before creating pull requests
- Follow conventional commit message format
- Document all agents and output-styles

## GitHub Integration
- Issues are synced with local backlogs in `projects/`
- Pull requests use automated templates and quality checks
- Sprint metrics are generated automatically
- Quality gates are enforced on all PRs

## Agent Usage
- `github-ops`: Handle all GitHub operations (issues, PRs, metrics, quality)
- Use mode-based operation for specific GitHub tasks
- Leverage MCP GitHub server for API access

## Quality Standards
- All code must pass cpd-quality validation
- Documentation must be complete and current
- Tests required for new functionality
- Security scans must pass before merge
EOF
        success "Created CLAUDE.md"
    fi
}

# Install GitHub templates
install_templates() {
    log "Installing GitHub templates..."
    
    # Issue templates
    mkdir -p .github/ISSUE_TEMPLATE
    
    # Bug report template
    if [[ ! -f ".github/ISSUE_TEMPLATE/bug_report.md" || "$FORCE" == "true" ]]; then
        cat > .github/ISSUE_TEMPLATE/bug_report.md << 'EOF'
---
name: Bug Report
about: Create a report to help us improve
title: '[BUG] '
labels: 'bug'
assignees: ''
---

## Bug Description
A clear and concise description of what the bug is.

## To Reproduce
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

## Expected Behavior
A clear and concise description of what you expected to happen.

## Screenshots
If applicable, add screenshots to help explain your problem.

## Environment
- OS: [e.g. macOS, Windows, Linux]
- Claude Code Version: [e.g. 1.0.0]
- Project Type: [e.g. agent, output-style, automation]

## Additional Context
Add any other context about the problem here.
EOF
        success "Created bug report template"
    fi
    
    # Feature request template
    if [[ ! -f ".github/ISSUE_TEMPLATE/feature_request.md" || "$FORCE" == "true" ]]; then
        cat > .github/ISSUE_TEMPLATE/feature_request.md << 'EOF'
---
name: Feature Request
about: Suggest an idea for this project
title: '[FEATURE] '
labels: 'enhancement'
assignees: ''
---

## Feature Description
A clear and concise description of what you want to happen.

## Problem Statement
Is your feature request related to a problem? Please describe.
A clear and concise description of what the problem is. Ex. I'm always frustrated when [...]

## Proposed Solution
Describe the solution you'd like
A clear and concise description of what you want to happen.

## Alternatives Considered
Describe alternatives you've considered
A clear and concise description of any alternative solutions or features you've considered.

## Additional Context
Add any other context or screenshots about the feature request here.

## Implementation Notes
- [ ] Requires new agent
- [ ] Requires new output-style
- [ ] Requires GitHub integration
- [ ] Requires documentation updates
EOF
        success "Created feature request template"
    fi
    
    # Pull request template
    if [[ ! -f ".github/pull_request_template.md" || "$FORCE" == "true" ]]; then
        cat > .github/pull_request_template.md << 'EOF'
## Summary
Brief description of changes in this PR.

## Changes Made
- [ ] Added new feature
- [ ] Fixed bug
- [ ] Updated documentation
- [ ] Refactored code
- [ ] Added tests

## Testing
- [ ] Changes have been tested locally
- [ ] All existing tests pass
- [ ] New tests added for new functionality
- [ ] Quality checks pass (`ops/github/quality-check.sh`)

## Related Issues
Closes #(issue number)

## Screenshots
If applicable, add screenshots to demonstrate the changes.

## Additional Notes
Any additional context, breaking changes, or migration notes.

## Checklist
- [ ] Code follows project conventions
- [ ] Documentation has been updated
- [ ] Quality checks pass
- [ ] Ready for review
EOF
        success "Created pull request template"
    fi
}

# Set up GitHub Actions workflows
setup_workflows() {
    log "Setting up GitHub Actions workflows..."
    
    mkdir -p .github/workflows
    
    # Quality gate workflow (will be created in next step)
    log "Quality gate workflow will be created separately"
    
    # Sprint tracker workflow (will be created in next step)
    log "Sprint tracker workflow will be created separately"
    
    success "Workflow directory prepared"
}

# Configure git hooks
setup_git_hooks() {
    log "Setting up git hooks..."
    
    # Create hooks directory
    mkdir -p .githooks
    
    # Pre-commit hook for quality checks
    if [[ ! -f ".githooks/pre-commit" || "$FORCE" == "true" ]]; then
        cat > .githooks/pre-commit << 'EOF'
#!/bin/bash

# Pre-commit hook for quality validation
# Run basic quality checks before allowing commit

set -e

echo "Running pre-commit quality checks..."

# Check if quality-check script exists
if [[ -f "ops/github/quality-check.sh" ]]; then
    echo "Running quality validation..."
    if ! ops/github/quality-check.sh -c "lint,documentation" -s medium; then
        echo "Quality checks failed. Commit aborted."
        echo "Run 'ops/github/quality-check.sh -f' to auto-fix issues, or use --no-verify to skip."
        exit 1
    fi
fi

echo "Pre-commit checks passed."
EOF
        chmod +x .githooks/pre-commit
        success "Created pre-commit hook"
    fi
    
    # Configure git to use local hooks
    if cd "$PROJECT_ROOT" 2>/dev/null; then
        git config core.hooksPath .githooks
        success "Configured git to use local hooks"
    fi
}

# Set up team access (framework)
setup_team_access() {
    if [[ -n "$TEAM" ]]; then
        log "Setting up team access for: $TEAM"
        
        # Framework for team setup - actual implementation via github-ops agent
        cat > "$PROJECT_ROOT/tmp/team-setup.json" << EOF
{
    "action": "setup_team_access",
    "repository": "$REPO",
    "team": "$TEAM",
    "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "permissions": {
        "read": true,
        "write": true,
        "admin": false
    },
    "branch_protection": {
        "require_reviews": true,
        "dismiss_stale_reviews": true,
        "require_code_owner_reviews": false,
        "required_status_checks": ["quality-gate"]
    }
}
EOF
        
        log "Team setup configuration prepared for github-ops agent"
        log "Configuration file: $PROJECT_ROOT/tmp/team-setup.json"
    else
        log "No team specified - skipping team access setup"
    fi
}

# Main setup orchestration
run_setup() {
    case "$ACTION" in
        init)
            init_repository
            ;;
        configure)
            setup_project_structure
            create_initial_files
            install_templates
            setup_git_hooks
            ;;
        team)
            setup_team_access
            ;;
        templates)
            install_templates
            ;;
        workflows)
            setup_workflows
            ;;
        hooks)
            setup_git_hooks
            ;;
        all)
            init_repository
            install_templates
            setup_workflows
            setup_git_hooks
            setup_team_access
            ;;
        *)
            error "Unknown action: $ACTION"
            exit 1
            ;;
    esac
}

# Main execution
main() {
    log "GitHub Setup Tool"
    log "================="
    
    # Validate dependencies
    if ! command -v git >/dev/null 2>&1; then
        error "Git is required but not installed"
        exit 1
    fi
    
    # Setup configuration
    detect_repo
    
    log "Setup Configuration:"
    log "  Action: $ACTION"
    log "  Repository: ${REPO:-'New repository'}"
    log "  Name: ${NAME:-'Auto-detected'}"
    log "  Private: $PRIVATE"
    log "  Team: ${TEAM:-'None'}"
    log "  Force: $FORCE"
    
    # Confirm setup if not in yes mode
    if ! confirm_action "Proceed with GitHub setup?"; then
        log "Setup cancelled by user"
        exit 0
    fi
    
    # Create temp directory for setup data
    mkdir -p "$PROJECT_ROOT/tmp"
    
    # Run setup
    run_setup
    
    # Final instructions
    echo ""
    success "GitHub setup completed successfully!"
    echo ""
    log "Next steps:"
    log "1. Use 'github-ops' agent for GitHub operations"
    log "2. Run 'ops/github/quality-check.sh' to validate setup"
    log "3. Create first PR with 'ops/github/create-pr.sh'"
    log "4. Review GitHub Actions workflows when they're created"
    echo ""
    log "All GitHub operations are now integrated with Claude Code!"
}

# Script execution guard
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi