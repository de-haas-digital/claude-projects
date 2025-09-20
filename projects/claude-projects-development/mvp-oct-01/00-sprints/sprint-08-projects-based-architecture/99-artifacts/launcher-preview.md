# Claude Terminal V2 - Launch Preview

## What You'll See When Running `./claude-terminal-v2`

```
     ════════════════════════════════════════════════════════════════════

     ██████╗ ██████╗  ██████╗      ██╗███████╗ ██████╗████████╗███████╗
     ██╔══██╗██╔══██╗██╔═══██╗     ██║██╔════╝██╔════╝╚══██╔══╝██╔════╝
     ██████╔╝██████╔╝██║   ██║     ██║█████╗  ██║        ██║   ███████╗
     ██╔═══╝ ██╔══██╗██║   ██║██   ██║██╔══╝  ██║        ██║   ╚════██║
     ██║     ██║  ██║╚██████╔╝╚█████╔╝███████╗╚██████╗   ██║   ███████║
     ╚═╝     ╚═╝  ╚═╝ ╚═════╝  ╚════╝ ╚══════╝ ╚═════╝   ╚═╝   ╚══════╝

                      w i t h   c l a u d e   c o d e

     ════════════════════════════════════════════════════════════════════

     ═══════════════════════════════════════════════════════════════════

     🚀 Select Your Domain

     1) claude-projects-development      → claude-projects-builder
     2) deep-research                     → deep-research

     Or press Enter to start without a domain

     ═══════════════════════════════════════════════════════════════════

     Select [1-2] or Enter: _
```

## Interactive Flow

### Option 1: Select Domain 1 (claude-projects-development)
```
     Select [1-2] or Enter: 1

     ✓ Switching to claude-projects-development
     ✓ Loading style: claude-projects-builder

[Claude Code launches with claude-projects-builder output-style]
[Working directory: projects/claude-projects-development/]
```

### Option 2: Select Domain 2 (deep-research)
```
     Select [1-2] or Enter: 2

     ✓ Switching to deep-research
     ✓ Loading style: deep-research

[Claude Code launches with deep-research output-style]
[Working directory: projects/deep-research/]
```

### Option 3: Press Enter (No Domain)
```
     Select [1-2] or Enter: [ENTER]

[Claude Code launches with default settings]
[Working directory: /Users/stephan/GitHub/claude-projects/]
```

## Behind the Scenes

When you select a domain, the launcher:

1. **Creates symlink if needed**:
   ```bash
   projects/deep-research/.claude -> ../../.claude
   ```

2. **Changes to domain directory**:
   ```bash
   cd projects/deep-research/
   ```

3. **Launches Claude with output-style**:
   ```bash
   claude --output-style deep-research
   ```

## Current Configuration

| Domain | Output-Style | Symlink Status |
|--------|--------------|----------------|
| claude-projects-development | claude-projects-builder | ✅ Created |
| deep-research | deep-research | ✅ Created |

## Testing Instructions

1. **Open Obsidian Terminal**
   - Click terminal icon in Obsidian

2. **Run New Launcher**:
   ```bash
   ./claude-terminal-v2
   ```

3. **Select a Domain**:
   - Type `1` for claude-projects-development
   - Type `2` for deep-research
   - Press Enter for no domain

4. **Verify**:
   - Claude Code starts
   - Correct output-style loaded
   - Working directory is in selected domain

## Troubleshooting

If the launcher doesn't work as expected:

1. **Check permissions**:
   ```bash
   ls -l claude-terminal-v2
   # Should show: -rwxr-xr-x
   ```

2. **Run directly in bash**:
   ```bash
   bash claude-terminal-v2
   ```

3. **Check Claude binary**:
   ```bash
   ls /Users/stephan/.local/share/claude/versions/1.0.86
   ```

## Ready for Production

When you're satisfied with testing, replace the original:

```bash
cd /Users/stephan/GitHub/claude-projects/.obsidian/plugins/terminal/
cp claude-terminal claude-terminal.backup
cp claude-terminal-v2 claude-terminal
```

Then the new launcher will run automatically when you open the Obsidian terminal.