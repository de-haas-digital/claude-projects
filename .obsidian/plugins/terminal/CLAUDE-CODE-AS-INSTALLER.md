# Claude Code as Installer - Examples

This document shows real examples of how Claude Code acts as an intelligent installer.

## Example 1: Terminal Plugin Path Issue

### User Reports
```
"Terminal plugin has hardcoded paths for user 'stephan'
but I'm 'stephandehaas'"
```

### Claude Code Response
```bash
# 1. Read current environment
Read(".obsidian/plugins/terminal/data.json")
Bash("whoami")  # Returns: stephandehaas
Bash("pwd")     # Returns: /Users/stephandehaas/claude-projects

# 2. Detect the problem
# Found: "/Users/stephan/GitHub/claude-projects"
# Needs: "/Users/stephandehaas/claude-projects"

# 3. Generate correct configuration
Write(".obsidian/plugins/terminal/data.json", {
  "profiles": {
    "claude": {
      "executable": "/Users/stephandehaas/claude-projects/.obsidian/...",
      "cwd": "/Users/stephandehaas/claude-projects"
    }
  }
})

# 4. Test the fix
Bash("cd .obsidian/plugins/terminal && ./claude-terminal --help")
```

## Example 2: Missing MCP Server Configuration

### User Reports
```
"Sequential thinking MCP server not working"
```

### Claude Code Response
```bash
# 1. Check current state
Read(".mcp.json")
Bash("ls -la .mcp-servers/")

# 2. Detect what's missing
# Found: No sequential-thinking entry in .mcp.json

# 3. Generate configuration
Edit(".mcp.json",
  old: "{}",
  new: {
    "sequential-thinking": {
      "command": "node",
      "args": [".mcp-servers/sequential-thinking/index.js"]
    }
  }
)

# 4. Ensure server files exist
if not exists(".mcp-servers/sequential-thinking/"):
  Write(".mcp-servers/sequential-thinking/index.js",
    <full server implementation>
  )

# 5. Test
Bash("node .mcp-servers/sequential-thinking/index.js --test")
```

## Example 3: Hook Not Executing

### User Reports
```
"My pre-write hook isn't running"
```

### Claude Code Response
```bash
# 1. Investigate environment
Read(".claude/settings.json")
Read(".claude/hooks/pre-write-validate.sh")
Bash("ls -la .claude/hooks/")

# 2. Find issues
# - Hook exists but isn't executable
# - Not registered in settings.json

# 3. Fix permissions
Bash("chmod +x .claude/hooks/pre-write-validate.sh")

# 4. Register hook
Edit(".claude/settings.json",
  old: '"hooks": {}',
  new: '"hooks": {
    "pre-write": [".claude/hooks/pre-write-validate.sh"]
  }'
)

# 5. Test hook execution
Write("test.txt", "test content")  # Should trigger hook
```

## Example 4: Wrong Python Version

### User Reports
```
"Script fails with Python syntax error"
```

### Claude Code Response
```bash
# 1. Check environment
Bash("python --version")   # Returns: Python 2.7
Bash("python3 --version")  # Returns: Python 3.11
Bash("which python")       # Returns: /usr/bin/python

# 2. Read the script
Read("scripts/analyzer.py")
# Found: Uses f-strings (Python 3.6+ feature)

# 3. Fix shebang
Edit("scripts/analyzer.py",
  old: "#!/usr/bin/env python",
  new: "#!/usr/bin/env python3"
)

# 4. Make it executable
Bash("chmod +x scripts/analyzer.py")

# 5. Test
Bash("./scripts/analyzer.py --test")
```

## Example 5: Complete Project Setup

### User Reports
```
"Just cloned the repo, how do I set it up?"
```

### Claude Code Response
```bash
# 1. Detect project type
Read("package.json")     # Node project
Read("requirements.txt") # Python dependencies
Read(".mcp.json")        # MCP servers needed

# 2. Install dependencies
Bash("npm install")
Bash("pip3 install -r requirements.txt")

# 3. Generate user-specific configs
username = Bash("whoami")
home = Bash("echo $HOME")

Write(".env", f"""
USER={username}
HOME={home}
PROJECT_ROOT={pwd}
""")

# 4. Setup permissions
Bash("chmod +x scripts/*.sh")
Bash("chmod +x .claude/hooks/*.sh")

# 5. Initialize data directories
Bash("mkdir -p data logs .cache")

# 6. Run tests
Bash("npm test")
Bash("python3 -m pytest")

# 7. Confirm setup
"✅ Project setup complete! You can now run: npm start"
```

## The Pattern

In each example, Claude Code:
1. **Reads** the actual environment
2. **Detects** what's wrong or missing
3. **Generates** the correct solution
4. **Tests** that it works
5. **Confirms** success

## Why This Works

- **Claude Code has context** - Understands what user is trying to achieve
- **Claude Code has access** - Can read/write files, run commands
- **Claude Code can iterate** - If first attempt fails, tries alternatives
- **Claude Code is adaptive** - Works with any username/path/OS

## Design Implications

To support Claude Code as installer:

### DO ✅
- Use templates with `{{PLACEHOLDERS}}`
- Make paths relative or dynamically detected
- Include test commands in scripts
- Use standard locations for configs
- Provide clear error messages

### DON'T ❌
- Hardcode absolute paths
- Require specific usernames
- Depend on pre-installed global tools
- Hide configuration in binary files
- Require manual editing of configs

## The Future

As Claude Code capabilities expand:
- Could auto-detect and fix even more complex issues
- Could generate entire project structures from descriptions
- Could adapt configurations based on usage patterns
- Could preemptively fix issues before users notice

The key insight: **Design for Claude Code to configure, not for humans to install.**