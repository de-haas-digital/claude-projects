# LEAN Canvas Hooks Design

## Hook Portfolio

### 1. pre-canvas-validate-structure.sh
**Event**: `pre-write` (before canvas file creation/modification)
**Purpose**: Ensure proper LEAN canvas methodology compliance
**Validation Rules**:
- Canvas contains all 9 required segments
- Problem section has maximum 3 problems
- Customer segments are clearly defined
- Hypothesis format compliance

**Exit Codes**:
- 0: Structure valid, proceed
- 2: Block operation, structure invalid
- 1: Warning, non-critical issues

### 2. post-canvas-trigger-validation.sh
**Event**: `post-write` (after canvas modifications)
**Purpose**: Auto-trigger validation workflow after canvas changes
**Actions**:
- Create validation task signal
- Update iteration tracking
- Generate validation checklist
- Notify of validation requirements

### 3. post-canvas-check-iteration.sh
**Event**: `post-write` (canvas updates)
**Purpose**: Monitor for iteration opportunities and pivot signals
**Monitoring**:
- Track canvas version changes
- Identify significant hypothesis changes
- Signal potential pivot opportunities
- Update iteration metrics

### 4. stop-canvas-quality-check.sh
**Event**: `stop` (session completion)
**Purpose**: Final canvas quality validation before session end
**Quality Gates**:
- All segments properly filled
- Hypothesis clarity assessment
- Validation status check
- Iteration completeness review

## Parallel Execution Strategy

**Group 1**: All 4 hooks created in parallel (single message with 4 Task calls)
- Calculation: (4 + 4) / 5 = 1.6 → 1 parallel group

## Hook-to-Agent Bridge Pattern

### Signal File System
```
Canvas Change → Hook → Signal File → Command Bridge → Agent
```

**Signal Files**:
- `.canvas-validation-needed` - Triggers validator agent
- `.iteration-opportunity` - Triggers iterator agent
- `.research-required` - Triggers researcher agent

## Implementation Requirements

### Performance Constraints
- Execute within 60-second timeout
- Lightweight validation checks only
- No direct agent invocation from hooks
- Idempotent operations

### Integration Points
- Canvas file monitoring (.md files in canvas directories)
- Methodology compliance checking
- Workflow state management
- Quality gate enforcement

## Methodology Enforcement

### LEAN Principles
- Rapid iteration support
- Hypothesis-driven validation
- Customer-centric focus
- Build-Measure-Learn cycle compliance

### Quality Standards
- Canvas completeness validation
- Methodology adherence checking
- Iteration tracking and metrics
- Continuous improvement signals