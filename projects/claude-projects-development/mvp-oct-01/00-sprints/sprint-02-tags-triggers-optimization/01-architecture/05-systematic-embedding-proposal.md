# Systematic Embedding Proposal: Tags and Triggers Architecture

## Problem Statement

The Tag and Trigger architecture design currently exists only as sprint documentation in `sprint-02-tags-triggers-optimization/01-architecture/02-design-improvements.md`. It lacks systematic embedding in the framework's permanent architecture, meaning:

- No enforcement mechanisms
- No validation tooling
- No templates actively using it
- No persistent reference documentation
- No integration with existing components

## Proposed Systematic Embedding

### 1. Core Documentation Integration

#### A. Create `/docs/TAGS-AND-TRIGGERS.md`
**Purpose**: Permanent reference documentation
**Content**:
- Tag vocabulary and semantics
- Trigger hierarchy and usage
- Examples and anti-patterns
- Quick reference guide

#### B. Update `/docs/ARCHITECTURE.md`
**Section**: Add "Semantic Structure Standards"
**Content**:
- Reference to TAGS-AND-TRIGGERS.md
- Integration with architecture layers
- Compliance requirements

#### C. Update `CLAUDE.md`
**Section**: Add under "Universal Principles"
**Content**:
```markdown
### Semantic Structure Standards

**CRITICAL**: All components MUST follow XML tag and behavioral trigger standards.

Components use structured semantics:
- **XML Tags**: Provide semantic boundaries (see docs/TAGS-AND-TRIGGERS.md)
- **Behavioral Triggers**: Enforce priority hierarchy
- **Validation**: Automated compliance checking

See `/docs/TAGS-AND-TRIGGERS.md` for complete standards.
```

### 2. Template Integration

#### A. Component Templates
**Location**: `.claude/templates/`
```
.claude/templates/
├── output-style.template.md
├── subagent.template.md
├── hook.template.sh
└── command.template.md
```

Each template pre-populated with:
- Required XML tag structure
- Behavioral trigger placeholders
- Comments explaining usage
- Validation markers

#### B. Template Enforcement Hook
**File**: `.claude/hooks/pre-framework-enforce-templates.sh`
```bash
#!/usr/bin/env bash

# <metadata>
#   Hook: pre-framework-enforce-templates
#   Validates new components against templates
# </metadata>

# <critical>
#   MUST validate tag structure
#   MUST check trigger hierarchy
# </critical>
```

### 3. Validation Framework

#### A. Validation Scripts
**Location**: `.claude/scripts/validate/`
```
.claude/scripts/validate/
├── validate-tags.py          # XML tag validation
├── validate-triggers.sh      # Trigger hierarchy check
├── validate-component.sh     # Full component validation
└── validate-all.sh          # Framework-wide validation
```

#### B. Git Pre-commit Hook
**File**: `.git/hooks/pre-commit`
- Runs validation on changed components
- Prevents commit if validation fails
- Provides fix suggestions

### 4. Active Component Integration

#### A. Immediate Updates Required
1. **Output-styles**: Add tag structure to all active styles
2. **Subagents**: Implement task/rules/context tags
3. **Hooks**: Add metadata and critical sections
4. **Commands**: Include instruction tags

#### B. Migration Tracking
**File**: `.claude/migration-status.json`
```json
{
  "version": "2.0",
  "tag_trigger_compliance": {
    "output-styles": {
      "claude-projects-builder": false,
      "deep-research": false
    },
    "agents": {
      "status": "pending"
    }
  }
}
```

### 5. Enforcement Mechanisms

#### A. Hook-based Enforcement
```
Tool Use → Hook Trigger → Validation → Proceed/Block
```

Hooks that enforce standards:
- `pre-framework-validate-syntax.sh` - Check XML/trigger syntax
- `pre-framework-enforce-standards.sh` - Enforce compliance
- `post-framework-validate-output.sh` - Verify output structure

#### B. Settings Integration
**File**: `.claude/settings.json`
```json
{
  "standards": {
    "enforce_tags_triggers": true,
    "validation_level": "strict",
    "block_non_compliant": true
  },
  "hooks": {
    "pre-write": ["pre-framework-validate-syntax.sh"],
    "post-write": ["post-framework-validate-output.sh"]
  }
}
```

### 6. Living Architecture Maintenance

#### A. Architecture Decision Records (ADRs)
**Location**: `/docs/adr/`
```
/docs/adr/
├── 001-tags-triggers-adoption.md
├── 002-validation-framework.md
└── README.md
```

#### B. Version Management
**File**: `/docs/STANDARDS-VERSION.md`
- Current version: 2.0
- Change log
- Migration guides
- Deprecation notices

### 7. Testing and Quality Assurance

#### A. Test Suite
**Location**: `/tests/standards/`
```
/tests/standards/
├── test-xml-tags.py
├── test-triggers.py
├── test-templates.sh
└── fixtures/
    ├── valid/
    └── invalid/
```

#### B. CI/CD Integration
- GitHub Actions workflow
- Automated validation on PR
- Standards compliance badge
- Performance benchmarks

## Implementation Roadmap

### Phase 1: Foundation (Week 1)
1. Create `/docs/TAGS-AND-TRIGGERS.md`
2. Update CLAUDE.md with standards reference
3. Create validation scripts
4. Set up templates directory

### Phase 2: Integration (Week 2)
1. Update all documentation files
2. Create enforcement hooks
3. Migrate high-priority components
4. Implement validation framework

### Phase 3: Activation (Week 3)
1. Enable enforcement in settings.json
2. Run framework-wide validation
3. Fix non-compliant components
4. Document in ADRs

## Success Criteria

### Systematic Embedding Achieved When:

1. **Documentation**: Standards exist in permanent docs
2. **Templates**: All new components use templates
3. **Validation**: Automated checking in place
4. **Enforcement**: Hooks prevent non-compliance
5. **Integration**: Existing components migrated
6. **Maintenance**: Living architecture with versioning

## Maintenance Model

### Ongoing Maintenance:
- **Monthly**: Review and update standards
- **Quarterly**: Major version reviews
- **Per Sprint**: Validate new components
- **Continuous**: Monitor compliance metrics

### Governance:
- Standards committee (3 members)
- Change approval process
- Exception handling
- Deprecation policy

## Conclusion

The Tag and Trigger architecture must be systematically embedded through:

1. **Persistent Documentation** in `/docs/`
2. **Active Templates** in `.claude/templates/`
3. **Validation Framework** in `.claude/scripts/validate/`
4. **Enforcement Hooks** throughout workflow
5. **Living Architecture** with ADRs and versioning

This ensures the architecture is not just designed but actively maintained, enforced, and evolved as part of the framework's core infrastructure.