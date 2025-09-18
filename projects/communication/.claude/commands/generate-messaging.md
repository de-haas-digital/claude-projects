# /generate-messaging

## Description
Create targeted messages for specific audience segments using templates and optimization

## Usage
```
/generate-messaging
```

## Interactive Workflow

### Step 1: Segment Selection
```
Select target audience:
1. SMBs (50-250 employees) - Speed and ROI focus
2. Consultants (1-50 employees) - Capacity and revenue
3. Regional Partners - Territory and methodology
4. Developers - Technical and open-source
5. Enterprise Decision Makers - Compliance and scale
```

### Step 2: Message Type
```
What type of message?
- Product announcement
- Partnership invitation
- Feature update
- Success story
- Educational content
- Demo invitation
- Onboarding sequence
```

### Step 3: Pain Point Selection
```
Which pain points to address? (select multiple)
- 87% AI project failure rate
- 6-month implementation cycles
- 31% talent shortage
- Capacity constraints
- Speed to market
- Compliance requirements
- Integration complexity
```

### Step 4: Format & Channel
```
Output format:
- Email (subject + body)
- Social media (LinkedIn, Twitter)
- Blog post (headline + excerpt)
- Landing page (headline + CTA)
- Sales script (opening + value prop)
```

### Step 5: Optimization
- Applies Pain-Claim-Gain framework
- Ensures value quantification
- Strengthens call-to-action
- Validates segment alignment

## Example Output

```
Target: Consultants
Type: Partnership invitation
Pain Points: Capacity, talent shortage

Generated Message:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Subject: Turn Away Fewer €500k Projects

Your expertise rivals the Big 5.
Your team doesn't.

While 31% of boutiques cite talent shortage, you're
declining profitable projects daily.

Claude Projects multiplies your capacity 10x:
• Same team, 10x delivery
• €5k entry, immediate ROI
• Big 5 capabilities, boutique agility

See live demo: [calendar link]

Turn "we can't take that" into "starting Monday."
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Integration
- Uses communication-message-optimizer subagent
- Applies segment-specific templates
- Validates with editorial-validator
- Tracks performance metrics

## Options
- `--segment [name]`: Pre-select audience segment
- `--type [type]`: Pre-select message type
- `--quick`: Skip interactive, use defaults
- `--test`: Generate A/B variations

## Success Metrics
- Message generation: <30 seconds
- Template match rate: >90%
- Value quantification: 100%
- Segment accuracy: >95%