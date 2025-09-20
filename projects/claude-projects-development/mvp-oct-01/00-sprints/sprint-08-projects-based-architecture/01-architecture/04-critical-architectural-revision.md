# Critical Architectural Revision: .claude Directory Location

## The Problem

Claude Code only reads `.claude` configuration from the directory where it's started, NOT from parent directories or other locations. This fundamentally affects our architecture.

## Implications

### Current Assumption (INCORRECT)
```
User starts Claude Code in: projects/deep-research/kuka-project/
Claude Code would read: /Users/stephan/GitHub/claude-projects/.claude/
```

### Actual Behavior (CORRECT)
```
User starts Claude Code in: projects/deep-research/kuka-project/
Claude Code looks for: projects/deep-research/kuka-project/.claude/
If not found: No configuration loaded
```

## Architectural Solutions

### Solution 1: Symlink Strategy
Create `.claude` symlinks in each domain/project pointing to the root `.claude`:

```bash
cd projects/deep-research/
ln -s ../../.claude .claude

cd projects/app-prototyping/
ln -s ../../.claude .claude

cd projects/claude-projects-development/
ln -s ../../.claude .claude
```

**Pros**:
- Simple implementation
- Maintains single source of truth
- Works with existing structure

**Cons**:
- Symlinks may not work on all systems
- Git handling of symlinks varies

### Solution 2: Copy Strategy
The launcher copies relevant `.claude` components to the working directory:

```bash
# When launching in deep-research domain
cp -r $CLAUDE_ROOT/.claude/output-styles/deep-research.md \
      projects/deep-research/.claude/output-styles/

cp -r $CLAUDE_ROOT/.claude/agents/deep-research-*.md \
      projects/deep-research/.claude/agents/
```

**Pros**:
- Works on all systems
- Can filter to domain-specific components

**Cons**:
- Synchronization challenges
- Potential for drift

### Solution 3: Root Launch Strategy (RECOMMENDED)
Always launch Claude Code from the root, but use commands to navigate:

```bash
# Launcher stays in claude-projects root
cd /Users/stephan/GitHub/claude-projects

# But immediately navigates to domain after launch
claude --output-style deep-research \
      --init-command "cd projects/deep-research/kuka-project"
```

**Pros**:
- .claude is always accessible
- No duplication or symlinks
- Single source of truth

**Cons**:
- Requires Claude Code to support init-command or similar
- Working directory initially wrong

### Solution 4: Domain-Level .claude Directories
Each domain has its own complete `.claude` configuration:

```
projects/
├── deep-research/
│   └── .claude/
│       ├── output-styles/deep-research.md
│       └── agents/deep-research-*.md
├── app-prototyping/
│   └── .claude/
│       ├── output-styles/app-prototyping.md
│       └── agents/app-prototyping-*.md
```

**Pros**:
- True domain isolation
- Works with Claude Code's expectations
- Can have domain-specific configurations

**Cons**:
- Duplication of framework components
- Maintenance overhead
- Synchronization needed

## Revised Terminal Launcher Design

Based on Solution 3 (Root Launch) with fallback to Solution 1 (Symlinks):

```bash
#!/bin/bash

CLAUDE_ROOT="/Users/stephan/GitHub/claude-projects"

launch_claude_in_domain() {
    local domain="$1"
    local project="$2"

    # Always start from root (where .claude lives)
    cd "$CLAUDE_ROOT"

    # Determine output-style
    local style=$(detect_output_style "$domain")

    # Build navigation path
    local nav_path="projects/$domain"
    [ -n "$project" ] && nav_path="$nav_path/$project"

    # Launch Claude with context
    echo "Launching Claude Code..."
    echo "  Configuration: $CLAUDE_ROOT/.claude/"
    echo "  Output Style: $style"
    echo "  Working in: $nav_path"
    echo ""
    echo "After launch, navigate to your project with:"
    echo "  cd $nav_path"
    echo ""

    # Launch Claude Code with output-style
    claude --output-style "$style"
}
```

## Immediate Actions Required

### 1. Test Claude Code Behavior
```bash
# Test 1: Verify .claude reading behavior
cd projects/deep-research/
claude  # Does it find ../../.claude/?

# Test 2: Check symlink support
ln -s ../../.claude .claude
claude  # Does it follow the symlink?

# Test 3: Check if output-style flag works from root
cd /Users/stephan/GitHub/claude-projects
claude --output-style deep-research
# Then manually: cd projects/deep-research/
```

### 2. Determine Best Approach
Based on test results:
- If symlinks work → Solution 1
- If init-command exists → Solution 3
- If neither → Solution 4 (domain-level .claude)

### 3. Update Architecture
- Revise launcher design
- Update deployment strategy
- Modify domain isolation approach

## Questions for Implementation

1. **Does Claude Code support any form of init-command or startup script?**
2. **Can Claude Code follow symlinks to .claude directory?**
3. **Should we maintain single .claude or distribute to domains?**
4. **What's the Git strategy for symlinks or copies?**

## Recommended Next Steps

1. Run the tests above to verify Claude Code behavior
2. Choose solution based on test results
3. Implement chosen solution in launcher
4. Document the configuration strategy
5. Update CLAUDE.md with new understanding