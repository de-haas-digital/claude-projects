# Obsidian Terminal Plugin Setup Guide

## Overview

The Obsidian Terminal plugin requires specific infrastructure to enable Claude Code execution from within Obsidian. This guide provides comprehensive setup instructions for the Python-based terminal infrastructure.

## Prerequisites

### 1. Python Installation

The Obsidian Terminal plugin requires Python 3.9 or higher.

#### macOS
```bash
# Check current Python version
python3 --version

# If needed, install via Homebrew
brew install python@3.11

# Verify installation
which python3
# Should show: /opt/homebrew/bin/python3 or /usr/local/bin/python3
```

#### Windows
```powershell
# Install Python from python.org
# During installation, CHECK "Add Python to PATH"

# Verify in PowerShell
python --version
```

#### Linux
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install python3.11 python3-pip

# Fedora
sudo dnf install python3.11 python3-pip

# Verify
python3 --version
```

## Claude Terminal Script Setup

### 1. Create the Terminal Wrapper Script

The Obsidian plugin needs to find `claude-terminal` in the PATH. Create this wrapper:

#### Location
```bash
# Create directory if it doesn't exist
mkdir -p ~/.local/bin

# Create the claude-terminal script
cat > ~/.local/bin/claude-terminal << 'EOF'
#!/usr/bin/env python3
"""
Claude Terminal Wrapper for Obsidian Integration
Enables Claude Code execution from Obsidian Terminal plugin
"""

import sys
import os
import subprocess
from pathlib import Path

def main():
    """Execute Claude Code with proper environment setup"""

    # Set up environment variables
    env = os.environ.copy()

    # Add Claude projects to Python path if needed
    claude_projects = Path.home() / "GitHub" / "claude-projects"
    if claude_projects.exists():
        env['CLAUDE_PROJECTS_ROOT'] = str(claude_projects)

    # Determine working directory
    # Obsidian will pass the vault path
    if len(sys.argv) > 1 and os.path.isdir(sys.argv[1]):
        os.chdir(sys.argv[1])

    # Execute Claude Code (adjust command as needed)
    # Option 1: If Claude Code is installed globally
    claude_cmd = ['claude'] + sys.argv[1:]

    # Option 2: If Claude Code is in a specific location
    # claude_cmd = ['/usr/local/bin/claude'] + sys.argv[1:]

    # Option 3: If using a virtual environment
    # venv_path = Path.home() / '.claude' / 'venv' / 'bin' / 'claude'
    # claude_cmd = [str(venv_path)] + sys.argv[1:]

    try:
        result = subprocess.run(
            claude_cmd,
            env=env,
            capture_output=False,
            text=True
        )
        return result.returncode
    except FileNotFoundError:
        print(f"Error: Claude Code not found. Please ensure it's installed.", file=sys.stderr)
        print(f"Tried command: {' '.join(claude_cmd)}", file=sys.stderr)
        return 1
    except Exception as e:
        print(f"Error executing Claude Code: {e}", file=sys.stderr)
        return 1

if __name__ == "__main__":
    sys.exit(main())
EOF

# Make it executable
chmod +x ~/.local/bin/claude-terminal
```

### 2. Configure PATH

The Obsidian plugin needs to find `claude-terminal`. Add to PATH:

#### macOS/Linux

Add to `~/.zshrc` (macOS) or `~/.bashrc` (Linux):
```bash
# Add local bin to PATH for Obsidian Terminal
export PATH="$HOME/.local/bin:$PATH"

# Ensure Python is in PATH
export PATH="/opt/homebrew/bin:$PATH"  # macOS with Homebrew
# OR
export PATH="/usr/local/bin:$PATH"     # Standard location

# Optional: Set Claude Projects root
export CLAUDE_PROJECTS_ROOT="$HOME/GitHub/claude-projects"
```

Then reload:
```bash
source ~/.zshrc  # or ~/.bashrc
```

#### Windows

Add to System Environment Variables:
1. Open System Properties → Advanced → Environment Variables
2. Add to PATH:
   - `%USERPROFILE%\.local\bin`
   - Python installation directory (e.g., `C:\Python311`)
3. Create new variable:
   - Name: `CLAUDE_PROJECTS_ROOT`
   - Value: `%USERPROFILE%\GitHub\claude-projects`

### 3. Verify Installation

Run these checks:

```bash
# Check Python
python3 --version
# Should show: Python 3.9+

# Check claude-terminal is in PATH
which claude-terminal
# Should show: /Users/[username]/.local/bin/claude-terminal

# Test claude-terminal
claude-terminal --help
# Should show Claude Code help or wrapper help

