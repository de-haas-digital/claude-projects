---
name: docs:development
description: Generate internal methodology documentation (private repository)
type: command
category: documentation
---

# Development Documentation Generation Command

## Purpose
Generate comprehensive internal documentation for the claude-projects-development repository, following the Sprint 38 Two-Repository Documentation Architecture.

## Command Definition

```yaml
name: docs:development
description: Generate internal technical and methodology documentation
repository_target: claude-projects-development (private)
architecture_model: development_internal

workflow:
  phase_1_detection:
    - detect_repository_type: "development"
    - validate_internal_audience: true
    - confirm_methodology_scope: "architecture + methodology + processes"
  
  phase_2_planning:
    - identify_architecture_changes
    - map_to_development_templates
    - plan_technical_specifications
    - design_methodology_documentation
  
  phase_3_generation:
    subagent: documentation-generator
    context: |
      Repository Type: Development (Private/Internal)
      Audience: Framework developers, architecture team
      Content Scope: Internal methodology and architecture:
      - System architecture (architecture/)
      - 5-phase workflow methodology (methodology/)
      - Development processes (development/)
      - Subagent portfolio (subagents/)
      - Internal team processes (internal/)
      
      Architecture Rules:
      - Technical depth and methodology focus
      - Internal IP and methodology protection
      - Complete development workflow documentation
      - Integration with existing ADRs and sprints
    
    tone: "Technical, detailed, methodology-focused, comprehensive"
    structure: "architecture/ → methodology/ → development/ → subagents/ → internal/"
    
  phase_4_validation:
    subagent: validation-specialist
    focus: "Technical accuracy and methodology consistency"
    criteria: |
      - Architecture alignment with Sprint 38 decisions
      - Methodology consistency with 5-phase workflow
      - Complete development process coverage
      - Integration with existing sprint documentation
      - Internal process clarity and completeness
    
  phase_5_testing:
    subagent: test-runner
    tests: |
      - Architecture decision validation
      - Methodology process verification
      - Development workflow testing
      - ADR cross-reference validation
      - Internal process execution testing
    
  phase_6_integration:
    - adr_cross_references: "Link to architecture decisions"
    - methodology_consistency_check: "Validate 5-phase workflow"
    - sprint_integration: "Connect to sprint documentation"
    - internal_knowledge_base_update: "Update team knowledge"
```

## Usage Examples

### Complete Internal Documentation
```bash
# Generate complete development documentation
docs:development --scope=complete --audience=internal

# Update methodology documentation
docs:development --section=methodology --update

# Generate architecture documentation
docs:development --section=architecture --include-adrs
```

### Integration with Sprints
```bash
# Document sprint methodology
docs:development --sprint-integration --methodology

# Update with new ADRs
docs:development --update-adrs --architecture
```

## Expected Outputs

### Documentation Structure Created
```
docs/
├── README.md                        # Internal developer onboarding
├── architecture/                    # System architecture
│   ├── overview.md                  # Complete system design
│   ├── control-points.md            # 5 architectural control points
│   ├── parallel-chains.md           # Parallel QA chains architecture
│   └── decisions/                   # Architecture decision records
├── methodology/                     # Builder methodology
│   ├── 5-phase-workflow.md          # Complete workflow guide
│   ├── parallel-execution.md        # Parallel execution patterns
│   └── quality-gates.md             # Quality gate definitions
├── development/                     # Development processes
│   ├── setup.md                     # Development environment
│   ├── workflows.md                 # Team workflows
│   └── standards.md                 # Code and process standards
├── subagents/                       # Subagent system
│   ├── architecture.md              # Subagent design principles
│   ├── portfolio.md                 # Agent portfolio management
│   └── specifications/              # Individual agent specs
└── internal/                        # Internal processes
    ├── team-processes.md            # Team collaboration
    └── quality-standards.md         # Quality enforcement
```

### Quality Standards Applied
- Complete technical depth and specifications
- Methodology integration with existing sprint work
- Architecture decision traceability
- Internal process clarity and completeness
- Protected methodology and IP documentation

## Architecture Integration

### Repository Model Compliance
- **Development Repository Focus**: Internal methodology and architecture
- **Private Audience**: Framework developers, architecture team
- **Technical Depth**: Complete system architecture and methodology
- **Protected IP**: Builder methodology remains internal

### Sprint Integration
- Connection to existing ADR documentation
- Integration with sprint retrospectives and learnings
- Methodology documentation from actual implementation
- Process improvement based on real experience

## Success Metrics

### Developer Success Metrics
- Developer onboarding time: < 2 days
- Architecture understanding: Measured via contribution quality
- Methodology compliance: Tracked via sprint execution
- Process clarity: Measured via team feedback

### Documentation Quality Metrics
- Technical accuracy: 100%
- Methodology consistency: Complete alignment
- Architecture coverage: All components documented
- Process completeness: All workflows covered

## Integration Hooks

### Pre-Generation Validation
- Repository type detection (development)
- Architecture model validation (internal)
- Methodology scope confirmation

### Post-Generation Quality Gates
- Technical accuracy validation
- Architecture decision alignment
- Methodology consistency check
- Internal process completeness audit

### Cross-Reference Maintenance
- ADR integration and updates
- Sprint documentation connection
- Methodology evolution tracking
- Process improvement integration

---

**Architecture**: Sprint 38 Two-Repository Documentation Model
**Repository**: Development (Private/Internal)
**Audience**: Framework developers, architecture team