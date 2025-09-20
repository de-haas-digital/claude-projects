# Component Distribution Strategy

## Executive Summary

Claude Code reads ONLY from the `.claude/` directory in its current working directory. Therefore, each domain workspace MUST have its own `.claude/` directory containing all components it needs to function.

## Distribution Architecture

### Source of Truth
```
/Users/stephan/GitHub/claude-projects/.claude/
├── agents/           # ALL agents (all domains)
├── hooks/            # ALL hooks (all domains)
├── output-styles/    # ALL output-styles (all domains)
├── commands/         # ALL commands (all domains)
└── scripts/          # Distribution and maintenance scripts
```

### Domain Distributions
Each domain receives a SUBSET of components based on its needs:

```
projects/{DOMAIN}/.claude/
├── agents/           # Domain-specific + universal agents
├── hooks/            # Framework + domain-specific hooks
├── output-styles/    # Domain style + shared styles
├── commands/         # Domain commands + universal commands
└── settings.json     # Domain-specific configuration
```

## Component Categories

### 1. Universal Components (ALL domains)
Components that every domain needs to function properly:

**Hooks (Framework)**:
- All `*-framework-*.sh` hooks (13 hooks)
- Provide core methodology enforcement
- Ensure consistent behavior across domains

**Output-Styles**:
- `documentation-writer.md` (shared utility style)

**Commands**:
- `help.md`
- `status.md`

### 2. Domain-Specific Components
Components that only go to their respective domain:

**Development Domain** (`claude-projects-development`):
- **Output-style**: `claude-projects-builder.md`
- **Agents**: `claude-projects-*.md` (5 agents)
- **Hooks**: `*-builder-*.sh` (when created)
- **Commands**: `builder-*.md`

**Research Domain** (`deep-research`):
- **Output-style**: `deep-research.md`
- **Agents**: `deep-research-*.md` (11 agents + schema)
- **Hooks**: `*-research-*.sh` (6 hooks)
- **Commands**: `research-*.md` (when created)

**App Prototyping Domain** (`app-prototyping`):
- **Output-style**: `app-prototyping-rapid.md`
- **Agents**: `app-prototyping-*.md` (when created)
- **Hooks**: `*-prototyping-*.sh` (when created)
- **Commands**: `prototyping-*.md` (when created)

### 3. Master-Only Components
Components that stay in master and are NOT distributed:

- `MANIFEST.md` files
- Distribution scripts (`scripts/distribute.sh`)
- Backup directories
- Development artifacts

## Distribution Rules

### Rule 1: Domain Matching
Components are distributed based on filename patterns:
- `{domain}-*.md` → Goes to that domain
- `*-{domain}-*.sh` → Goes to that domain
- Universal patterns → Goes to all domains

### Rule 2: No Orphaned Components
Every component must either:
- Be distributed to at least one domain
- Be explicitly marked as master-only

### Rule 3: Settings Generation
Each domain gets a generated `settings.json` that:
- Includes framework hooks
- Includes domain-specific hooks
- Has domain-appropriate configuration

### Rule 4: Conflict Resolution
If a component could go to multiple domains:
- Universal components go to all
- Domain-specific stay in their domain
- Conflicts logged for manual review

## Implementation Plan

### Phase 1: Create Distribution Script
Location: `.claude/scripts/distribute.sh`

```bash
#!/bin/bash
# Distribute components from master to domains

MASTER_DIR="$HOME/GitHub/claude-projects/.claude"
DOMAINS=("claude-projects-development" "deep-research" "app-prototyping")

for domain in "${DOMAINS[@]}"; do
  DOMAIN_DIR="$HOME/GitHub/claude-projects/projects/$domain/.claude"

  # Create domain .claude if needed
  mkdir -p "$DOMAIN_DIR"/{agents,hooks,output-styles,commands}

  # Copy universal components
  cp "$MASTER_DIR"/hooks/*-framework-*.sh "$DOMAIN_DIR/hooks/"
  cp "$MASTER_DIR"/output-styles/documentation-writer.md "$DOMAIN_DIR/output-styles/"
  cp "$MASTER_DIR"/commands/{help,status}.md "$DOMAIN_DIR/commands/" 2>/dev/null

  # Copy domain-specific components
  cp "$MASTER_DIR"/agents/${domain}-*.md "$DOMAIN_DIR/agents/" 2>/dev/null
  cp "$MASTER_DIR"/hooks/*-${domain#*-}-*.sh "$DOMAIN_DIR/hooks/" 2>/dev/null
  cp "$MASTER_DIR"/output-styles/${domain}.md "$DOMAIN_DIR/output-styles/" 2>/dev/null

  # Generate settings.json
  generate_settings_for_domain "$domain" > "$DOMAIN_DIR/settings.json"
done
```

### Phase 2: Restore Missing Components
Since many components were deleted (per git status), we need to:
1. Restore deleted agents from git history
2. Restore deleted hooks from git history
3. Place them in master `.claude/` directory

### Phase 3: Execute Distribution
1. Run distribution script
2. Verify each domain has required components
3. Test Claude Code functionality in each domain

### Phase 4: Create Maintenance Workflow
1. All new components created in master
2. Distribution script run after changes
3. Domains receive updates automatically

## Validation Strategy

### Test 1: Component Availability
For each domain:
- Start Claude Code from domain directory
- Verify output-styles are available
- Verify hooks are triggered
- Verify agents can be invoked

### Test 2: Isolation
- Verify development domain can't see research components
- Verify research domain can't see builder components
- Verify framework components available everywhere

### Test 3: Settings Loading
- Verify each domain loads its own settings.json
- Verify hooks are properly configured
- Verify no conflicts or errors

## Benefits

1. **Clarity**: Each domain has exactly what it needs
2. **Isolation**: Domains can't interfere with each other
3. **Maintenance**: Single source of truth in master
4. **Automation**: Distribution is scripted and repeatable
5. **Flexibility**: Easy to add new domains or components

## Migration Path

1. **Backup current state** (already have git history)
2. **Restore deleted components** to master
3. **Create distribution script**
4. **Run initial distribution**
5. **Validate all domains work**
6. **Document process** for team

## Success Criteria

- [ ] All domains have functioning `.claude/` directories
- [ ] Claude Code works correctly from any domain
- [ ] No missing components or broken references
- [ ] Distribution is automated and repeatable
- [ ] Clear documentation for adding new domains