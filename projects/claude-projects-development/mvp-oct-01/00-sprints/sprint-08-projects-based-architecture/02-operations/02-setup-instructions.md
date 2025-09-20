# Domain Setup Instructions

## Quick Start

### 1. Test the New Launcher

```bash
# Navigate to terminal plugin directory
cd /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/

# Test the new launcher
./claude-terminal-v2
```

### 2. Replace Original Launcher (When Ready)

```bash
# Backup original
cp claude-terminal claude-terminal.backup

# Replace with new version
cp claude-terminal-v2 claude-terminal
```

## Domain Configuration

### Current Domains

| Domain | Directory | Output-Style | Status |
|--------|-----------|--------------|--------|
| deep-research | `projects/deep-research/` | `deep-research` | ✅ Ready |
| claude-projects-development | `projects/claude-projects-development/` | `claude-projects-builder` | ✅ Ready |
| app-prototyping | Not created yet | `app-prototyping-rapid` | ⏳ Pending |

### Adding New Domains

1. **Create Domain Directory**
```bash
mkdir -p projects/[domain-name]
```

2. **Symlink Will Auto-Create**
The launcher automatically creates the `.claude` symlink on first use

3. **Optional: Create Output-Style**
```bash
# Create domain-specific output-style
.claude/output-styles/[domain-name].md
```

## Launcher Usage

### Interactive Mode
```bash
# Start launcher in Obsidian terminal
# (Just press Enter in terminal, it auto-runs)

# You'll see:
╔══════════════════════════════════════════╗
║     🚀 Select Your Domain                ║
╚══════════════════════════════════════════╝

1) deep-research            → deep-research
2) claude-projects-development → claude-projects-builder

Select [1-2] or Enter:
```

### Direct Launch (Future)
```bash
# Launch specific domain directly
claude deep-research

# Launch without domain
claude --no-domain
```

## Verification Steps

### 1. Check Symlinks
```bash
# Verify symlinks exist and work
ls -la projects/*/claude

# Should show:
# deep-research/.claude -> ../../.claude
# claude-projects-development/.claude -> ../../.claude
```

### 2. Test Domain Launch
```bash
# Launch each domain and verify:
1. Correct working directory
2. Output-style loaded
3. Configuration accessible
```

### 3. Test Claude Code Commands
```bash
# After launching in a domain, test:
/output-style  # Should show current style
/help          # Should show available commands
```

## Troubleshooting

### Issue: "No domains found"
**Solution**: Check that `projects/` directory exists and contains domain folders

### Issue: ".claude not found"
**Solution**: Launcher should auto-create symlink. If not:
```bash
cd projects/[domain]
ln -s ../../.claude .claude
```

### Issue: Output-style not loading
**Solution**: Verify output-style file exists:
```bash
ls .claude/output-styles/[domain].md
```

### Issue: Claude binary not found
**Solution**: Check Claude installation:
```bash
ls /Users/stephan/.local/share/claude/versions/
which claude
```

## Best Practices

### 1. Domain Naming
- Use kebab-case: `my-domain-name`
- Keep names short and descriptive
- Match output-style names when possible

### 2. Project Organization
```
projects/
└── [domain]/
    ├── .claude -> ../../.claude  # Auto-created
    └── [project-name]/
        ├── 00-pm/
        ├── 00-sprints/
        └── 99-research/
```

### 3. Output-Style Mapping
- Domain name should match output-style name when possible
- Use special mappings for exceptions (see launcher code)

## Advanced Configuration

### Custom Domain Descriptions
Edit the launcher's `get_domain_description()` function:
```bash
"my-domain")
    echo "My custom domain description"
    ;;
```

### Custom Output-Style Mapping
Edit the launcher's `detect_output_style()` function:
```bash
"my-domain")
    echo "my-custom-style"
    ;;
```

## Testing Checklist

- [ ] Launcher displays menu correctly
- [ ] Domain selection works
- [ ] Symlinks created automatically
- [ ] Output-styles load properly
- [ ] Working directory set correctly
- [ ] Claude Code launches successfully
- [ ] Configuration accessible in domain

## Next Steps

1. **User Testing**: Have users test the new launcher
2. **Documentation**: Update main README with new workflow
3. **Enhancement**: Add project-level selection
4. **Integration**: Update hooks to respect domain context