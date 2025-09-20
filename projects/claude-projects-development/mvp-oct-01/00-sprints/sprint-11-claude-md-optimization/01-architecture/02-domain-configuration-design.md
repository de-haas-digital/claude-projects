# Domain Configuration Design

## Overview

This document defines the new domain configuration architecture, separating configuration from state tracking to achieve 80% size reduction in domain CLAUDE.md files.

## Current vs Proposed

### Current Domain CLAUDE.md (50+ lines)
```markdown
# Domain Configuration

## Domain State
**Domain Version**: 1.0
**Last Updated**: Sprint 09
**Status**: Active

## Configuration Changes
### Sprint 09 Updates
- Fixed JSON issues
- Added hooks
- Updated configuration

## Active Hooks
### Framework Hooks (10)
- hook-1
- hook-2
[...list of 10+ hooks]

### Domain Hooks (5)
- domain-hook-1
[...list of hooks]

## Projects
### Active
- project-1
### Deprecated
- old-project

## Current Sprint
**Sprint 09**: Configuration Audit
- Task 1
- Task 2

## Known Issues
- Issue 1
- Issue 2
```

### Proposed Domain CLAUDE.md (10 lines)
```markdown
# {Domain} Domain Configuration

**Domain**: {domain-name}
**Style**: {output-style-name}
**Version**: 4.0
**Type**: {framework|user}
**Registry**: {public|private}

See STATUS.md for project state and sprint tracking
```

## New File: STATUS.md

### Purpose
- Track domain state (NOT sent to Claude)
- Record sprint progress
- Document known issues
- List active projects

### Template
```markdown
# {Domain} Status

## Active Sprint
- **Number**: {N}
- **Name**: {sprint-name}
- **Phase**: {current-phase}
- **Started**: {date}

## Projects

### Active
| Project | Description | Sprint | Status |
|---------|------------|--------|--------|
| {name} | {desc} | {N} | {status} |

### Archived
| Project | Completed | Final Sprint |
|---------|-----------|--------------|
| {name} | {date} | {N} |

## Recent Changes

### Sprint {N} ({date})
- {change-1}
- {change-2}

### Sprint {N-1} ({date})
- {change-1}
- {change-2}

## Known Issues

| Issue | Impact | Workaround | Sprint |
|-------|--------|------------|--------|
| {desc} | {impact} | {workaround} | {N} |

## Hook Configuration

Using standard framework hooks plus:
- {domain-specific-hook-1}
- {domain-specific-hook-2}

See .claude/hooks/ for implementations
```

## Domain Types

### Framework Domains
```markdown
**Type**: framework
**Registry**: public
```
- Universal operations
- No domain-specific logic
- Public distribution

### User Domains
```markdown
**Type**: user
**Registry**: public
```
- Domain-specific workflows
- Public distribution
- Example: deep-research

### Development Domains
```markdown
**Type**: framework
**Registry**: private
```
- Framework development
- Private distribution
- Example: claude-projects-development

## Implementation Examples

### Deep Research Domain

#### CLAUDE.md (10 lines)
```markdown
# Deep Research Domain Configuration

**Domain**: deep-research
**Style**: deep-research
**Version**: 4.0
**Type**: user
**Registry**: public

See STATUS.md for project state and sprint tracking
```

#### STATUS.md (not sent to Claude)
```markdown
# Deep Research Status

## Active Sprint
- **Number**: 3
- **Name**: knowledge-graph-integration
- **Phase**: build
- **Started**: 2025-09-15

## Projects

### Active
| Project | Description | Sprint | Status |
|---------|------------|--------|--------|
| kuka-sustainable-innovations | Sustainability research | 3 | In Progress |

### Archived
| Project | Completed | Final Sprint |
|---------|-----------|--------------|
| market-analysis-2024 | 2025-09-01 | 2 |

## Recent Changes

### Sprint 3 (2025-09-15)
- Added knowledge graph builder
- Integrated citation manager
- Fixed validation hooks

### Sprint 2 (2025-09-10)
- Implemented parallel search
- Added fact checker

## Known Issues

| Issue | Impact | Workaround | Sprint |
|-------|--------|------------|--------|
| Citation format inconsistent | Low | Manual review | 3 |

## Hook Configuration

Using standard framework hooks plus:
- pre-research-validate-plan
- post-research-check-quality
- post-research-validate-iteration

See .claude/hooks/ for implementations
```

### Claude Projects Development Domain

#### CLAUDE.md (10 lines)
```markdown
# Claude Projects Development Domain Configuration

**Domain**: claude-projects-development
**Style**: claude-projects-builder
**Version**: 4.0
**Type**: framework
**Registry**: private

See STATUS.md for project state and sprint tracking
```

## Benefits

### Size Reduction
| File | Current | Proposed | Reduction |
|------|---------|----------|-----------|
| Domain CLAUDE.md | 50+ lines | 10 lines | 80% |
| STATUS.md (new) | 0 | 40+ lines | N/A |
| **Net Change** | 50 lines | 50 lines | 0% |

**Key Insight**: Same total lines, but CLAUDE.md reduced by 80% (only config sent to Claude)

### Performance Impact
- **Parse Time**: 80% less per domain CLAUDE.md
- **Cache Efficiency**: Config rarely changes
- **State Updates**: Don't invalidate config cache

### Maintenance Benefits
- **Clear Separation**: Config vs State
- **Easier Updates**: State changes don't touch config
- **Version Control**: Less churn in CLAUDE.md
- **Team Clarity**: Know where to look

## Migration Process

### Step 1: Create STATUS.md
```bash
# For each domain
cp projects/{domain}/CLAUDE.md projects/{domain}/STATUS.tmp
# Edit STATUS.tmp to STATUS.md format
# Remove configuration sections
# Keep only state tracking
```

### Step 2: Update CLAUDE.md
```bash
# Replace with minimal template
echo "# {Domain} Domain Configuration

**Domain**: {domain}
**Style**: {style}
**Version**: 4.0
**Type**: {type}
**Registry**: {registry}

See STATUS.md for project state and sprint tracking" > CLAUDE.md
```

### Step 3: Validate
- Ensure output-style loads
- Check hook execution
- Verify domain detection

## Compatibility

### Version Detection
```markdown
**Version**: 4.0  # New format
vs
**Domain Version**: 1.0  # Old format
```

### Fallback Logic
- If Version >= 4.0: Use new format
- If Domain Version exists: Legacy format
- If neither: Assume legacy

## Summary

The new domain configuration architecture achieves:

1. **80% reduction** in domain CLAUDE.md size
2. **Clear separation** between configuration and state
3. **Improved performance** through smaller parse size
4. **Better maintainability** with dedicated STATUS.md
5. **Backward compatibility** through version detection

This design maintains all functionality while significantly improving efficiency and clarity.

---

*Design Document - Sprint 11: CLAUDE.md Optimization*
*Phase 2: Design*