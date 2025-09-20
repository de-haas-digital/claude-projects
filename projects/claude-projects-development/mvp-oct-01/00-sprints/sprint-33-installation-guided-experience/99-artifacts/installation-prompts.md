# Installation Prompts Reference

## Standard Installation Prompt

```
Please install the Claude Projects Framework for me. Here's what I need you to do:

1. First, install GitHub CLI (gh-cli) if I don't have it already
2. Then use gh-cli to read the READMEs from these repos:
   - https://github.com/claude-projects/framework
   - https://github.com/claude-projects/builder
   - https://github.com/claude-projects/projects
3. After reading the instructions, clone all three repos to ~/GitHub/claude-projects
4. Guide me to the installation system to complete setup

Start by checking for gh-cli and installing it if needed.
```

## Minimal Installation (Framework Only)

```
Please install just the Claude Projects Framework core:

1. Install gh-cli if needed
2. Read and clone https://github.com/claude-projects/framework to ~/GitHub/claude-projects
3. Guide me to the installation system

Start with gh-cli check.
```

## Validation Prompt (Existing Installation)

```
Please validate my Claude Projects installation:

1. Check if the framework exists at ~/GitHub/claude-projects
2. Verify all components are in place
3. Test that commands work
4. Fix any issues found

Start by checking the installation directory.
```

## Troubleshooting Prompt

```
My Claude Projects Framework isn't working properly. Please help:

1. Check what's installed at ~/GitHub/claude-projects
2. Identify what's missing or broken
3. Fix the issues
4. Validate everything works

The specific problem is: [describe issue]
```

## Update Prompt

```
Please update my Claude Projects Framework:

1. Navigate to ~/GitHub/claude-projects
2. Pull latest changes from all repos
3. Validate the update worked
4. Guide me through any new setup needed

Start by checking current installation.
```

## Reinstall Prompt (Clean Installation)

```
Please reinstall Claude Projects Framework from scratch:

1. Backup any important projects from ~/GitHub/claude-projects/projects
2. Remove the existing installation
3. Install fresh using the standard process
4. Restore backed up projects

Start by checking what needs backing up.
```

## Usage Notes

### For Users
- Copy the appropriate prompt based on your needs
- Paste into Claude Code
- Follow Claude's guidance

### For Claude
- When receiving these prompts, follow the numbered steps
- Always check prerequisites first
- Guide to installation-system after cloning
- Be proactive and helpful throughout