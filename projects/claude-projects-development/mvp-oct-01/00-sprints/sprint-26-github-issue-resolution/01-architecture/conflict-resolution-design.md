# README Conflict Resolution Design

## Problem Analysis
When merging three repositories (framework, builder, projects) into a unified claude-projects environment, each repository's README.md creates merge conflicts.

## Solution Architecture

### 1. Documentation Hierarchy

```
claude-projects/                 # Unified environment
├── README.md                    # Main framework README (from framework repo ONLY)
├── BUILDER.md                   # Builder documentation (from builder repo)
├── PROJECTS.md                  # Projects documentation (from projects repo)
├── docs/                        # Additional documentation
│   ├── INSTALLATION.md          # Detailed installation guide
│   ├── MCP-SETUP.md            # MCP configuration
│   └── CONTRIBUTING.md          # Contribution guidelines
```

### 2. Repository-Specific Structure

#### Framework Repository (Public)
```
framework/
├── README.md                    # Main installation and overview
├── CLAUDE.md                    # Framework documentation
├── .mcp.json                    # MCP configuration
└── .claude/                     # Framework components
```

#### Builder Repository (Private)
```
builder/
├── BUILDER.md                   # Builder-specific documentation (NOT README.md!)
├── .claude/                     # Builder components
└── .builder-instructions        # Hidden file with Claude instructions
```

#### Projects Repository (Private)
```
projects/
├── PROJECTS.md                  # Projects overview (NOT README.md!)
├── example-projects/            # Example project directories
└── .projects-instructions       # Hidden file with Claude instructions
```

### 3. Installation Instructions Update

Each repository needs modified installation instructions:

**Framework README.md** (remains as-is):
- Contains main installation instructions
- Hidden Claude instructions for base setup

**Builder BUILDER.md**:
- No README.md to avoid conflicts
- Instructions reference the main README
- Hidden instructions in `.builder-instructions`

**Projects PROJECTS.md**:
- No README.md to avoid conflicts
- Instructions reference the main README
- Hidden instructions in `.projects-instructions`

### 4. Claude Code Instruction Updates

Update hidden instructions to:
1. Look for `.{repo}-instructions` files for repo-specific instructions
2. Copy BUILDER.md and PROJECTS.md to root of unified environment
3. Never create conflicting README.md files

## Implementation Steps

1. **Rename Documentation Files**:
   - builder/README.md → builder/BUILDER.md
   - projects/README.md → projects/PROJECTS.md

2. **Create Instruction Files**:
   - builder/.builder-instructions
   - projects/.projects-instructions

3. **Update Main README**:
   - Add references to BUILDER.md and PROJECTS.md
   - Update installation flow documentation

4. **Test Merge Process**:
   - Clone fresh repos
   - Merge without conflicts
   - Verify documentation accessibility

## Benefits

1. **No Merge Conflicts**: Each repo has unique documentation filenames
2. **Clear Organization**: Purpose-specific documentation files
3. **Maintains Functionality**: Hidden instructions still work for Claude
4. **User-Friendly**: Clear documentation hierarchy in unified environment

## Migration Path

For existing installations:
1. Backup current README files
2. Rename according to new structure
3. Update git tracking
4. Test with fresh clones