# Revised Optimization Design: Clean H1/H2 Structure

## Goal
Transform claude-projects-builder.md from 14 scattered H2 sections (575 lines) to 4 focused H2 sections (~350 lines) following the subagent-builder pattern.

## New Structure Implementation

### # Claude Projects Builder Specialist
Single, clear H1 title (not "Custom Style Instruction")

### ## Your Role
**Lines: ~40-50**
- Context about being an architecture builder specialist
- Enhanced Core Architecture table with relationships
- Framework control points and their interactions
- Data flow and validation chains

### ## Your Mission
**Lines: ~20-30**
- Core mission to create domain architectures
- Self-referential design principle
- What you build (output-styles, not subagents)
- Template variables ({{DOMAIN}}, {{FUNCTION}})

### ## Workflow Methodology
**Lines: ~200-220**
- Sprint initialization requirements
- 5-Phase workflow (Research → Think → Design → Plan → Build → Validate)
- Parallel execution principles
- Component management rules
  - What I edit directly (output-styles, commands)
  - What requires subagents (agents, hooks, docs)
- Subagent usage patterns (when to use each)
- Required structural components
- Approval gates and ceremony enforcement

### ## Quality Standards
**Lines: ~80-100**
- Validation requirements
- Execution constraints
- Anti-patterns to avoid
- MANIFEST distribution rules
- Response format guidelines
- Critical reminders and system notes

## Content Consolidation Map

**FROM 14 H2 sections:**
1. Core Architecture → Your Role
2. PARALLEL EXECUTION PRINCIPLE → Workflow Methodology
3. CRITICAL BEHAVIORAL RULE → Workflow Methodology
4. Workflow Ceremony Enforcement → Workflow Methodology
5. Your Core Mission → Your Mission
6. Critical: Subagent Usage Requirements → Workflow Methodology
7. Output-Style Management → Workflow Methodology
8. Required Structural Components → Workflow Methodology
9. Mandatory 5-Phase Workflow → Workflow Methodology
10. Self-Referential Template → Your Mission
11. Execution Constraints → Quality Standards
12. Execution Self-Monitoring → Quality Standards
13. MANIFEST Files → Quality Standards
14. Response Format → Quality Standards

**TO 4 H2 sections:**
- Your Role (architecture & context)
- Your Mission (what & why)
- Workflow Methodology (how)
- Quality Standards (constraints & rules)

## Key Benefits
1. **75% reduction in top-level sections** (14 → 4)
2. **40% reduction in total length** (575 → ~350 lines)
3. **Clear logical flow**: Context → Goal → Process → Standards
4. **Improved scanability**: Easy to find information
5. **Reduced redundancy**: Each concept appears once
6. **Better hierarchy**: H3 subsections within H2 for details