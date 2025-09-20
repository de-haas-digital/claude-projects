# Live Testing Procedure - Terminal Plugin

## Pre-Test Setup

### 1. Verify Files Are Ready
```bash
# Check both launchers exist
ls -la /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/claude-terminal*

# Should show:
# claude-terminal     (original)
# claude-terminal-v2  (new version)
```

### 2. Terminal Plugin Test Method

Since we want to test without breaking the current setup:

**Option A: Temporary Test**
1. In Obsidian, close the terminal tab if open
2. Temporarily rename files:
   ```bash
   cd /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/
   mv claude-terminal claude-terminal-original
   mv claude-terminal-v2 claude-terminal
   ```
3. Restart terminal plugin (open new terminal tab in Obsidian)
4. Test the new launcher
5. Restore if issues:
   ```bash
   mv claude-terminal claude-terminal-v2
   mv claude-terminal-original claude-terminal
   ```

**Option B: Safe Side-by-Side Test**
1. Keep original intact
2. In terminal plugin settings, check if you can configure the launch command
3. Or manually run in existing terminal:
   ```bash
   exec ./claude-terminal-v2
   ```

## Live Test Checklist

### Stage 1: Launch Test
- [ ] Terminal plugin starts without errors
- [ ] Banner displays correctly (PROJECTS ASCII art)
- [ ] Colors render properly (blue/orange theme)

### Stage 2: Menu Test
- [ ] Domain menu appears after banner
- [ ] Shows 2 domains:
  - `1) claude-projects-development → claude-projects-builder`
  - `2) deep-research → deep-research`
- [ ] "Press Enter to start without domain" option visible

### Stage 3: Domain Selection Test

**Test 1: Select claude-projects-development**
- [ ] Type `1` and press Enter
- [ ] See "✓ Switching to claude-projects-development"
- [ ] See "✓ Loading style: claude-projects-builder"
- [ ] Claude Code launches
- [ ] Verify: `pwd` shows `projects/claude-projects-development`
- [ ] Verify: `/output-style` shows `claude-projects-builder`

**Test 2: Select deep-research**
- [ ] Restart terminal
- [ ] Type `2` and press Enter
- [ ] See "✓ Switching to deep-research"
- [ ] See "✓ Loading style: deep-research"
- [ ] Claude Code launches
- [ ] Verify: `pwd` shows `projects/deep-research`
- [ ] Verify: `/output-style` shows `deep-research`

**Test 3: No domain (Enter)**
- [ ] Restart terminal
- [ ] Press Enter without selecting
- [ ] Claude Code launches in root directory
- [ ] Verify: `pwd` shows `/Users/stephan/GitHub/claude-projects`

### Stage 4: Symlink Verification
```bash
# After domain selection, check symlinks
ls -la projects/*/.claude

# Should show:
# claude-projects-development/.claude -> ../../.claude
# deep-research/.claude -> ../../.claude
```

### Stage 5: Persistence Test
- [ ] Close Obsidian completely
- [ ] Reopen Obsidian
- [ ] Open terminal plugin
- [ ] Verify launcher still works
- [ ] Check symlinks still exist

## Rollback Procedure

If anything goes wrong:

```bash
cd /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/

# Restore original
mv claude-terminal claude-terminal-v2-failed
mv claude-terminal-original claude-terminal

# Restart terminal plugin
```

## Success Criteria

The new launcher is ready for production if:
- ✅ All menu interactions work correctly
- ✅ Domain selection changes directory properly
- ✅ Output-styles load as expected
- ✅ Symlinks create and persist
- ✅ No errors during launch
- ✅ User experience is smooth

## Final Activation

Once all tests pass:

```bash
cd /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/

# Backup original
cp claude-terminal claude-terminal-v1-backup

# Activate new version
cp claude-terminal-v2 claude-terminal

# Document the change
echo "$(date): Upgraded to claude-terminal-v2 (Sprint 08)" >> upgrade.log
```

## Post-Activation Monitoring

Watch for:
- User feedback on new workflow
- Any edge cases not covered in testing
- Performance differences
- Cross-platform issues (if using on different OS)

## Notes

- The launcher uses ANSI color codes which should work in most terminals
- The Claude binary path is hardcoded with fallback to PATH
- Symlinks are created with relative paths for portability
- The menu is designed to be keyboard-driven (no mouse needed)