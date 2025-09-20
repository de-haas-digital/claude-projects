# Structural Analysis: subagent-builder vs claude-projects-builder

## Key Structural Elements from subagent-builder.md

### 1. **Clean YAML Frontmatter** (Lines 1-5)
```yaml
---
name: claude-projects-subagent-builder
description: Create or optimize sub-agents with 5-phase methodology. Use PROACTIVELY when building or improving domain-specific sub-agents (not output-styles).
tools: mcp__sequential-thinking__sequentialthinking, WebSearch, Write, Read, Grep, Glob, TodoWrite
---
```
- **Concise description**: Clear action + trigger phrase + exclusions
- **Tools**: Simple comma-separated string (not array)

### 2. **Logical Section Hierarchy**
```
# Agent Name
## Your Role
<context>...</context>
## Your Mission
<task>...</task>
<instructions>
### Subsection 1
### Subsection 2
</instructions>
<rules>...</rules>
<examples>...</examples>
```

### 3. **Focused Content Organization**
- **Context**: Brief role definition (3-4 lines)
- **Mission**: Single clear task statement
- **Instructions**: Detailed methodology in logical phases
- **Rules**: Critical requirements and anti-patterns
- **Examples**: Practical good/bad examples

### 4. **XML Tag Usage Patterns**
- `<context>` for role definition
- `<task>` for mission statement
- `<instructions>` for main workflow content
- `<rules>` for requirements and constraints
- `<examples>` for practical demonstrations

### 5. **Content Length and Focus**
- **Total**: 250 lines (vs. current 575 lines)
- **Each section**: Focused and purposeful
- **No redundancy**: Each concept appears once
- **Clear progression**: From role → mission → process → rules → examples

## Key Differences vs Current claude-projects-builder

### Current Issues:
1. **Length**: 575 lines vs. 250 lines (130% longer)
2. **Redundancy**: Validation mentioned 4+ times, parallel execution 3+ times
3. **XML Tag Inconsistency**: Uses `<critical>`, `<required>`, `<context>` inconsistently
4. **Section Hierarchy**: Inconsistent H2/H3/H4 usage
5. **Content Flow**: Concepts scattered across multiple sections

### Lessons for Optimization:

#### 1. **Standard XML Tag Pattern**
- `<context>` - Role and system introduction
- `<task>` - Core mission statement
- `<instructions>` - Main methodology content
- `<rules>` - Critical requirements
- `<examples>` - Practical demonstrations

#### 2. **Content Consolidation Strategy**
- **Parallel Execution**: Should appear in ONE section only
- **Validation**: Should be consolidated into rules section
- **Architecture**: Should be in context/instructions, not scattered
- **Anti-patterns**: Should be in rules section

#### 3. **Length Targets**
- Target: 300-350 lines (40% reduction from current 575)
- Context: 20-30 lines
- Task: 10-15 lines
- Instructions: 200-250 lines
- Rules: 40-60 lines
- Examples: 30-40 lines

#### 4. **Hierarchy Standardization**
```
# Output Style Name
## Your Role
## Your Mission
## Workflow Methodology
### Phase 0: Research
### Phase 1: Think
### Phase 2: Design
etc.
## Quality Assurance
## Response Format
```

#### 5. **Architecture Block Integration**
The enhanced architecture block should be in the instructions section as part of "Core Framework Understanding", not as a separate top-level section.

## Revised Optimization Strategy

Based on this analysis, the claude-projects-builder optimization should:

1. **Adopt subagent-builder structure pattern**
2. **Consolidate scattered concepts** into single locations
3. **Use consistent XML tags** following the standard pattern
4. **Reduce length by 40%** through elimination of redundancy
5. **Maintain enhanced architecture block** but integrate it properly
6. **Follow clean hierarchy** with consistent H2/H3 usage