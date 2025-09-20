# Testing Strategy: Deep-Research Pattern Separation

## Test Objectives
Validate that direct and progressive research patterns work independently and correctly, with proper state management and knowledge accumulation.

## Test Categories

### 1. Agent Behavior Tests

#### Test 1.1: Question Refiner - Direct Mode
```yaml
test_name: "Question refiner produces sub-questions, not sprints"
input:
  question: "What are three sustainable innovations for KUKA?"

expected_output:
  type: "refined_questions"
  count: "5-10 sub-questions"
  format: "markdown list"
  no_sprints: true

validation:
  - Output < 50 lines (not 200+)
  - Contains searchable questions
  - No sprint planning present
  - Single sprint scope
```

#### Test 1.2: Program Architect - Progressive Mode
```yaml
test_name: "Program architect creates multi-sprint plan"
input:
  domain: "KUKA sustainability innovations"
  depth: "comprehensive"

expected_output:
  type: "research_program"
  sprints: "3-10"
  state_file: "00-pm/research-program.json"

validation:
  - Valid JSON structure
  - Sprint dependencies defined
  - Knowledge accumulation strategy present
  - Progressive deepening evident
```

### 2. State Management Tests

#### Test 2.1: Program State Creation
```bash
# Test: Initial program creation
1. Run program-architect for new domain
2. Verify research-program.json created
3. Validate JSON schema
4. Check all required fields present

Expected: Valid state file with complete program
```

#### Test 2.2: State Persistence
```bash
# Test: State survives across sessions
1. Create program with Sprint 1
2. Complete Sprint 1
3. Simulate new session
4. Load state and continue

Expected: Sprint 2 continues from Sprint 1 context
```

#### Test 2.3: State Recovery
```bash
# Test: Corrupted state handling
1. Create valid program
2. Corrupt research-program.json
3. Attempt to continue
4. Verify graceful recovery

Expected: Error message + recovery options
```

### 3. Sprint Continuity Tests

#### Test 3.1: Progressive Knowledge Building
```yaml
test_name: "Sprint 2 builds on Sprint 1"

setup:
  - Complete Sprint 1 (strategic foundation)
  - Generate 100+ knowledge nodes

execution:
  - Initiate Sprint 2 (technical landscape)

validation:
  - References Sprint 1 findings
  - No redundant searches
  - Knowledge graph expands (not replaces)
  - Confidence scores update
```

#### Test 3.2: Dependency Management
```yaml
test_name: "Sprint dependencies enforced"

scenario:
  - Try to execute Sprint 3 before Sprint 2

expected:
  - Dependency warning
  - Suggestion to complete Sprint 2 first
  - Option to override with justification
```

### 4. Mode Selection Tests

#### Test 4.1: Clean Start
```bash
# Test: No existing program
Input: New research question
Expected: Mode selection prompt appears
Options: [1] Direct [2] Progressive
```

#### Test 4.2: Existing Program Detection
```bash
# Test: Program in progress
Setup: Create program, complete Sprint 1
Input: New session start
Expected: "Continue Sprint 2?" prompt
```

#### Test 4.3: Mode Switching
```bash
# Test: Switch from progressive to direct
Setup: Progressive program in progress
Input: New urgent question
Expected: Option to pause progressive, do direct
```

### 5. Knowledge Accumulation Tests

#### Test 5.1: Knowledge Graph Growth
```yaml
metrics_to_track:
  - Node count per sprint
  - Edge relationships
  - Confidence scores
  - Citation network

validation:
  sprint_1_nodes: 100+
  sprint_2_nodes: 150+ (cumulative)
  no_orphan_nodes: true
  citation_integrity: true
```

#### Test 5.2: Deduplication
```yaml
test_name: "Duplicate knowledge handled"

scenario:
  - Sprint 1 finds fact X
  - Sprint 2 encounters fact X again

expected:
  - Fact X not duplicated
  - Confidence score increased
  - Source added to citations
```

### 6. Integration Tests

#### Test 6.1: Full Direct Research Flow
```bash
Duration: 2-4 hours
Steps:
1. Complex question input
2. Question refinement (5-10 sub-questions)
3. Search planning (15-20 searches)
4. Parallel execution
5. Validation
6. Synthesis

Success Criteria:
- Completes within timeline
- Answers original question
- No sprint planning occurs
```

#### Test 6.2: Full Progressive Research Flow
```bash
Duration: 3 days (simulated)
Steps:
1. Domain input
2. Program architecture (5 sprints)
3. Sprint 1 execution
4. Knowledge accumulation
5. Sprint 2 continuation
6. Progress tracking

Success Criteria:
- State maintained across sprints
- Knowledge accumulates properly
- Dependencies respected
- Progress trackable
```

### 7. Edge Case Tests

#### Test 7.1: Interrupted Research
```yaml
scenario: "User stops mid-sprint"
recovery:
  - State preserved
  - Can resume from checkpoint
  - Partial results accessible
```

#### Test 7.2: Conflicting Knowledge
```yaml
scenario: "Sprint 2 contradicts Sprint 1"
handling:
  - Conflict detected
  - Validation triggered
  - Confidence adjusted
  - User notified
```

#### Test 7.3: Scope Creep
```yaml
scenario: "Sprint exceeds boundaries"
enforcement:
  - Warning at 20 searches
  - Hard stop at 25
  - Out-of-scope noted for future
```

## Test Execution Plan

### Phase 1: Unit Tests (Day 1)
- Individual agent testing
- State file operations
- JSON schema validation

### Phase 2: Integration Tests (Day 2)
- Full workflow testing
- Multi-agent coordination
- State persistence

### Phase 3: System Tests (Day 3)
- End-to-end scenarios
- Edge case handling
- Performance validation

## Test Data

### Sample Inputs
```yaml
direct_questions:
  - "What are three innovations for KUKA?"
  - "How can KUKA improve sustainability?"
  - "What is KUKA's market position?"

progressive_domains:
  - "KUKA sustainability innovation landscape"
  - "Industrial automation future"
  - "Circular economy in robotics"
```

### Expected Outputs
- Direct: 2-4 hour completion
- Progressive: 3-10 sprint programs
- State files: Valid JSON
- Knowledge graphs: Connected nodes

## Success Criteria

### Functional
- [ ] Mode selection works correctly
- [ ] Direct research < 4 hours
- [ ] Progressive research maintains state
- [ ] Knowledge accumulates properly
- [ ] Sprint continuity functions

### Non-Functional
- [ ] Clear user experience
- [ ] Graceful error handling
- [ ] Performance acceptable
- [ ] Documentation complete

## Test Report Template
```markdown
# Test Report: [Test Name]
Date: [Date]
Tester: [Name]

## Test Setup
- Environment: [Details]
- Input: [Specifics]

## Execution
- Steps taken: [List]
- Observations: [Notes]

## Results
- Expected: [What should happen]
- Actual: [What happened]
- Pass/Fail: [Status]

## Issues
- Bugs found: [List]
- Improvements: [Suggestions]
```