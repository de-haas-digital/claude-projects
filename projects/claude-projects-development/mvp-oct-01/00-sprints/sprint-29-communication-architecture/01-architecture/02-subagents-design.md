# Communication Subagents Design

## Overview
Three specialized subagents to support the communication architecture, each focusing on a critical aspect of messaging excellence.

## Subagent Specifications

### 1. communication-message-optimizer.md

**Purpose**: Optimize messages for maximum impact and conversion

**Capabilities:**
- Analyze draft content against segment pain points
- Apply Pain-Claim-Gain framework systematically
- Ensure quantified value propositions (metrics, percentages)
- Validate call-to-action effectiveness
- Transform features into benefits
- Strengthen emotional resonance

**Workflow:**
1. Receive draft message and target segment
2. Identify pain point alignment
3. Apply optimization frameworks
4. Quantify value claims
5. Enhance call-to-action
6. Return optimized version with rationale

**Integration Points:**
- Works with communication output-style
- Can be invoked by hooks for quality gates
- Provides before/after comparison

---

### 2. communication-segment-analyzer.md

**Purpose**: Ensure precise audience targeting and personalization

**Capabilities:**
- Identify target audience characteristics
- Map content to buyer journey stages
- Detect multi-stakeholder requirements
- Recommend personalization strategies
- Analyze intent signals
- Suggest channel-specific adaptations

**Workflow:**
1. Analyze content for audience indicators
2. Map to customer segment profiles
3. Identify journey stage alignment
4. Detect stakeholder perspectives needed
5. Recommend segment-specific adjustments
6. Provide personalization opportunities

**Segment Profiles:**
- SMBs: Speed, control, ROI focus
- Consultants: Capacity, revenue, differentiation
- Partners: Territory, methodology, support
- Developers: Technical depth, open-source, contribution

**Integration Points:**
- Pre-content creation analysis
- Post-creation validation
- Dynamic segmentation updates

---

### 3. communication-editorial-validator.md

**Purpose**: Ensure editorial excellence and consistency

**Capabilities:**
- Check adherence to style guidelines
- Ensure accessibility standards (WCAG)
- Validate technical accuracy
- Maintain consistent voice and tone
- Check for anti-patterns
- Verify inclusive language

**Validation Criteria:**
- **Voice**: Warm, professional, confident
- **Structure**: Logical flow, clear hierarchy
- **Clarity**: One idea per sentence
- **Evidence**: Metrics, case studies, proof points
- **Accessibility**: Global audience, screen readers
- **Consistency**: Terminology, formatting, style

**Workflow:**
1. Parse content for style elements
2. Check against editorial guidelines
3. Validate technical claims
4. Assess accessibility compliance
5. Identify anti-patterns
6. Return validation report with fixes

**Integration Points:**
- Quality gates in content pipeline
- Pre-publication validation
- Continuous improvement feedback

---

### 4. communication-readme-architect.md

**Purpose**: Generate READMEs that guide Claude Code installation and configuration

**Capabilities:**
- Understand READMEs as Claude Code instructions (not human docs)
- Generate machine-parseable installation patterns
- Create self-updating documentation structures
- Embed configuration templates with {{PLACEHOLDERS}}
- Design two-layer strategy documentation
- Integrate Installation-as-Testing patterns

**README Philosophy:**
- Traditional: READMEs tell humans what to do
- Our Approach: READMEs tell Claude Code what to do
- Result: Self-configuring, self-improving systems

**Workflow:**
1. Analyze component requirements
2. Generate Claude Code-readable instructions
3. Embed configuration templates
4. Add self-validation patterns
5. Include improvement feedback loops
6. Create minimal human overview

**Template Structure:**
```markdown
# [Component Name]

## Overview (Human-Readable)
Brief description for context

## Installation Instructions (Claude Code-Readable)
### Detection Patterns
- Environment variables to check
- Paths to validate
- Dependencies to verify

### Configuration Templates
\`\`\`json
{
  "setting": "{{DYNAMIC_VALUE}}",
  "path": "{{AUTO_DETECTED_PATH}}"
}
\`\`\`

### Validation Steps
- Test commands
- Success indicators
- Failure recovery

### Self-Improvement
- Gap detection patterns
- Feedback collection
- Update triggers
```

**Integration Points:**
- Works with installation-system agents
- Triggers validation hooks
- Updates based on successful installations

---

### 5. communication-research-integrator.md

**Purpose**: Integrate deep-research and lean-canvas insights via message bus

**Capabilities:**
- Query deep-research for market insights
- Pull lean canvas customer segments
- Synthesize research into messaging
- Track competitive messaging evolution
- Monitor market trend changes
- Update messaging based on research

**Message Bus Integration:**
```yaml
subscriptions:
  - topic: deep-research/market-analysis
  - topic: deep-research/competitor-messaging
  - topic: lean-canvas/segment-updates
  - topic: lean-canvas/pain-point-evolution

publications:
  - topic: communication/message-effectiveness
  - topic: communication/segment-performance
```

**Workflow:**
1. Subscribe to research topics
2. Receive market/segment updates
3. Analyze impact on messaging
4. Generate recommendations
5. Update templates/strategies
6. Publish effectiveness metrics

**Research Integration Examples:**
- Deep-research finds new competitor → Update differentiation
- Lean canvas identifies new pain point → Create new templates
- Market analysis shows trend → Adjust messaging strategy

## Parallel Documentation Strategy

**Documentation Generation Groups:**

**Group 1: Core Documentation (5 parallel)**
- Communication playbook
- SMB messaging guide
- Consultant partnership guide
- Developer documentation
- Partner recruitment guide

**Group 2: Template Documentation (5 parallel)**
- Email template guide
- Social media templates
- Landing page templates
- Case study templates
- Technical documentation templates

**Group 3: Operational Documentation (4 parallel)**
- Editorial standards
- Performance tracking guide
- A/B testing methodology
- Quick reference cards

**Execution Pattern:**
```bash
# All in ONE message for parallel execution
Task(generate playbook)
Task(generate SMB guide)
Task(generate consultant guide)
Task(generate developer guide)
Task(generate partner guide)
```

## Message Bus Architecture

**Communication Domain Events:**
```yaml
events:
  outbound:
    - message.created
    - campaign.launched
    - segment.performance.updated
    - template.effectiveness.measured

  inbound:
    - research.insight.available
    - canvas.segment.updated
    - market.trend.detected
    - competitor.message.analyzed
```

**Cross-Domain Workflows:**
1. Lean canvas updates segment → Communication updates templates
2. Deep-research finds pattern → Communication adjusts strategy
3. Communication measures effectiveness → Feeds back to canvas

## Common Attributes

**All subagents include:**
- YAML frontmatter with domain classification
- Integration with communication output-style
- Metrics tracking for effectiveness
- Feedback loop for improvement
- Parallel execution capability

## Deployment Strategy

**Parallel Creation:**
- All three subagents can be created simultaneously
- Each follows the standard 5-phase subagent builder process
- Validation occurs after creation

**Testing Requirements:**
- Unit tests for each capability
- Integration tests with output-style
- Performance metrics baseline
- User acceptance criteria

## Success Metrics

**Message Optimizer:**
- Conversion rate improvement
- Clarity score increase
- Value quantification presence

**Segment Analyzer:**
- Targeting accuracy
- Personalization depth
- Journey stage alignment

**Editorial Validator:**
- Style guide compliance
- Accessibility score
- Consistency metrics