# Asset Distribution Summary

## Quick Statistics

### Total Asset Count
- **Root Framework**: 21 assets
- **Domain Projects**: 154 assets
- **Total Framework Assets**: 175 assets

### By Asset Type
| Type | Root | Domains | Total |
|------|------|---------|-------|
| Agents | 1 | 46 | 47 |
| Hooks | 18 | 61 | 79 |
| Output Styles | 1 | 7 | 8 |
| Commands | 1 | 32 | 33 |
| Scripts | 0 | 1 | 1 |
| **TOTAL** | **21** | **147** | **168** |

### Distribution by Repository

#### Framework Repository (PUBLIC)
- **Purpose**: Core infrastructure, universal components
- **Asset Count**: ~95 assets
- **Includes**:
  - All framework-* prefixed assets
  - Installation system components
  - Universal hooks (pre/post-framework-*)
  - Common utilities

#### Builder Repository (PRIVATE)
- **Purpose**: Meta-system, development tools
- **Asset Count**: ~25 assets
- **Includes**:
  - All claude-projects-* prefixed assets
  - Distribution tools
  - Builder commands and styles
  - Test distribution assets

#### Projects Repository (PUBLIC)
- **Purpose**: Domain implementations, examples
- **Asset Count**: ~55 assets
- **Includes**:
  - Deep-research domain
  - Lean-canvas domain
  - Communication domain
  - Domain-specific hooks and commands

## Key Observations

### Duplication Issues
- **Framework hooks**: Duplicated across 5 domains (61 duplicate files)
- **framework-excel-consultant.md**: Appears in 4 locations
- **framework-slide-consultant.md**: Appears in 4 locations
- **push-to-remotes.md**: Appears in 3 locations
- **documentation-writer.md**: Appears in 2 locations

### Recommended Actions

1. **Eliminate Duplicates**:
   - Maintain single source in root .claude/
   - Use MANIFEST rules for distribution
   - Remove ~65 duplicate files

2. **Clear Separation**:
   - Framework: Infrastructure only
   - Builder: Development tools only
   - Projects: Domain examples only

3. **Distribution Priority**:
   - High: Remove duplicates (immediate)
   - Medium: Separate builder assets (sprint 39)
   - Low: Optimize domain organization (future)

## Migration Impact

### Files to Move
- **To Framework Repo**: ~74 files (excluding duplicates)
- **To Builder Repo**: ~25 files
- **To Projects Repo**: ~55 files

### Domains Affected
- claude-projects-development → Split between builder/framework
- installation-system → Move to framework
- deep-research → Move to projects
- lean-canvas → Move to projects
- communication → Move to projects

### Risk Assessment
- **Low Risk**: Framework hooks (well-defined)
- **Medium Risk**: Builder components (dependencies)
- **High Risk**: Cross-domain service handlers (integration)