# Check from new shell (simulates Obsidian environment)
/bin/bash -c 'which claude-terminal'
# Should still find it
```

## Obsidian Plugin Configuration

### 1. Install Terminal Plugin

In Obsidian:
1. Settings → Community Plugins → Browse
2. Search for "Terminal"
3. Install and Enable

### 2. Configure Plugin Settings

In Terminal plugin settings:

```yaml
Terminal Command: claude-terminal
Working Directory: {{folder}}
Shell: /bin/bash  # or cmd.exe on Windows
Environment Variables:
  CLAUDE_PROJECTS_ROOT: ~/GitHub/claude-projects
  PATH: ~/.local/bin:/usr/local/bin:$PATH
```

### 3. Test Integration

1. Open terminal in Obsidian (Ctrl/Cmd + `)
2. Type: `claude-terminal --version`
3. Should see Claude Code version

## Troubleshooting

### Issue: "claude-terminal not found"

**Solution 1**: Ensure PATH is set for GUI applications
```bash
# macOS: Create/edit ~/.zprofile
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zprofile

# Restart Obsidian
```

**Solution 2**: Use absolute path in plugin settings
```yaml
Terminal Command: /Users/[username]/.local/bin/claude-terminal
```

### Issue: "Python not found"

**Solution**: Ensure Python is in system PATH
```bash
# Find Python location
which python3

# Add to Obsidian plugin environment variables
Environment Variables:
  PATH: /opt/homebrew/bin:/usr/local/bin:$PATH
```

### Issue: "Claude Code not found"

**Solution**: Update claude-terminal script with correct path
```python
# In ~/.local/bin/claude-terminal, modify:
claude_cmd = ['/full/path/to/claude'] + sys.argv[1:]
```

### Issue: Permission Denied

**Solution**: Ensure script is executable
```bash
chmod +x ~/.local/bin/claude-terminal
ls -l ~/.local/bin/claude-terminal
# Should show: -rwxr-xr-x
```

## Advanced Configuration

### Virtual Environment Setup

If using Python virtual environment:

```bash
# Create venv for Claude
python3 -m venv ~/.claude/venv

# Activate and install requirements
source ~/.claude/venv/bin/activate
pip install -r requirements.txt

# Update claude-terminal to use venv
# Edit ~/.local/bin/claude-terminal to use:
# ~/.claude/venv/bin/python
```

### Custom Claude Projects Launcher

Create project-specific launcher:

```bash
cat > ~/.local/bin/claude-projects << 'EOF'
#!/bin/bash
cd ~/GitHub/claude-projects
exec claude-terminal "$@"
EOF

chmod +x ~/.local/bin/claude-projects
```

### Environment Verification Script

Create verification script:

```bash
cat > ~/.local/bin/verify-obsidian-terminal << 'EOF'
#!/bin/bash

echo "=== Obsidian Terminal Environment Check ==="
echo

echo "1. Python Version:"
python3 --version || echo "❌ Python3 not found"
echo

echo "2. Claude Terminal:"
which claude-terminal || echo "❌ claude-terminal not found"
echo

echo "3. PATH includes ~/.local/bin:"
echo $PATH | grep -q "$HOME/.local/bin" && echo "✅ Yes" || echo "❌ No"
echo

echo "4. Claude Projects Root:"
[ -d "$CLAUDE_PROJECTS_ROOT" ] && echo "✅ $CLAUDE_PROJECTS_ROOT" || echo "❌ Not set or doesn't exist"
echo

echo "5. Claude Code:"
which claude && echo "✅ Found at $(which claude)" || echo "❌ Not found"
echo

echo "=== Test Execution ==="
claude-terminal --version 2>/dev/null || echo "❌ Failed to execute"
EOF

chmod +x ~/.local/bin/verify-obsidian-terminal

# Run verification
verify-obsidian-terminal
```

## Platform-Specific Notes

### macOS
- GUI applications (like Obsidian) may not inherit shell PATH
- Use `~/.zprofile` for PATH that affects GUI apps
- May need to restart Obsidian after PATH changes

### Windows
- Use `claude-terminal.py` with `.py` extension
- Associate `.py` files with Python
- May need to restart after environment variable changes

### Linux
- Depending on distribution, may need to use `~/.profile`
- Ensure desktop environment loads shell profile
- Wayland vs X11 may affect environment inheritance

## Quick Setup Checklist

- [ ] Python 3.9+ installed
- [ ] Python in system PATH
- [ ] `~/.local/bin` directory created
- [ ] `claude-terminal` script created and executable
- [ ] PATH updated in shell config
- [ ] PATH includes `~/.local/bin`
- [ ] Claude Code accessible
- [ ] Obsidian Terminal plugin installed
- [ ] Plugin configured with correct command
- [ ] Test execution successful

## Support

If issues persist:
1. Run `verify-obsidian-terminal` script
2. Check Obsidian Developer Console (Ctrl+Shift+I)
3. Review Terminal plugin logs
4. Ensure all PATH changes are applied (restart may be needed)