# Communication Commands Design

## Overview
Interactive commands to streamline message creation and content optimization workflows.

## Command Specifications

### 1. /generate-messaging

**Purpose**: Interactive wizard for creating targeted messages

**Command Structure:**
```yaml
name: generate-messaging
description: Create targeted messages for specific audiences
domain: communication
type: interactive
```

**Workflow:**
1. **Segment Selection**
   ```
   Select target audience:
   1. SMBs (50-250 employees)
   2. Consultants (1-50 employees)
   3. Regional Partners
   4. Developers
   5. Enterprise Decision Makers
   ```

2. **Context Gathering**
   ```
   What type of message?
   - Product announcement
   - Partnership invitation
   - Feature update
   - Success story
   - Educational content
   ```

3. **Pain Point Mapping**
   ```
   Which pain points to address? (select multiple)
   - 87% AI project failure rate
   - 6-month implementation cycles
   - Talent shortage (31%)
   - Capacity constraints
   - Speed to market
   ```

4. **Template Application**
   - Auto-select best template
   - Pre-fill with segment data
   - Apply Pain-Claim-Gain framework

5. **Output Generation**
   - Multiple format options (email, social, blog)
   - Length variations (short, medium, long)
   - Call-to-action customization

**Example Usage:**
```
/generate-messaging

> Target: Consultants
> Type: Partnership invitation
> Pain Points: Capacity, talent shortage
> Format: Email
> Length: Medium

Generated message:
Subject: Turn Away Fewer €500k Projects

Your expertise rivals the Big 5.
Your team size doesn't.

While 31% of boutiques cite talent shortage...
[continues with optimized message]
```

---

### 2. /optimize-content

**Purpose**: Enhance existing content for maximum impact

**Command Structure:**
```yaml
name: optimize-content
description: Analyze and optimize existing content
domain: communication
type: analytical
```

**Capabilities:**
1. **Content Analysis**
   - Identify current segment targeting
   - Assess pain point coverage
   - Evaluate value proposition strength
   - Check call-to-action effectiveness

2. **Optimization Suggestions**
   - Strengthen value quantification
   - Enhance emotional resonance
   - Improve clarity and flow
   - Add proof points

3. **A/B Variations**
   - Generate alternative headlines
   - Test different CTAs
   - Vary pain point emphasis

**Example Usage:**
```
/optimize-content [file-path or paste content]

Analysis:
- Current segment: SMBs (confidence: 75%)
- Pain points addressed: 2 of 5
- Value quantification: Missing
- CTA strength: Weak

Optimizations applied:
✓ Added "87% failure rate" statistic
✓ Quantified value: "6 months → 6 days"
✓ Strengthened CTA: "Start today" → "See live demo in next meeting"
✓ Added proof point: "Join 200+ successful implementations"
```

---

### 3. /segment-analyzer

**Purpose**: Deep analysis of audience targeting effectiveness

**Command Structure:**
```yaml
name: segment-analyzer
description: Analyze content for audience alignment
domain: communication
type: diagnostic
```

**Features:**
- Multi-stakeholder detection
- Journey stage mapping
- Channel recommendations
- Personalization opportunities

---

### 4. /message-test

**Purpose**: Validate messages against best practices

**Command Structure:**
```yaml
name: message-test
description: Test messages for effectiveness
domain: communication
type: validation
```

**Test Suite:**
1. **Clarity Tests**
   - Readability score
   - Jargon detection
   - Sentence complexity

2. **Impact Tests**
   - Emotional resonance
   - Urgency creation
   - Value clarity

3. **Technical Tests**
   - Fact checking
   - Metric validation
   - Link verification

**Output:**
```
Message Test Results:
━━━━━━━━━━━━━━━━━━━━
Clarity:        ████████░░ 80%
Impact:         ██████░░░░ 60%
Technical:      ██████████ 100%
Overall:        ████████░░ 80%

Recommendations:
- Increase urgency with deadline
- Add customer testimonial
- Simplify technical paragraph 3
```

## Implementation Patterns

### Command Registry
```yaml
# .claude/commands/communication/generate-messaging.md
# .claude/commands/communication/optimize-content.md
# .claude/commands/communication/segment-analyzer.md
# .claude/commands/communication/message-test.md
```

### Interactive Flow Handler
```javascript
async function handleInteractiveCommand(command, context) {
    const wizard = new MessageWizard();
    const responses = await wizard.gather([
        'segment',
        'messageType',
        'painPoints',
        'format'
    ]);

    return generateMessage(responses);
}
```

### Template Engine Integration
```javascript
const templates = {
    smb: require('./templates/smb'),
    consultant: require('./templates/consultant'),
    developer: require('./templates/developer')
};

function applyTemplate(segment, context) {
    const template = templates[segment];
    return template.render(context);
}
```

## Success Metrics

**Usage Metrics:**
- Commands per day
- Completion rate
- Time to complete

**Quality Metrics:**
- Message effectiveness scores
- Optimization improvement %
- Test pass rates

**Business Metrics:**
- Conversion rate impact
- Time saved per message
- Template reuse rate