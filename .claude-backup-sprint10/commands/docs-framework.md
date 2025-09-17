---
name: docs:framework
description: Generate user-focused framework documentation (public repository)
type: command
category: documentation
---

# Framework Documentation Generation Command

## Purpose
Generate comprehensive user-facing documentation for the claude-projects framework repository, following the Sprint 38 Two-Repository Documentation Architecture.

## Command Definition

```yaml
name: docs:framework
description: Generate user-focused framework documentation
repository_target: claude-projects (public)
architecture_model: framework_public

workflow:
  phase_1_detection:
    - detect_repository_type: "framework"
    - validate_public_audience: true
    - confirm_user_journey_scope: "complete onboarding + advanced usage"
  
  phase_2_planning:
    - identify_user_journey_gaps
    - map_to_framework_templates
    - plan_examples_and_tutorials
    - design_progressive_disclosure
  
  phase_3_generation:
    subagent: documentation-generator
    context: |
      Repository Type: Framework (Public)
      Audience: End users, community, framework adopters
      Content Scope: Complete user journey including:
      - Complete onboarding (getting-started/)
      - Framework components (components/)
      - Domain examples (examples/)
      - API reference (api/)
      - Community contribution (contributing/)
      
      Architecture Rules:
      - Include workspace setup guidance (was template docs)
      - Progressive disclosure within framework docs
      - Community-focused tone and examples
      - Links to development docs for contributors
    
    tone: "Welcoming, clear, example-driven, community-focused"
    structure: "getting-started/ → components/ → examples/ → api/ → contributing/"
    
  phase_4_validation:
    subagent: validation-specialist
    focus: "User journey validation and community experience"
    criteria: |
      - Progressive disclosure from basic to advanced
      - Working examples and clear tutorials
      - Complete onboarding experience
      - Smooth graduation to contributing
      - Community accessibility and welcoming tone
    
  phase_5_testing:
    subagent: test-runner
    tests: |
      - Example code execution validation
      - Link validation (internal and external)
      - Onboarding tutorial completion testing
      - Cross-repository link verification (to development)
      - Community contribution workflow testing
    
  phase_6_integration:
    - cross_repository_links: "Link to development docs for contributors"
    - community_contribution_setup: "Enable community participation"
    - deployment_to_public_docs: "Prepare for public distribution"
```

## Usage Examples

### Basic Framework Documentation
```bash
# Generate complete framework documentation
docs:framework --scope=complete --audience=public

# Generate specific section
docs:framework --section=getting-started --audience=new-users

# Update existing documentation
docs:framework --update --section=components
```

### Integration with Architecture
```bash
# Generate with architecture awareness
docs:framework --architecture-aware --repository=public

# Validate against two-repository model
docs:framework --validate --model=sprint38
```

## Expected Outputs

### Documentation Structure Created
```
docs/
├── README.md                    # Framework overview with clear navigation
├── getting-started/            # Complete onboarding (was template docs)
│   ├── installation.md         # Framework installation
│   ├── workspace-setup.md      # User workspace creation
│   ├── first-project.md        # Tutorial for immediate success
│   └── verification.md         # Success confirmation
├── components/                 # Framework building blocks
├── examples/                   # Domain-specific implementations  
├── api/                        # Technical reference
└── contributing/               # Community participation
```

### Quality Standards Applied
- User journey optimization (discovery → usage → mastery → contribution)
- Progressive disclosure within framework documentation
- Community-focused tone and accessibility
- Working examples and verification steps
- Clear graduation path to development repository

## Architecture Integration

### Repository Model Compliance
- **Framework Repository Focus**: Complete user journey documentation
- **Public Audience**: End users, community, framework adopters
- **Content Integration**: Includes onboarding that was previously "template" docs
- **Progressive Links**: Clear path to development docs for contributors

### Cross-Repository Coordination
- Links to development repository for contributor onboarding
- Maintains separation between public framework and private methodology
- Respects user workspace privacy (no documentation in user workspaces)
- Enables smooth graduation from user to contributor

## Success Metrics

### User Journey Metrics
- Time to first successful project: < 20 minutes
- Framework adoption rate: Track via documentation usage
- Onboarding completion rate: > 95%
- Graduation to contributing: > 60%

### Quality Metrics
- All examples tested and working
- Link validation success: 100%
- Community accessibility score: High
- Documentation currency: Updated with releases

## Integration Hooks

### Pre-Generation Validation
- Repository type detection and validation
- Architecture model compliance check
- User journey scope validation

### Post-Generation Quality Gates
- User experience validation
- Example code testing
- Cross-repository link verification
- Community accessibility audit

---

**Architecture**: Sprint 38 Two-Repository Documentation Model
**Repository**: Framework (Public)
**Audience**: End users, community, framework adopters