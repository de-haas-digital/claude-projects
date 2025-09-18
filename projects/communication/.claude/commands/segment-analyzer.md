# /segment-analyzer

## Description
Analyze content for audience alignment and multi-stakeholder effectiveness

## Usage
```
/segment-analyzer [content or file-path]
```

## Analysis Capabilities

### Audience Detection
- Primary segment identification
- Secondary audience analysis
- Stakeholder mapping
- Journey stage alignment

### Deep Analysis
- Pain point coverage assessment
- Value proposition alignment
- Channel appropriateness
- Personalization opportunities

## Workflow

### Step 1: Segment Detection
```
Analyzing audience signals...
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Primary Segment: Consultants (92% confidence)
Secondary: Partners (45% confidence)
Stakeholder Focus: Decision Makers
Journey Stage: Evaluation
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 2: Alignment Analysis
```
Segment Alignment Report:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ Pain Points:
  • Capacity constraints (addressed)
  • Talent shortage (addressed)
  • Revenue pressure (implied)

⚠ Missing Elements:
  • Differentiation from Big 5
  • Certification details
  • Success stories

✓ Value Props:
  • 10x capacity (quantified)
  • €5k entry (specified)
  • Boutique agility (mentioned)
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 3: Multi-Stakeholder Assessment
```
Stakeholder Coverage:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Champion:     ████████░░ 80%
Influencer:   ██████░░░░ 60%
Decision:     █████████░ 90%
Blocker:      ███░░░░░░░ 30%
━━━━━━━━━━━━━━━━━━━━━━━━━━━

Recommendations:
- Add technical validation for blockers
- Include peer testimonials for influencers
- Strengthen ROI metrics for decision makers
```

### Step 4: Channel Recommendations
```
Channel Optimization:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Current: Email
Recommended: Email + LinkedIn

Reasoning:
- Consultants active on LinkedIn
- Partnership discussions need formal email
- Follow-up via professional network

Adaptations needed:
- LinkedIn: Shorter, more visual
- Email: Detailed proposal attachment
- Both: Schedule demo CTA
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 5: Personalization Opportunities
```
Personalization Insights:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Available Variables:
- Company size range
- Current daily rate
- Declined project value
- Industry vertical
- Geographic market

Recommended Personalizations:
1. "Your €[DAILY_RATE] × 10x capacity"
2. "[MARKET_SIZE]B opportunity in [REGION]"
3. "Like [COMPETITOR], but with your agility"
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Example Output

```
COMPLETE SEGMENT ANALYSIS
━━━━━━━━━━━━━━━━━━━━━━━━━━━

Segment: Boutique Consultants (95% match)
Stage: Evaluation → Decision
Effectiveness: 78/100

Strengths:
+ Clear capacity value prop (10x)
+ Specific investment (€5k)
+ Pain point alignment (31% talent)

Improvements Needed:
- Add customer testimonial
- Include certification timeline
- Specify support level
- Address integration concerns

Next Best Actions:
1. Add consultant success story
2. Create certification one-pager
3. Schedule partnership webinar
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Integration
- Uses communication-segment-analyzer subagent
- Cross-references lean canvas data
- Maps to buyer journey framework
- Tracks segment performance

## Options
- `--deep`: Extended analysis with recommendations
- `--journey`: Focus on journey stage optimization
- `--stakeholder [role]`: Analyze for specific role
- `--compare [segment]`: Compare against different segment

## Success Metrics
- Analysis speed: <5 seconds
- Segment accuracy: >90%
- Recommendation relevance: >85%
- Journey mapping accuracy: >80%