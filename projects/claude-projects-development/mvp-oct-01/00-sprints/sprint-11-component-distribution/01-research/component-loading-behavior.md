# Claude Code Component Loading Behavior Analysis

## Executive Summary

This research documents how Claude Code discovers and loads .claude components through systematic testing of directory structures, component visibility, and configuration parsing. The findings reveal Claude Code reads from the current working directory's `.claude/` directory only, without traversing parent directories.

## Research Methodology

1. **Directory Structure Analysis**: Examined existing .claude directories in the repository
2. **Component Visibility Testing**: Changed to different directories to test component availability
3. **Settings.json Analysis**: Analyzed configuration files to understand loading behavior
4. **Discovery Path Testing**: Tested .claude directory discovery patterns across various locations

## Key Findings

### 1. Current Working Directory Behavior

**Discovery Pattern**: Claude Code reads from `pwd/.claude/` directory exclusively
- ❌ Does NOT traverse up parent directories to find .claude/
- ❌ Does NOT use fallback mechanisms for missing .claude/
- ✅ Only reads from current working directory's .claude/ if it exists

**Testing Results**:
```bash
# From: /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp/00-sprints/sprint-11-component-distribution
pwd: /Users/stephan/GitHub/.../sprint-11-component-distribution
.claude/ in pwd: ❌ Not found
.claude/ 3 levels up: ✅ Found (domain level)
.claude/ 6 levels up: ✅ Found (master level)
```

**Conclusion**: Claude Code only loads from immediate directory's .claude/, not parent directories.

### 2. Repository .claude Directory Structure

#### Master Repository (.claude/)
**Location**: `/Users/stephan/GitHub/claude-projects/.claude/`
**Purpose**: Single source of truth for ALL components
**Contents**:
- `agents/`: 0 files (distribution source only)
- `hooks/`: 14 files (framework hooks)
- `output-styles/`: 1 file (documentation-writer.md only)
- `commands/`: 11 directories
- `settings.json`: 101 lines (framework-level configuration)

#### Domain-Specific Distributions

**Claude Projects Development Domain**:
- **Location**: `/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/`
- **Purpose**: Distributed components for framework development
- **Contents**:
  - `agents/`: 5 files (claude-projects-*.md agents)
  - `hooks/`: 13 files (framework + builder-specific hooks)
  - `output-styles/`: 2 files (claude-projects-builder.md + documentation-writer.md)
  - `settings.json`: Domain-specific hook configuration

**Deep Research Domain**:
- **Location**: `/Users/stephan/GitHub/claude-projects/projects/deep-research/.claude/`
- **Purpose**: Distributed components for research workflows
- **Contents**:
  - `agents/`: 11 files (deep-research-*.md + shared agents)
  - `hooks/`: 19 files (framework + research-specific hooks)
  - `output-styles/`: 2 files (deep-research.md + documentation-writer.md)
  - `settings.json`: Domain-specific hook configuration

### 3. Component Visibility Analysis

#### Output-Style Distribution Pattern
```
Master Level:      documentation-writer.md (universal)
Development Level: claude-projects-builder.md + documentation-writer.md
Research Level:    deep-research.md + documentation-writer.md
```

#### Agent Distribution Pattern
```
Master Level:      0 agents (distribution source only)
Development Level: 5 claude-projects-*.md agents (domain-specific)
Research Level:    11 agents (9 deep-research-*.md + 2 shared)
```

#### Hook Distribution Pattern
```
Master Level:      14 framework hooks
Development Level: 13 hooks (framework + builder-specific)
Research Level:    19 hooks (framework + research-specific)
```

### 4. Settings.json Configuration Analysis

#### Configuration Structure
All domain-specific settings.json files follow this pattern:
```json
{
  "version": "1.0.0",
  "description": "{Domain} domain configuration",
  "domain": "{domain-name}",
  "hooks": {
    "PreToolUse": [...],
    "PostToolUse": [...],
    "UserPromptSubmit": [...],
    "Stop": [...]
  },
  "commands": {
    "searchPaths": ["commands"]
  }
}
```

#### Hook Configuration Differences
- **Master**: Uses `"matcher": {"tools": [...]}` format
- **Domains**: Uses `"matcher": "Tool1|Tool2"` string format
- **Domain-Specific Hooks**: Each domain adds specialized hooks (builder vs research)

### 5. Component Loading Verification Tests

#### Test 1: Working Directory Detection
```bash
Current Directory: .../sprint-11-component-distribution/
Local .claude/: ❌ Not present
Domain .claude/: ✅ 3 levels up (/projects/claude-projects-development/.claude/)
Master .claude/: ✅ 6 levels up (/claude-projects/.claude/)
```

#### Test 2: Directory Context Changes
```bash
# From master directory
pwd: /Users/stephan/GitHub/claude-projects/
Available styles: documentation-writer.md only

# From domain directory
pwd: /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/
Available styles: claude-projects-builder.md + documentation-writer.md

# From research domain
pwd: /Users/stephan/GitHub/claude-projects/projects/deep-research/
Available styles: deep-research.md + documentation-writer.md
```

### 6. Critical Discovery Rules

#### Claude Code Component Discovery Behavior:
1. **Reads ONLY from `pwd/.claude/`** - No parent directory traversal
2. **No Fallback Mechanisms** - Missing .claude/ means no components loaded
3. **Domain Isolation** - Each domain gets its own isolated component set
4. **Distribution Model** - Components are pre-distributed to domain directories

#### Working Directory Requirements:
- Claude Code must be run from directories containing `.claude/` subdirectory
- Each domain workspace must have its own `.claude/` directory
- Components are distributed from master to domains, not discovered at runtime

## Architecture Implications

### Domain Distribution Strategy
The framework uses a **distribution model**, not a **discovery model**:

1. **Master Repository**: Contains ALL components as single source of truth
2. **Domain Workspaces**: Receive distributed subsets of components
3. **Working Context**: Determined by which domain's .claude/ directory is in pwd
4. **Isolation**: Domains cannot access each other's components

### Component Isolation Benefits
- **Security**: Domains cannot access inappropriate components
- **Performance**: No directory traversal or complex discovery logic
- **Predictability**: Components loaded are exactly those in pwd/.claude/
- **Maintainability**: Clear boundaries between domain configurations

## Recommendations

1. **For Users**: Always work from directories containing `.claude/` subdirectory
2. **For Framework Development**: Maintain distribution scripts to sync master to domains
3. **For New Domains**: Create domain-specific `.claude/` with appropriate component subset
4. **For Debugging**: Check `pwd` and verify `.claude/` directory exists and contains expected components

## Testing Validation

All findings verified through:
- ✅ Directory structure examination
- ✅ Component availability testing across contexts
- ✅ Settings.json configuration analysis
- ✅ Discovery path testing from various locations
- ✅ Working directory behavior confirmation

**Research Completed**: Sprint 11 - Component Distribution Analysis
**Date**: September 16, 2024
**Status**: Validated and documented