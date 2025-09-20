# Component Mapping: Current Installation → GitHub Repositories

## Current Installation Inventory

Location: `~/GitHub/claude-projects/.claude/`

### Agents Directory
```bash
# Let's see what agents we currently have
ls -la ~/.claude/agents/
```

### Hooks Directory
```bash
# Let's see what hooks we currently have
ls -la ~/.claude/hooks/
```

### Output Styles Directory
```bash
# Let's see what styles we currently have
ls -la ~/.claude/output-styles/
```

### Commands Directory
```bash
# Let's see what commands we currently have
ls -la ~/.claude/commands/
```

## Distribution Strategy

### 1. Framework Repository (PUBLIC)
**Purpose**: Basic functionality for all users

**Components to Include**:

#### Hooks
- `universal-*.sh` - All universal hooks
- Any `framework-*.sh` hooks (after renaming from legacy names)

#### Output Styles
- `framework.md` - Basic framework operations

#### Agents
- `framework-helper.md` - Basic helper (create if doesn't exist)

#### Commands
- `help.md` - Help command (if exists)

### 2. Builder Repository (PRIVATE)
**Purpose**: Advanced tools for framework developers

**Components to Include**:

#### Hooks
- `claude-projects-development-*.sh` - All development hooks
- `pre-*-development.sh` - Development-specific hooks
- `post-*-development.sh` - Development-specific hooks

#### Output Styles
- `claude-projects-builder.md` - Meta-architecture builder
- `subagent-builder.md` - Agent creation style (if exists)

#### Agents
- `claude-projects-validation-specialist.md`
- `claude-projects-documentation-generator.md`
- `claude-projects-test-runner.md`
- `claude-projects-subagent-builder.md`
- `claude-projects-hook-manager.md`
- Any other `*-specialist.md` agents

#### Commands
- Any builder-specific commands

### 3. Projects Repository (PRIVATE)
**Purpose**: Curated example projects

**Content to Include**:

#### From `~/GitHub/claude-projects/projects/`

**Deep Research Examples**:
- Select best deep-research projects
- Must have complete sprints
- Good documentation

**App Prototyping Examples**:
- Select best app projects
- Show different architectures
- Include tests

**Lean Canvas Examples**:
- Business validation projects
- Market analysis examples

**Claude Projects Development**:
- Framework extension examples
- Domain creation examples

## Naming Convention Compliance

### Need to Rename (Legacy → New)
- `framework-*` hooks → Keep as-is (framework domain)
- `pre-framework-*` → Keep as-is
- `post-framework-*` → Keep as-is

### Already Correct
- `universal-*` hooks
- `claude-projects-development-*` hooks
- All agents with full names

## Component Quality Check

### Before Including in Repos

1. **Hooks**:
   - [ ] Check for hardcoded paths
   - [ ] Verify exit codes (0, 2, other)
   - [ ] Test timeout < 60 seconds
   - [ ] Remove debug output

2. **Agents**:
   - [ ] Update to latest format
   - [ ] Verify YAML frontmatter
   - [ ] Check tool permissions
   - [ ] Test functionality

3. **Output Styles**:
   - [ ] Verify trigger conditions
   - [ ] Update instructions
   - [ ] Test in context

4. **Commands**:
   - [ ] Verify implementation
   - [ ] Update documentation
   - [ ] Test execution

## File Selection Script

Claude can generate this to identify components:

```bash
#!/bin/bash
# Component inventory for repository distribution

echo "=== FRAMEWORK COMPONENTS (PUBLIC) ==="
echo "Universal Hooks:"
ls -la ~/.claude/hooks/universal-*.sh 2>/dev/null

echo "Framework Hooks:"
ls -la ~/.claude/hooks/framework-*.sh 2>/dev/null

echo "Framework Styles:"
ls -la ~/.claude/output-styles/framework.md 2>/dev/null

echo ""
echo "=== BUILDER COMPONENTS (PRIVATE) ==="
echo "Development Hooks:"
ls -la ~/.claude/hooks/claude-projects-development-*.sh 2>/dev/null

echo "Specialist Agents:"
ls -la ~/.claude/agents/*-specialist.md 2>/dev/null

echo "Builder Styles:"
ls -la ~/.claude/output-styles/claude-projects-builder.md 2>/dev/null

echo ""
echo "=== PROJECT EXAMPLES (PRIVATE) ==="
echo "Domains with projects:"
ls -d ~/GitHub/claude-projects/projects/*/ 2>/dev/null
```

## MCP Configuration Distribution

### Framework Repository
**Include**: `.mcp.json` with:
- filesystem
- claude-api
- sequential-thinking
- web-search

### Builder Repository
**No additional MCP** - uses framework's configuration

### Projects Repository
**No MCP needed** - just examples

## Special Considerations

### 1. Sensitive Information
- [ ] Remove any API keys
- [ ] Remove personal paths
- [ ] Remove private data
- [ ] Generalize user-specific configs

### 2. Path Handling
- [ ] Use `~/` not `/Users/username/`
- [ ] Use relative paths where possible
- [ ] Handle Windows/Mac/Linux differences

### 3. Dependencies
- [ ] Document Python requirements
- [ ] Note Node.js version needs
- [ ] List any system dependencies

## Validation Before Publishing

### Framework Repo Checklist
- [ ] README.md with hidden instructions
- [ ] .mcp.json with correct servers
- [ ] Basic .claude/ components
- [ ] CLAUDE.md documentation
- [ ] No private information

### Builder Repo Checklist
- [ ] README.md explains extension
- [ ] Advanced components only
- [ ] No duplication with framework
- [ ] Private repository setting

### Projects Repo Checklist
- [ ] Quality examples selected
- [ ] Each project documented
- [ ] Sprints are complete
- [ ] Learning path clear
- [ ] Private repository setting