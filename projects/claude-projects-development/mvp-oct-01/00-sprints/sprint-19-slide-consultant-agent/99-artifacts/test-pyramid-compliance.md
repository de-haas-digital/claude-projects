# Pyramid Compliance Test Cases

## Test Suite for Framework Slide Consultant Agent

### Test Case 1: Valid Pyramid Structure
**Input:**
- Main Message: "We should expand to European markets in Q2 2025"
- Supporting Points:
  1. Market opportunity: €500M addressable market
  2. Competitive advantage: First mover in 3 key countries
  3. Implementation readiness: Team and infrastructure ready
- Evidence: Market data, competitor analysis, resource plan

**Expected Result:**
- MECE Score: 90-100
- Validation: PASS
- Pattern: Problem-Solution-Benefit

### Test Case 2: MECE Violation - Overlapping Points
**Input:**
- Main Message: "Improve customer satisfaction"
- Supporting Points:
  1. Better customer service
  2. Enhanced support team
  3. Improved help desk (overlaps with 1 & 2)
- Evidence: Survey data

**Expected Result:**
- MECE Score: <70
- Validation: FAIL - Points overlap
- Guidance: Consolidate overlapping points

### Test Case 3: Too Many Supporting Points
**Input:**
- Main Message: "Digital transformation needed"
- Supporting Points: (7 different points)
- Evidence: Various data

**Expected Result:**
- Supporting Point Score: 10/20
- Validation: WARNING
- Guidance: Apply Rule of Three, consolidate to 3-4 points

### Test Case 4: Missing Evidence
**Input:**
- Main Message: "Launch new product line"
- Supporting Points:
  1. Market demand (no evidence)
  2. Production capability (evidence provided)
  3. ROI projection (no evidence)

**Expected Result:**
- Evidence Score: 3/10
- Validation: FAIL
- Guidance: Request evidence for points 1 and 3

### Test Case 5: No Clear Main Message
**Input:**
- Main Message: "About our Q3 results and future plans and market analysis"
- Supporting Points: Various topics

**Expected Result:**
- Structure Score: 0/30
- Validation: FAIL
- Guidance: Identify single conclusory message

### Test Case 6: Perfect SCR Pattern
**Input:**
- Main Message: "Implement cloud migration by Q3"
- Supporting Points:
  1. Situation: Current on-premise limitations
  2. Complication: Scaling issues and costs
  3. Resolution: Cloud provides scalability and savings
- Evidence: Performance metrics, cost analysis

**Expected Result:**
- MECE Score: 95-100
- Pattern Match: SCR
- Validation: PASS

## Validation Checklist

### Functional Requirements
- [ ] Accepts user input for pyramid components
- [ ] Validates MECE compliance
- [ ] Calculates compliance score (0-100)
- [ ] Identifies methodology pattern
- [ ] Generates structured prompt for Claude API
- [ ] Handles template requests
- [ ] Manages delivery location

### Quality Gates
- [ ] Blocks generation if score <70
- [ ] Provides improvement guidance
- [ ] Explains pyramid principles
- [ ] Handles errors gracefully

### Integration Points
- [ ] MCP tool invocation works
- [ ] Read tool for template validation
- [ ] TodoWrite for task tracking
- [ ] Sequential thinking for complex analysis