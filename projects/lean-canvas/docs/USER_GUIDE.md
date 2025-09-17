# Lean Canvas User Guide

**Complete step-by-step guide for systematic business model development with AI enhancement**

## Table of Contents

1. [Getting Started](#getting-started)
2. [Canvas Creation Workflow](#canvas-creation-workflow)
3. [Validation Process](#validation-process)
4. [Research Integration](#research-integration)
5. [Canvas Evolution](#canvas-evolution)
6. [Portfolio Management](#portfolio-management)
7. [Common Scenarios](#common-scenarios)
8. [Troubleshooting](#troubleshooting)

## Getting Started

### Prerequisites Checklist

- [ ] Claude Projects Framework installed
- [ ] Basic understanding of LEAN startup methodology
- [ ] Access to potential customers for validation
- [ ] Clear business idea or problem to explore

### Initial Setup

1. **Switch to lean-canvas domain**:
   ```bash
   /output-style lean-canvas
   ```

2. **Verify domain activation**:
   ```
   # You should see lean-canvas domain active
   # Framework will guide you through canvas workflows
   ```

3. **Understand research depth options**:
   - **Light**: Quick validation with WebSearch (30-60 min)
   - **Standard**: Enhanced with targeted research (1-2 hours)
   - **Deep**: Comprehensive research integration (multi-day)

### Your First Canvas Session

**Example Request**:
```
Help me create a LEAN canvas for a mobile app that helps college students find study groups
```

**What Happens**:
1. Framework creates `projects/lean-canvas/study-group-app/`
2. Sets up 5-phase directory structure
3. Guides you through systematic canvas development
4. Configures validation experiments
5. Sets up research integration based on your needs

## Canvas Creation Workflow

### Phase 1: Problem Hypothesis Development

**Duration**: 15-30 minutes
**Goal**: Define clear, focused problem statements

**Step-by-Step Process**:

1. **Problem Identification**:
   ```
   What are the top 3 problems your target customers face?
   ```
   - Focus on problems you've personally experienced
   - Validate problems exist before building solutions
   - Maximum 3 problems (focus principle)

2. **Customer Segment Definition**:
   ```
   Who specifically experiences these problems?
   ```
   - Be specific (not "everyone")
   - Define demographics, behaviors, contexts
   - Start with single segment, expand later

3. **Problem Ranking**:
   ```
   Which problem, if solved, would customers pay for?
   ```
   - Rank problems by urgency and frequency
   - Identify primary problem to focus on
   - Validate problem-customer segment fit

**Example Output**:
```markdown
# Problem Hypothesis - Study Group App

## Primary Problem
College students struggle to find study partners for specific courses and subjects

## Secondary Problem
Study groups often lack structure and clear goals

## Target Customer Segment
- Undergraduate students at 4-year universities
- Taking challenging STEM courses
- Prefer collaborative learning
- Age 18-22, tech-savvy
```

### Phase 2: Solution and Value Proposition

**Duration**: 15-30 minutes
**Goal**: Define minimum viable solution and unique value

**Step-by-Step Process**:

1. **Solution Features**:
   ```
   What's the minimum feature set to solve the primary problem?
   ```
   - Focus on core problem-solving features
   - Avoid feature creep in initial canvas
   - Think minimum viable product (MVP)

2. **Unique Value Proposition**:
   ```
   What makes your solution different and compelling?
   ```
   - Clear, single sentence value statement
   - Focus on primary customer benefit
   - Differentiation from existing solutions

3. **High-Level Concept**:
   ```
   How would customers describe your solution to others?
   ```
   - Simple, memorable description
   - Benefits-focused, not features-focused
   - Addresses the "why should I care?" question

**Example Output**:
```markdown
# Solution & Value Proposition - Study Group App

## Core Solution Features
- Course-specific study group matching
- Structured study session planning
- Progress tracking and accountability

## Unique Value Proposition
"The only app that matches you with serious study partners for your specific courses"

## High-Level Concept
"Tinder for study groups" - swipe to find study partners in your courses
```

### Phase 3: Business Model Components

**Duration**: 20-30 minutes
**Goal**: Complete business model definition

**Step-by-Step Process**:

1. **Revenue Streams**:
   ```
   How will you make money from this solution?
   ```
   - Primary revenue model
   - Pricing strategy rationale
   - Secondary revenue opportunities

2. **Key Metrics**:
   ```
   What numbers will tell you if you're succeeding?
   ```
   - User acquisition metrics
   - Engagement/retention metrics
   - Revenue metrics
   - Problem-solution fit indicators

3. **Channels & Cost Structure**:
   ```
   How will customers find you and what will it cost?
   ```
   - Customer acquisition channels
   - Major cost categories
   - Cost structure vs. revenue model

4. **Unfair Advantage**:
   ```
   What do you have that can't be easily copied?
   ```
   - Unique resources or capabilities
   - Network effects
   - Proprietary assets or knowledge

**Complete Canvas Template**:
```markdown
# LEAN Canvas v1 - Study Group App

## 1. Problem
- College students struggle to find study partners for specific courses
- Study groups often lack structure and clear goals
- Difficulty coordinating schedules and locations

## 2. Customer Segments
- Undergraduate STEM students at 4-year universities
- Ages 18-22, tech-savvy, collaborative learners

## 3. Unique Value Proposition
"The only app that matches you with serious study partners for your specific courses"

## 4. Solution
- Course-specific study group matching
- Structured study session planning
- Progress tracking and accountability features

## 5. Channels
- Campus ambassador program
- Social media marketing (Instagram, TikTok)
- University partnership program

## 6. Revenue Streams
- Freemium model: Basic matching free, premium features $4.99/month
- University licensing for campus-wide deployment

## 7. Cost Structure
- App development and maintenance
- Customer acquisition costs
- Cloud infrastructure
- Campus ambassador compensation

## 8. Key Metrics
- Daily active users
- Study sessions completed
- Conversion to premium
- Net promoter score

## 9. Unfair Advantage
- First-mover advantage in structured study matching
- University partnership relationships
- Community network effects
```

## Validation Process

### Validation Experiment Design

**Purpose**: Test canvas assumptions with real customer feedback

**Types of Validation**:

1. **Problem Validation**:
   - Customer interviews about problems
   - Observation of current problem-solving attempts
   - Survey validation of problem frequency/urgency

2. **Solution Validation**:
   - Mockup/prototype testing
   - Feature prioritization with customers
   - Usability and value perception testing

3. **Business Model Validation**:
   - Pricing sensitivity analysis
   - Channel effectiveness testing
   - Revenue model validation

### Setting Up Customer Interviews

**Interview Framework**:

```markdown
# Customer Interview Script - Study Group App

## Pre-Interview Setup
- Target: 5-10 STEM students per week
- Duration: 15-20 minutes per interview
- Format: Video call or in-person
- Incentive: Coffee gift card

## Problem Discovery Questions
1. Tell me about the last time you studied for a challenging exam
2. How do you typically find study partners?
3. What frustrates you most about group studying?
4. How much time do you spend trying to organize study sessions?
5. What would make study groups more effective?

## Solution Validation Questions
6. [Show mockup] What's your first impression?
7. What would you change about this approach?
8. How does this compare to what you do now?
9. Would you use this if it existed today?
10. What would you pay for something like this?

## Validation Criteria
- Problem resonance: 8/10 interviewees confirm primary problem
- Solution interest: 6/10 would use the solution
- Payment willingness: 4/10 would pay for premium features
```

### Metrics and Evidence Collection

**Evidence Tracking System**:

```markdown
# Validation Evidence Log - Study Group App

## Problem Validation Results
- Interviews completed: 12/15 target
- Problem confirmation rate: 83% (10/12)
- Primary problem ranking: 9/12 ranked it #1
- Problem frequency: Daily (5), Weekly (4), Monthly (3)

## Key Insights
- Students struggle most with finding "serious" study partners
- Current solutions: Facebook groups, word-of-mouth, classmates
- Pain points: Unreliable partners, different commitment levels
- Willingness to try new solution: High (11/12)

## Solution Validation Results
- Mockup positive reaction: 9/12
- Feature priority: Matching (1), Scheduling (2), Progress tracking (3)
- Comparison to existing: "Much better than Facebook groups"
- Usage likelihood: 8/12 "definitely" or "probably"

## Business Model Validation
- Payment willingness: 5/12 for $4.99/month
- Preferred model: Freemium (8), Subscription (3), One-time (1)
- Price sensitivity: $2.99 (10/12), $4.99 (5/12), $9.99 (1/12)
```

## Research Integration

### Configuring Research Depth

**Light Mode (Default)**:
```bash
# Basic market validation
/command canvas-research --depth light --focus "customer-segments"
```
- Uses WebSearch for basic market information
- 30-60 minute time investment
- Sufficient for rapid iteration and early-stage validation

**Standard Mode**:
```bash
# Enhanced research with targeted deep-research
/command canvas-research --depth standard --segments "market-size,competitors"
```
- Combines WebSearch with targeted deep-research
- Focus on specific canvas segments
- 1-2 hour time investment
- Evidence-backed assumptions

**Deep Mode**:
```bash
# Comprehensive research integration
/command canvas-research --depth deep --comprehensive
```
- Full deep-research project creation
- Comprehensive market, competitive, and customer analysis
- Multi-day research integration
- Strategic decision support

### Research Integration Workflow

**Standard Mode Example**:

1. **Initiate Research**:
   ```
   I need comprehensive market research for my study group app targeting college students
   ```

2. **Framework Response**:
   - Creates research project in `99-research/deep-research/`
   - Delegates to deep-research agents
   - Configures evidence synthesis back to canvas

3. **Research Components**:
   - Market size analysis (TAM, SAM, SOM)
   - Competitive landscape mapping
   - Customer behavior analysis
   - Technology trend assessment
   - Regulatory/compliance considerations

4. **Integration Back to Canvas**:
   - Research findings automatically integrated
   - Canvas assumptions updated with evidence
   - Validation experiments refined based on insights
   - Risk assessments and mitigation strategies

### Evidence-Based Canvas Updates

**Research-Backed Canvas Refinement**:

```markdown
# LEAN Canvas v2 - Study Group App (Research-Backed)

## 1. Problem
- 73% of STEM students report difficulty finding study partners (Primary Research)
- Average 2.3 hours/week spent coordinating study sessions (Survey Data)
- 89% prefer structured vs. ad-hoc study sessions (Customer Interviews)

## 2. Customer Segments
- Primary: Undergraduate STEM students (TAM: 2.1M students)
- Geographic focus: Top 50 US universities (SAM: 400K students)
- Early adopters: Engineering students, ages 19-21 (SOM: 80K students)

## 3. Unique Value Proposition
"Course-specific study matching that saves 2+ hours per week"
(Updated based on quantified customer pain point)

## 4. Solution
- AI-powered course-specific matching (validated: 85% interest)
- Calendar integration for seamless scheduling (validated: 78% interest)
- Study session templates and goals (validated: 67% interest)

[Additional segments updated with research evidence...]
```

## Canvas Evolution

### Iteration Types

**1. Refinement Iterations**:
- Minor updates based on customer feedback
- Feature prioritization adjustments
- Pricing model tweaks
- Channel optimization

**2. Pivot Iterations**:
- Major direction changes
- Customer segment shifts
- Problem redefinition
- Business model changes

**3. Scale Iterations**:
- Market expansion
- Feature set expansion
- Revenue model enhancement
- Partnership integration

### Managing Canvas Versions

**Version Control System**:

```
02-canvas/
├── v1-initial-canvas.md         # First hypothesis
├── v2-validated-canvas.md       # Post-interview updates
├── v3-research-backed.md        # Deep research integration
├── v4-pivot-b2b.md             # Major pivot to B2B
└── current-canvas.md           # → Always links to latest
```

**Version Documentation Template**:

```markdown
# Canvas Evolution Log

## v1 → v2 (Problem Validation Updates)
**Date**: 2025-01-15
**Trigger**: Customer interview insights
**Changes**:
- Updated primary problem based on interview feedback
- Refined customer segment demographics
- Adjusted value proposition messaging

**Evidence**:
- 12 customer interviews completed
- 83% problem confirmation rate
- Key insight: "Serious study partners" most important

## v2 → v3 (Research Integration)
**Date**: 2025-01-22
**Trigger**: Market research completion
**Changes**:
- Added quantified market size data
- Competitive analysis integration
- Evidence-backed assumptions

**Evidence**:
- Deep research project completed
- Market size: TAM $2.1M, SAM $400K, SOM $80K
- 15 direct competitors identified
```

### Pivot Decision Framework

**Pivot Triggers**:
1. **Problem-Solution Fit Issues**: Customers don't resonate with problem
2. **Business Model Issues**: Revenue model not viable
3. **Market Size Issues**: Market too small or difficult to reach
4. **Competitive Issues**: Insurmountable competitive disadvantage

**Pivot Types & Examples**:

```markdown
# Pivot Analysis - Study Group App

## Pivot Type: Customer Segment Pivot
**Trigger**: Undergraduate engagement too low
**Analysis**:
- B2C model struggling with user acquisition
- Universities interested in licensing
- Higher education market willing to pay

**New Direction**: B2B university licensing model
**Impact**:
- Customer segment: University administrators
- Revenue model: Annual licensing fees
- Channels: Direct university sales

## Canvas Updates Required**:
- Problem: Universities struggle to improve student academic outcomes
- Customer: Academic success departments, deans
- Value Prop: "Increase student retention through peer learning"
- Revenue: $10K-$50K annual licenses per university
```

## Portfolio Management

### Multi-Canvas Projects

**Portfolio Structure**:
```
projects/lean-canvas/
├── study-group-app/              # B2C student app
├── university-licensing/         # B2B pivot
├── corporate-training/           # Adjacent market
└── tutoring-marketplace/        # Related opportunity
```

**Cross-Canvas Analysis**:
```bash
# Compare canvas versions within project
/command canvas-compare --versions "v1,v2,current" --insights

# Portfolio-level strategic analysis
/command canvas-compare --portfolio --strategic-insights

# Resource allocation guidance
/command canvas-compare --projects "app-1,app-2" --resource-allocation
```

**Portfolio Insights Example**:

```markdown
# Portfolio Analysis - Education Tech Canvases

## Strategic Insights
- B2B models show higher willingness-to-pay
- University market more accessible than direct student market
- Peer learning theme consistent across all canvases

## Resource Allocation Recommendations
1. **University Licensing** (60%): Highest revenue potential, clearest value prop
2. **Corporate Training** (25%): Adjacent market with proven revenue model
3. **Study Group App** (15%): Long-term consumer play, network effects

## Cross-Canvas Learning
- Customer acquisition: B2B partnerships more efficient
- Value proposition: Quantified outcomes resonate across segments
- Revenue models: Subscription/licensing preferred over freemium
```

## Common Scenarios

### Scenario 1: Rapid Ideation Session

**Context**: You have multiple business ideas and want to quickly evaluate them

**Approach**:
```bash
# Quick canvas creation for idea validation
/output-style lean-canvas
Help me create quick canvases for 3 business ideas: food delivery app, productivity tool, and fitness tracker
```

**Process**:
- Light research mode for all three
- Focus on problem-solution fit
- 30-minute canvas creation each
- Side-by-side comparison using canvas-compare

**Outcome**: Clear ranking of ideas based on problem resonance and market opportunity

### Scenario 2: Investor Presentation Preparation

**Context**: You need a research-backed business model for investor meetings

**Approach**:
```bash
# Deep research mode for comprehensive analysis
/output-style lean-canvas
Create investor-ready canvas for fintech app with comprehensive market research
```

**Process**:
- Deep research mode with full market analysis
- Evidence-backed assumptions throughout
- Competitive analysis and differentiation
- Financial model integration
- Risk assessment and mitigation

**Outcome**: Professional canvas with research backing suitable for investor presentations

### Scenario 3: Existing Business Model Optimization

**Context**: You have an existing business and want to optimize your model

**Approach**:
```bash
# Canvas iteration based on current business data
/command canvas-iterate --current-business --data-driven --optimization-focus
```

**Process**:
- Document current business model in canvas format
- Identify optimization opportunities through validation
- A/B test business model changes
- Iterate based on real business metrics

**Outcome**: Optimized business model with improved metrics and validated changes

### Scenario 4: Pivot Decision Making

**Context**: Current business model isn't working and you need to pivot

**Approach**:
```bash
# Systematic pivot analysis and execution
/command canvas-pivot --type "customer-segment" --evidence-based --comprehensive
```

**Process**:
- Analyze current canvas performance
- Identify pivot opportunities
- Create alternative canvas versions
- Validate new direction before full pivot

**Outcome**: Evidence-based pivot decision with new validated business model

## Troubleshooting

### Common Issues and Solutions

**Issue: "I don't know what problem to focus on"**

**Solution**:
```markdown
1. Start with problems you personally experience
2. Conduct 5-10 informal customer conversations
3. Look for problems people mention multiple times
4. Focus on problems people currently pay to solve (ineffectively)
5. Use the "hair-on-fire" test - urgent, frequent problems
```

**Issue: "My canvas has too many features/problems"**

**Solution**:
```markdown
1. Apply the "Rule of 3" - maximum 3 problems, 3 features
2. Rank by customer priority, not your preference
3. Save additional items in "future iterations" section
4. Focus on minimum viable solution first
5. Remember: you can always add, harder to remove
```

**Issue: "Customers say they like my idea but won't pay"**

**Solution**:
```markdown
1. Distinguish between "nice to have" and "must have"
2. Test actual purchase behavior, not stated intent
3. Look for problems customers currently spend money on
4. Consider freemium or usage-based pricing
5. May indicate need for customer segment pivot
```

**Issue: "I'm getting conflicting feedback from different customer segments"**

**Solution**:
```markdown
1. Choose one primary customer segment to focus on
2. Create separate canvases for significantly different segments
3. Validate each segment independently
4. Start with segment that has strongest problem resonance
5. Expand to other segments after initial validation
```

**Issue: "My research shows the market is too competitive"**

**Solution**:
```markdown
1. Competition validates market demand
2. Look for underserved segments or use cases
3. Identify specific differentiation opportunities
4. Consider adjacent markets with similar problems
5. May indicate need for solution or positioning pivot
```

### Getting Help

**Documentation Resources**:
- [Architecture Guide](ARCHITECTURE.md) - Technical system details
- [API Reference](API.md) - Complete command documentation
- [Integration Guide](INTEGRATION.md) - Deep-research patterns
- [Best Practices](BEST_PRACTICES.md) - Methodology optimization

**Community Support**:
- Framework discussions: [claude-projects/discussions](https://github.com/claude-projects/framework/discussions)
- Tag questions with: `lean-canvas`
- Integration questions: Tag with `lean-canvas + deep-research`

**Debug Mode**:
```bash
# Enable detailed logging for troubleshooting
/command canvas-debug --enable --verbose
```

This user guide provides comprehensive coverage of the lean-canvas domain workflows, from basic canvas creation to advanced portfolio management and troubleshooting.