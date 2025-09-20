# Deep Research Simplification Test Plan

## Test Strategy

We'll validate the changes through three test scenarios:

### Test 1: Direct Research Pattern
**Objective**: Verify simplified question refinement and single-sprint execution
**Test Case**: "What are the latest innovations in robotics sustainability?"
**Expected Behavior**:
- Question-refiner produces ONLY refined questions (no sprint planning)
- Sprint-planner creates structure with `05-reports/` and `99-research/`
- Knowledge-builder writes to sprint's `99-research/`
- Synthesizer creates reports in `05-reports/`
- Parent index gets updated

### Test 2: Progressive Research Pattern
**Objective**: Verify multi-sprint program creation
**Test Case**: Research program for comprehensive domain exploration
**Expected Behavior**:
- Sprint-planner designs multi-sprint program
- Each sprint gets proper structure
- Parent `99-research/index.md` links to sprint research
- Knowledge accumulates across sprints

### Test 3: Migration Test
**Objective**: Verify backward compatibility
**Test Case**: Apply new structure to existing KUKA project
**Expected Behavior**:
- Existing sprint continues working
- New directories added without breaking existing
- Parent index created successfully
- No data loss

## Test Execution

### Test 1: Direct Pattern Test

```bash
# Create test project
mkdir -p projects/deep-research/test-robotics-sustainability

# Simulate question refinement
echo "Test: What are the latest innovations in robotics sustainability?" > test-question.txt

# Expected outputs to verify:
- /01-plan/refined-questions.md (5-10 questions, NO sprint planning)
- /05-reports/ directory created
- /99-research/ directory created
- Parent index updated
```

### Test 2: Progressive Pattern Test

```bash
# Create test for multi-sprint
mkdir -p projects/deep-research/test-progressive-research

# Simulate progressive research request
echo "Build comprehensive understanding of quantum computing applications" > test-progressive.txt

# Expected outputs to verify:
- Multiple sprint directories created
- Each with 05-reports/ and 99-research/
- Parent index links all sprints
```

### Test 3: Migration Test

```bash
# Test on existing project
cd projects/deep-research/kuka-sustainability-innovations

# Add new structure
mkdir -p 00-sprints/sprint-01-*/05-reports
mkdir -p 00-sprints/sprint-01-*/99-research

# Create parent index
echo "# Research Index" > 99-research/index.md

# Verify:
- Existing files intact
- New directories created
- No errors or conflicts
```

## Success Criteria

### Functional Tests
- [ ] Question-refiner outputs ONLY questions (no planning)
- [ ] Sprint-planner creates all new directories
- [ ] Knowledge-builder detects context correctly
- [ ] Synthesizer writes to correct locations
- [ ] Parent index updates properly

### Integration Tests
- [ ] Direct pattern completes end-to-end
- [ ] Progressive pattern creates proper structure
- [ ] Migration preserves existing data

### Performance Tests
- [ ] Agents complete within timeout
- [ ] No circular dependencies
- [ ] File operations succeed

## Test Results

### Test 1: Direct Pattern
- **Status**: [PENDING]
- **Notes**:

### Test 2: Progressive Pattern
- **Status**: [PENDING]
- **Notes**:

### Test 3: Migration
- **Status**: [PENDING]
- **Notes**: