# Architecture Decisions - Sprint 08

## Key Discovery: Claude Code .claude Directory Behavior

### Finding
Claude Code only reads `.claude` configuration from the **current working directory** where it is launched, not from parent directories.

### Impact
This fundamentally changes how we must approach domain-based configuration distribution.

## Chosen Solution: Hybrid Symlink + Launcher Strategy

### Implementation Approach

1. **Symlink Creation**
   - Each domain gets a symlink to the root `.claude` directory
   - Created automatically by the launcher on first use
   - Enables Claude Code to find configuration in any domain

2. **Intelligent Launcher**
   - Scans `projects/` for available domains
   - Detects domain-specific output-styles
   - Creates symlinks as needed
   - Launches Claude Code with correct context

3. **Domain Detection Logic**
   ```
   Domain Directory → Output-Style Mapping
   claude-projects-development → claude-projects-builder
   app-prototyping → app-prototyping-rapid
   deep-research → deep-research
   [other] → check for .claude/output-styles/[domain].md
   ```

## Architecture Benefits

### 1. Single Source of Truth
- All configuration remains in root `.claude/`
- No duplication or synchronization issues
- Easy maintenance and updates

### 2. Domain Isolation
- Each domain operates in its own directory
- Clear workspace boundaries
- No cross-contamination

### 3. Seamless User Experience
- Automatic configuration detection
- Interactive domain selection
- Smart defaults and fallbacks

## Implementation Details

### Terminal Launcher Features
- **Interactive Menu**: Visual domain selection
- **Auto-Detection**: Finds all available domains
- **Symlink Management**: Creates .claude links as needed
- **Style Mapping**: Automatically selects output-style
- **Fallback Logic**: Works even without domain configuration

### Directory Structure
```
claude-projects/
├── .claude/                    # Master configuration
├── .obsidian/
│   └── plugins/terminal/
│       ├── claude-terminal     # Original launcher
│       └── claude-terminal-v2  # New domain-aware launcher
└── projects/
    ├── deep-research/
    │   └── .claude -> ../../.claude  # Symlink
    ├── app-prototyping/
    │   └── .claude -> ../../.claude  # Symlink
    └── claude-projects-development/
        └── .claude -> ../../.claude  # Symlink
```

## Migration Path

### Phase 1: Testing (Current)
- Created `claude-terminal-v2` alongside original
- Test with different domains
- Verify symlink creation
- Validate output-style loading

### Phase 2: Rollout
- Replace original launcher when stable
- Document for users
- Create domain setup guide

### Phase 3: Enhancement
- Add project-level selection
- Implement session memory
- Create quick-launch shortcuts

## Known Limitations

### 1. Symlink Dependencies
- Requires filesystem symlink support
- May need admin rights on Windows
- Git handling varies by configuration

### 2. Output-Style Flag
- `--output-style` flag behavior needs verification
- May require Claude Code update for full support

### 3. Domain Discovery
- Relies on directory structure conventions
- Manual domain registration not yet supported

## Future Enhancements

### 1. Project-Level Navigation
- Show projects within domains
- Remember last project per domain
- Quick project switching

### 2. Configuration Validation
- Check for required components
- Verify agent availability
- Test hook compatibility

### 3. Session Management
- Remember last domain/project
- Quick resume functionality
- Usage analytics

## Testing Requirements

### 1. Domain Launch Test
```bash
# Test each domain launches correctly
./claude-terminal-v2
# Select each domain and verify:
- Symlink created
- Correct directory
- Output-style loaded
```

### 2. Fallback Test
```bash
# Test with no domains
mv projects projects.bak
./claude-terminal-v2
# Should start Claude normally
```

### 3. Symlink Test
```bash
# Verify symlinks work
cd projects/deep-research
ls -la .claude/
# Should show root .claude contents
```

## Success Metrics

- ✅ Symlinks work on macOS
- ✅ Launcher discovers domains
- ✅ Output-styles map correctly
- ✅ Interactive menu functions
- ⏳ User testing pending
- ⏳ Documentation pending

## Conclusion

The hybrid symlink + launcher approach successfully solves the .claude directory access problem while maintaining:
- Single configuration source
- Domain isolation
- User-friendly experience
- Backward compatibility

This architecture provides a solid foundation for domain-based Claude Code workflows.