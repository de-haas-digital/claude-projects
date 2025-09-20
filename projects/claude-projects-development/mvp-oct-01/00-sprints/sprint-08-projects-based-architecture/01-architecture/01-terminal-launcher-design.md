# Claude Terminal Launcher Design

## Overview

An intelligent launcher script for the Obsidian terminal plugin that provides domain-aware Claude Code initialization.

## Core Features

### 1. Domain Discovery
- Scan `projects/` directory for available domains
- Identify domains with active projects
- Check for domain-specific configurations

### 2. Interactive Selection
- Present domains as numbered options
- Show domain descriptions from output-styles
- Allow quick selection via number or name

### 3. Context Switching
- Change directory to selected domain
- Detect appropriate output-style
- Launch Claude Code with correct configuration

## Technical Design

### Script Location
`/Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/claude-terminal`

### Implementation Flow

```bash
#!/bin/bash

# 1. Discover domains
domains=$(ls -d projects/*/ 2>/dev/null | grep -v claude-projects-development)

# 2. Check for domain configurations
for domain in $domains; do
    domain_name=$(basename $domain)
    # Check for output-style
    if [ -f ".claude/output-styles/${domain_name}.md" ]; then
        # Domain is configured
    fi
done

# 3. Present menu
echo "Select a domain to work in:"
select domain in "${domain_list[@]}"; do
    # 4. Change context
    cd "projects/$domain"

    # 5. Detect output-style
    style="${domain_name}"
    if [ -f "../../.claude/output-styles/${style}.md" ]; then
        claude --output-style "$style"
    else
        claude
    fi
    break
done
```

## Domain Mapping

| Domain | Output-Style | Default Project |
|--------|--------------|-----------------|
| deep-research | deep-research | Latest research project |
| app-prototyping | app-prototyping-rapid | Latest prototype |
| claude-projects-development | claude-projects-builder | mvp-oct-01 |

## User Experience

### Launch Sequence
1. User types `claude` in Obsidian terminal
2. Script presents:
   ```
   🚀 Claude Projects Launcher

   Available domains:
   1) deep-research - AI-powered research workflows
   2) app-prototyping - Rapid web application prototypes
   3) claude-projects-development - Framework development

   Select domain [1-3] or 'q' to quit:
   ```
3. User selects domain
4. Script changes to domain directory
5. Claude Code starts with appropriate output-style

### Quick Launch Options
- `claude deep-research` - Direct domain launch
- `claude --last` - Resume last session
- `claude --help` - Show usage

## Integration Points

### With Obsidian Terminal
- Replace default claude command
- Maintain terminal context
- Support command history

### With Claude Code
- Pass output-style parameter
- Set working directory
- Preserve environment variables

## Error Handling

- No domains found → Launch Claude Code in root
- Invalid selection → Re-prompt
- Missing output-style → Use default
- Permission issues → Clear error message

## Future Enhancements

1. **Project-Level Selection**
   - Show projects within domains
   - Remember last project per domain

2. **Smart Defaults**
   - Track usage patterns
   - Suggest most likely domain

3. **Configuration Validation**
   - Check for required components
   - Verify hook compatibility