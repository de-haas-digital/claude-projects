# Domain Configuration Checklist

## CRITICAL: Required Configuration Files for New Domains

When creating a new domain architecture, ALWAYS create these configuration files:

### 1. Domain CLAUDE.md
**Path**: `projects/{{DOMAIN}}/CLAUDE.md`
```markdown
# {{DOMAIN}} Domain Configuration

**Domain**: {{DOMAIN}}
**Style**: {{DOMAIN}}
**Version**: 1.0
**Type**: framework/domain
**Registry**: public/private

## Purpose
[Domain purpose and description]
```

### 2. Domain settings.local.json
**Path**: `projects/{{DOMAIN}}/.claude/settings.local.json`
```json
{
  "permissions": {
    "allow": [
      "Bash(mkdir:*)",
      "Read(//Users/stephan/GitHub/claude-projects/**)",
      "WebSearch",
      "WebFetch",
      "mcp__claude-api__send-message"
    ]
  },
  "enableAllProjectMcpServers": true,
  "enabledMcpjsonServers": ["claude-api"],
  "outputStyle": "{{DOMAIN}}"
}
```

### 3. Obsidian Terminal Integration
**Path**: `.obsidian/plugins/terminal/claude-terminal`

Add to `get_domain_description()` function (around line 180):
```bash
"{{DOMAIN}}")
    echo "{{DOMAIN_DESCRIPTION}}"
    ;;
```

Add to `detect_output_style()` function (around line 200):
```bash
"{{DOMAIN}}")
    echo "{{DOMAIN}}"
    ;;
```

**Example for communication domain:**
```bash
# In get_domain_description():
"communication")
    echo "Editorial messaging and content optimization"
    ;;

# In detect_output_style():
"communication")
    echo "communication"
    ;;
```

## Validation Checklist

- [ ] `projects/{{DOMAIN}}/CLAUDE.md` created with Style specification
- [ ] `projects/{{DOMAIN}}/.claude/settings.local.json` created with outputStyle
- [ ] Obsidian Terminal updated with domain description
- [ ] Obsidian Terminal updated with output-style detection
- [ ] Output-style file exists at `.claude/output-styles/{{DOMAIN}}.md`
- [ ] Domain README.md created with dual-purpose format (humans + Claude Code)

## Why This Matters

Without these configurations:
- Output-style won't auto-activate when entering domain
- Obsidian Terminal won't show the domain correctly
- Claude Code won't know which style to use
- Users will have to manually activate styles

## Testing After Configuration

1. Restart Claude Code
2. Launch Obsidian Terminal
3. Select the new domain from menu
4. Verify output-style auto-activates
5. Test domain-specific commands

## Common Mistakes to Avoid

- ❌ Creating output-style without settings.local.json
- ❌ Missing outputStyle key in settings.local.json
- ❌ Forgetting Obsidian Terminal integration
- ❌ Not creating CLAUDE.md documentation
- ❌ Using wrong domain name in configurations

## Sprint Process Reminder

This configuration should be part of **Phase 4: Build - Stage 1 (Core Components)** in the 5-phase workflow. Never skip these configuration files!