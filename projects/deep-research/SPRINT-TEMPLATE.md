# Deep-Research Sprint Template

## Sprint Structure: 04-sprints/{sprint-id}/

Each sprint folder MUST contain these deliverables:

### 1. executive-summary.md (2-3 pages)
**Required Sections:**
- **Research Questions**: Link to [01-plan/refined-questions.md](../01-plan/refined-questions.md)
  - Primary question (verbatim quote)
  - Dimensional sub-questions addressed
  - Source links to planning documents
- **Sprint Methodology**: Metrics and approach
- **Key Findings**: Top 3-5 discoveries with evidence
- **Recommendations**: Actionable next steps
- **Research Gaps**: What remains unanswered
- **Deliverables Location**: Links to all artifacts

### 2. synthesis.md (Full Research Report)
**Required Elements:**
- Comprehensive answer to research questions
- Dimensional analysis across all perspectives
- Validated claims with confidence scores
- Proper citations using [bibliography](../03-validate/citations/bibliography.md)
- Knowledge graph cross-references

### 3. README.md (Sprint Overview)
**Sprint Metadata:**
- Sprint ID and dates
- Research question(s)
- Status and metrics
- Key deliverables summary
- Next sprint opportunities

### 4. key-findings.json (Structured Data)
```json
{
  "sprint_id": "sprint-001",
  "research_questions": {
    "primary": "...",
    "source": "01-plan/refined-questions.md",
    "sub_questions": []
  },
  "findings": [],
  "recommendations": [],
  "gaps": []
}
```

### 5. next-gaps.md (Sprint Continuation)
- Identified knowledge gaps
- Proposed research questions for next sprint
- Priority ranking
- Resource requirements

## Directory Structure Example

```
04-sprints/
├── sprint-001/
│   ├── executive-summary.md  # Links to research questions
│   ├── synthesis.md          # Full report
│   ├── README.md             # Sprint overview
│   ├── key-findings.json     # Structured data
│   └── next-gaps.md          # Feed next sprint
├── sprint-002/
│   ├── executive-summary.md  # Links to sprint-002 questions
│   └── ...
```

## Critical Requirements

1. **Question Traceability**: Every sprint MUST link back to its originating research questions
2. **Progressive Building**: Each sprint builds on previous findings
3. **Citation Integrity**: All claims must reference validated sources
4. **Gap Documentation**: Explicitly identify what wasn't answered
5. **Stakeholder Focus**: Executive summary optimized for decision-makers

## Quality Checklist

- [ ] Research questions clearly linked and quoted
- [ ] Executive summary under 3 pages
- [ ] All findings have evidence links
- [ ] Recommendations are actionable
- [ ] Gaps documented for next sprint
- [ ] Knowledge graph references included
- [ ] Citations properly formatted
- [ ] Confidence scores provided