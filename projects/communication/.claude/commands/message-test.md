# /message-test

## Description
Test messages for effectiveness against communication best practices

## Usage
```
/message-test [content or file-path]
```

## Test Suite Components

### Clarity Tests
- Readability score (Flesch-Kincaid)
- Jargon detection and density
- Sentence complexity analysis
- Active vs passive voice ratio

### Impact Tests
- Emotional resonance scoring
- Urgency creation assessment
- Value clarity measurement
- Call-to-action strength

### Technical Tests
- Fact checking against knowledge base
- Metric validation
- Link verification
- Claim substantiation

### Compliance Tests
- Anti-pattern detection
- Style guide adherence
- Accessibility validation
- Inclusive language check

## Workflow

### Step 1: Initial Assessment
```
Running message tests...
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Message length: 127 words
Target segment: SMBs (detected)
Message type: Product announcement
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 2: Test Results
```
Message Test Results:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
CLARITY          ████████░░ 80%
  Readability:   Grade 8 (good)
  Jargon:        2% (excellent)
  Active voice:  85% (strong)

IMPACT           ██████░░░░ 60%
  Emotional:     Moderate
  Urgency:       Low (!)
  Value:         Clear
  CTA:           Weak (!)

TECHNICAL        ██████████ 100%
  Facts:         All verified ✓
  Metrics:       Accurate ✓
  Links:         Working ✓

COMPLIANCE       █████████░ 90%
  Anti-patterns: None detected ✓
  Style guide:   95% adherent
  Accessibility: AA compliant ✓

━━━━━━━━━━━━━━━━━━━━━━━━━━━
OVERALL SCORE:   ████████░░ 82%
GRADE:           B+
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 3: Detailed Feedback
```
ISSUES DETECTED (3)
━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚠ Weak urgency
  Current: "Learn how we can help"
  Suggest: "See results in your next meeting"

⚠ Generic CTA
  Current: "Contact us"
  Suggest: "Book 30-min demo → [calendar]"

⚠ Missing social proof
  Suggest: Add "Join 200+ companies"
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 4: Improvement Suggestions
```
Quick Fixes (est. 2 min):
━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Add deadline: "Limited slots this week"
2. Strengthen CTA: "See live demo → [Book now]"
3. Add metric: "55% faster than alternatives"
4. Include testimonial: Brief quote
━━━━━━━━━━━━━━━━━━━━━━━━━━━

After fixes: 82% → 94% (A grade)
```

## Test Categories

### Readability Metrics
- Flesch Reading Ease: 60-70 optimal
- Grade Level: 8-10 for business
- Sentence Length: <20 words avg
- Syllables per word: <1.8 optimal

### Engagement Metrics
- Power words: 1-2 per paragraph
- Emotional triggers: Present
- Curiosity gaps: Created
- Value prominence: Above fold

### Conversion Metrics
- CTA clarity: Specific action
- Urgency indicators: Time/scarcity
- Social proof: Numbers/testimonials
- Risk reversal: Guarantees/trials

## Example Report

```
MESSAGE TEST COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━

Executive Summary:
Strong technical accuracy with room for
emotional impact improvement.

Top Strengths:
✓ Clear value proposition (87% failure → solution)
✓ Quantified benefits (10x capacity)
✓ Professional tone without jargon

Priority Improvements:
1. Urgency: Add time element (18% → 85%)
2. CTA: Be specific (45% → 90%)
3. Proof: Add testimonial (60% → 95%)

Benchmark Comparison:
Your message:     82% (B+)
Industry avg:     68% (C+)
Top performer:    91% (A)

Next Steps:
→ Apply suggested fixes (+12% score)
→ A/B test urgency variations
→ Add customer quote for credibility
━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## Integration
- Uses communication-editorial-validator
- Cross-checks with segment analyzer
- Validates against best practices
- Tracks historical performance

## Options
- `--quick`: Fast essential tests only
- `--deep`: Comprehensive analysis
- `--segment [name]`: Test against specific segment
- `--benchmark`: Compare to top performers
- `--fix`: Auto-apply improvements

## Success Metrics
- Test speed: <3 seconds
- Issue detection: >95% accuracy
- Fix effectiveness: >40% improvement
- False positive rate: <5%