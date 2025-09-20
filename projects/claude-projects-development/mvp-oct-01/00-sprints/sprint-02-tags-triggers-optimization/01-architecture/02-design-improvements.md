# Design Document: Tags and Triggers Framework Enhancement

## Overview

This document defines the standardized approach for implementing XML tags and behavioral triggers across the Claude Projects framework, leveraging Claude's fine-tuning for improved component behavior and consistency.

## Design Principles

1. **Semantic Clarity**: Use XML tags to create clear semantic boundaries
2. **Behavioral Hierarchy**: Establish consistent trigger importance levels
3. **Progressive Disclosure**: Structure information from critical to optional
4. **Framework Alignment**: Leverage Claude's XML fine-tuning capabilities
5. **Backward Compatibility**: Maintain existing functionality during migration

## XML Tag Architecture

### Standard Tag Vocabulary

#### 1. Instruction Tags
```xml
<instructions>
  <critical>  <!-- Highest priority instructions -->
  <required>  <!-- Mandatory behavior -->
  <optional>  <!-- Discretionary guidance -->
</instructions>

<task>        <!-- Primary objective definition -->
<rules>       <!-- Specific constraints and requirements -->
<guidelines>  <!-- General behavioral direction -->
```

#### 2. Content Organization Tags
```xml
<context>     <!-- Background information -->
<data>        <!-- Input data for processing -->
<document>    <!-- Structured document content -->
<metadata>    <!-- Component metadata -->
```

#### 3. Example Structure Tags
```xml
<examples>
  <good-example description="[what this demonstrates]">
    <!-- Correct implementation -->
  </good-example>
  <bad-example description="[what to avoid]">
    <!-- Incorrect implementation -->
  </bad-example>
</examples>
```

#### 4. Reasoning and Output Tags
```xml
<thinking>    <!-- Internal reasoning process -->
<analysis>    <!-- Analytical breakdown -->
<answer>      <!-- Final structured response -->
<validation>  <!-- Verification results -->
```

#### 5. System Control Tags
```xml
<system-reminder>  <!-- Critical system-level reminders -->
<phase-gate>       <!-- Workflow checkpoint -->
<domain-check>     <!-- Domain boundary validation -->
```

## Behavioral Trigger Hierarchy

### Level 1: Absolute Requirements (Highest Priority)
- **NEVER**: Absolute prohibitions with no exceptions
- **ALWAYS**: Mandatory actions in all cases
- **MUST/MUST NOT**: Requirements without override capability

### Level 2: Critical Directives
- **CRITICAL**: Highest importance with rare exceptions
- **ESSENTIAL**: Core requirements for proper function
- **REQUIRED**: Necessary for compliance

### Level 3: Important Guidelines
- **IMPORTANT**: Significant behavioral guidelines
- **PRIORITY**: Takes precedence over general rules
- **RECOMMENDED**: Strong suggestions for best results

### Level 4: Warnings and Cautions
- **WARNING**: Potential issues to avoid
- **CAUTION**: Areas requiring careful attention
- **NOTE**: Helpful context or clarification

### Usage Guidelines
1. Use sparingly - overuse dilutes impact
2. Place at beginning of relevant section
3. Always use UPPERCASE for consistency
4. Combine with XML tags for structure

## Component-Specific Implementation

### Output-Styles Template
```markdown
---
name: {{domain}}-{{methodology}}
version: 1.0
---

# Custom Style Instructions

<instructions>
  <critical>
    **NEVER** violate domain boundaries
    **ALWAYS** follow the 5-phase workflow
    **MUST** validate all components
  </critical>

  <required>
    You are a {{domain}} specialist...
    **REQUIRED**: Use these subagents for designated tasks
  </required>

  <guidelines>
    Preferred patterns and approaches...
  </guidelines>
</instructions>

<examples>
  <good-example description="Proper workflow execution">
    <!-- Example of correct implementation -->
  </good-example>

  <bad-example description="Common anti-pattern">
    <!-- Example to avoid -->
  </bad-example>
</examples>
```

### Subagent Template
```markdown
---
name: {{domain}}-{{function}}
type: specialized
---

<task>
  Primary objective of this subagent
</task>

<rules>
  **MUST**: Complete validation before returning
  **NEVER**: Modify files outside domain
</rules>

<context>
  Domain-specific background and constraints
</context>
```

### Hook Template
```bash
#!/usr/bin/env bash

# <metadata>
#   Hook: {{event}}-{{domain}}-{{function}}
#   Priority: {{1-5}}
#   Timeout: 60s
# </metadata>

# <critical>
#   NEVER block research directories
#   MUST complete within 60 seconds
# </critical>
```

## Migration Strategy

### Phase 1: High-Priority Components (Week 1)
1. **claude-projects-builder** output-style
2. **deep-research** subagents
3. **Framework enforcement** hooks

### Phase 2: Core Components (Week 2)
1. Remaining output-styles
2. Validation and test subagents
3. Sprint management hooks

### Phase 3: Documentation (Week 3)
1. Update CLAUDE.md with standards
2. Create migration guide
3. Update component templates

## Validation Rules

### Automated Checks
1. **Tag Balance**: Ensure all opened tags are closed
2. **Trigger Consistency**: Verify uppercase usage
3. **Hierarchy Compliance**: Check trigger level appropriateness
4. **Structure Validation**: Confirm required sections present

### Manual Review
1. **Semantic Accuracy**: Tags match content type
2. **Trigger Appropriateness**: Level matches importance
3. **Example Quality**: Good/bad examples provide clear contrast
4. **Documentation Completeness**: All sections properly documented

## Success Metrics

1. **Consistency Score**: 95%+ components follow standards
2. **Validation Pass Rate**: 100% automated checks pass
3. **Migration Completion**: All components updated within 3 weeks
4. **Error Reduction**: 50% fewer structure-related issues

## Implementation Checklist

- [ ] Create validation scripts for automated checking
- [ ] Update component templates with new structure
- [ ] Migrate high-priority components first
- [ ] Document changes in CLAUDE.md
- [ ] Create training materials for team
- [ ] Establish review process for new components
- [ ] Monitor and measure improvement metrics

## Appendix: Quick Reference

### When to Use Which Tag
- **Instructions**: Commands and requirements
- **Context**: Background and setup information
- **Data**: Input to be processed
- **Examples**: Demonstrating patterns
- **Thinking**: Internal reasoning
- **System-reminder**: Critical warnings

### When to Use Which Trigger
- **NEVER/ALWAYS**: Non-negotiable rules
- **MUST/MUST NOT**: Requirements
- **CRITICAL**: Highest priority
- **IMPORTANT**: Significant guidelines
- **WARNING**: Potential problems
- **NOTE**: Helpful context