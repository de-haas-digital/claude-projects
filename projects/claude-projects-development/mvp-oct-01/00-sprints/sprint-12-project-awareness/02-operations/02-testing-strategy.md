# Testing Strategy for Project Awareness

## Overview

Comprehensive testing approach to ensure project awareness implementation is robust, performant, and user-friendly.

## Test Levels

### Level 1: Unit Tests

Test individual components in isolation.

```python
# Test: Project Detection
def test_project_detection():
    test_cases = [
        ("/projects/deep-research/", None),  # Domain root
        ("/projects/deep-research/kuka/", "kuka"),  # In project
        ("/projects/deep-research/kuka/01-plan/", "kuka"),  # Deep in project
        ("/home/user/", None),  # Outside projects
    ]

    for path, expected in test_cases:
        result = detect_project(path)
        assert result == expected, f"Failed for {path}"

# Test: Project Listing
def test_project_listing():
    # Setup test structure
    create_test_structure([
        "projects/deep-research/project1/00-pm/",
        "projects/deep-research/project2/00-sprints/",
        "projects/deep-research/not-a-project/",
    ])

    projects = list_projects("projects/deep-research/")
    assert len(projects) == 2
    assert "project1" in projects
    assert "project2" in projects
    assert "not-a-project" not in projects

# Test: Path Construction
def test_safe_path_construction():
    # Valid paths
    assert project_path("01-plan/doc.md") == "projects/domain/project/01-plan/doc.md"

    # Invalid paths (should raise)
    with pytest.raises(SecurityError):
        project_path("../../../etc/passwd")  # Path traversal

    with pytest.raises(ValueError):
        project_path("/absolute/path")  # Absolute path
```

### Level 2: Integration Tests

Test component interactions.

```python
# Test: Output-Style Activation
def test_output_style_activation():
    # Scenario: Multiple projects available
    setup_projects(["project1", "project2", "project3"])

    with mock_user_input("2"):  # Select project2
        activate_output_style("deep-research")

    assert get_project_context() == "project2"
    assert exists("projects/deep-research/project2/.session")

# Test: Workflow Integration
def test_research_workflow_with_context():
    create_project("test-research")
    set_project_context("test-research")

    # Execute workflow
    execute_research_workflow("sustainable energy")

    # Verify outputs in correct location
    assert exists("projects/deep-research/test-research/01-plan/research-plan.md")
    assert exists("projects/deep-research/test-research/02-search/results.json")

# Test: Subagent Communication
def test_subagent_receives_context():
    set_project_context("test-project")

    with capture_subagent_calls() as calls:
        Task(
            subagent_type="research-executor",
            prompt="Execute search"
        )

    assert "test-project" in calls[0].prompt
    assert "projects/deep-research/test-project" in calls[0].prompt
```

### Level 3: End-to-End Tests

Test complete user scenarios.

```python
# Test: New User Journey
def test_new_user_experience():
    # Start fresh - no projects
    clear_all_projects()

    # User activates output-style
    responses = simulate_user_session([
        "Start research on AI ethics",
        "yes",  # Create project?
        "ai-ethics",  # Project name
        "Create research plan for bias in AI"  # First task
    ])

    # Verify project created
    assert exists("projects/deep-research/ai-ethics/")
    assert exists("projects/deep-research/ai-ethics/00-pm/")
    assert exists("projects/deep-research/ai-ethics/01-plan/research-plan.md")

    # Verify user received appropriate prompts
    assert "No projects found" in responses[0]
    assert "Would you like to create" in responses[0]
    assert "Project created: ai-ethics" in responses[2]

# Test: Existing User Migration
def test_existing_user_upgrade():
    # Setup: User has old project structure
    create_legacy_project("old-research")

    # User continues work after upgrade
    responses = simulate_user_session([
        "Continue research"
    ])

    # Should detect and use existing project
    assert "Found project: old-research" in responses[0]
    assert get_project_context() == "old-research"

# Test: Multi-Project Management
def test_project_switching():
    create_projects(["project-a", "project-b", "project-c"])

    session = start_interactive_session()

    # Work in project-a
    session.send("Select project project-a")
    session.send("Create plan")
    assert exists("projects/deep-research/project-a/01-plan/")

    # Switch to project-b
    session.send("Switch to project-b")
    session.send("Create plan")
    assert exists("projects/deep-research/project-b/01-plan/")

    # Verify isolation
    assert not exists("projects/deep-research/project-b/01-plan/from-project-a.md")
```

## Test Scenarios

### Scenario Matrix

| Scenario | Projects | User Action | Expected Result |
|----------|----------|-------------|-----------------|
| Fresh Start | 0 | Any command | Prompt to create |
| Single Project | 1 | Any command | Auto-select with confirm |
| Multiple Projects | 3+ | Any command | Selection menu |
| In Project Dir | Any | Any command | Use current project |
| Corrupted Project | 1 broken | Any command | Offer repair |
| No Permission | 1 locked | Any command | Permission error |

### Edge Cases

```python
# Test: Very Long Project Names
def test_long_project_names():
    long_name = "a" * 255  # Max filesystem length
    create_project(long_name)
    set_project_context(long_name)
    # Should handle gracefully

# Test: Special Characters
def test_special_characters_in_names():
    test_names = [
        "project-with-dashes",
        "project_with_underscores",
        "project.with.dots",
        "project with spaces",  # Should be rejected
        "project/with/slashes",  # Should be rejected
    ]

    for name in test_names:
        if is_valid_project_name(name):
            create_project(name)
            assert exists(f"projects/domain/{name}/")

# Test: Concurrent Access
def test_concurrent_project_access():
    create_project("shared-project")

    # Simulate multiple sessions
    sessions = [start_session() for _ in range(5)]

    for session in sessions:
        session.execute("Write to project")

    # Verify no conflicts
    assert no_file_corruption()
    assert all_writes_successful()

# Test: Large Number of Projects
def test_many_projects_performance():
    # Create 100 projects
    for i in range(100):
        create_project(f"project-{i:03d}")

    start_time = time.time()
    projects = list_projects()
    list_time = time.time() - start_time

    assert len(projects) == 100
    assert list_time < 1.0  # Should be fast

# Test: Symlinks and Junction Points
def test_symlink_handling():
    create_project("real-project")
    create_symlink("linked-project", "real-project")

    projects = list_projects()
    # Should handle symlinks appropriately
    assert "real-project" in projects
```

## Performance Tests

### Benchmark Suite

```python
# Performance benchmarks
class ProjectAwarenessBenchmarks:

    def benchmark_detection(self):
        """Time to detect project context"""
        times = []
        for _ in range(100):
            start = time.perf_counter()
            detect_project()
            times.append(time.perf_counter() - start)

        assert statistics.mean(times) < 0.01  # <10ms average
        assert max(times) < 0.1  # <100ms worst case

    def benchmark_listing(self):
        """Time to list projects"""
        create_projects(50)  # Medium-sized domain

        start = time.perf_counter()
        projects = list_projects()
        duration = time.perf_counter() - start

        assert len(projects) == 50
        assert duration < 0.5  # <500ms for 50 projects

    def benchmark_selection_ui(self):
        """Time for user to make selection"""
        # Measure from prompt to selection
        # Should feel instant (<100ms render)
        pass

    def benchmark_context_switch(self):
        """Time to switch between projects"""
        create_projects(["a", "b"])

        start = time.perf_counter()
        switch_project("a")
        switch_project("b")
        duration = time.perf_counter() - start

        assert duration < 0.2  # <200ms per switch
```

### Load Tests

```python
# Stress testing
def load_test_concurrent_users():
    """Simulate many users working simultaneously"""

    def user_session(user_id):
        project = f"user-{user_id}-project"
        create_project(project)
        for i in range(10):
            write_file(f"{project}/file-{i}.md")
        return True

    # Run 50 concurrent users
    with concurrent.futures.ThreadPoolExecutor(max_workers=50) as executor:
        futures = [executor.submit(user_session, i) for i in range(50)]
        results = [f.result() for f in futures]

    assert all(results)  # All sessions completed
    assert count_projects() == 50
```

## Regression Tests

### Backward Compatibility

```python
# Ensure old workflows still work
def test_legacy_workflow_compatibility():
    # Setup legacy project structure
    create_legacy_structure()

    # Run old workflow
    with compatibility_mode():
        result = execute_legacy_workflow()

    assert result.success
    assert result.output_location == expected_legacy_location

# Test migration path
def test_gradual_migration():
    # Start with legacy
    create_legacy_project()

    # Enable project awareness
    enable_project_awareness()

    # Should provide migration prompt
    response = activate_output_style()
    assert "Would you like to upgrade" in response

    # Can continue without upgrading
    response = user_input("no")
    assert "Continuing in compatibility mode" in response
```

## User Acceptance Tests

### Usability Testing Script

```markdown
## Test Script for Manual Testing

### Setup
1. Clear all test projects
2. Reset to fresh state

### Test 1: First Time User
1. Launch Claude Code in deep-research domain
2. Try to start research
   - Expected: Prompted to create project
3. Create project with suggested name
   - Expected: Project created, confirmed
4. Execute research task
   - Expected: Files created in project

### Test 2: Returning User
1. Launch in domain with existing projects
   - Expected: Shows list of projects
2. Select project by number
   - Expected: Project selected, confirmed
3. Continue work
   - Expected: Work continues in selected project

### Test 3: Quick Switching
1. Start work in project A
2. Use command to switch to project B
   - Expected: Quick switch, confirmation
3. Verify isolation
   - Expected: No cross-contamination

### Test 4: Error Recovery
1. Corrupt a project structure
2. Try to use corrupted project
   - Expected: Error detected, repair offered
3. Accept repair
   - Expected: Structure fixed, work continues
```

## Test Automation

### CI/CD Pipeline

```yaml
# .github/workflows/project-awareness-tests.yml
name: Project Awareness Tests

on:
  push:
    paths:
      - '.claude/output-styles/**'
      - '.claude/utils/project-awareness/**'

jobs:
  unit-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Run unit tests
        run: pytest tests/unit/

  integration-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Run integration tests
        run: pytest tests/integration/

  performance-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Run benchmarks
        run: pytest tests/performance/ --benchmark

  e2e-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Run end-to-end tests
        run: pytest tests/e2e/ --verbose
```

### Test Coverage Requirements

```python
# Minimum coverage requirements
COVERAGE_REQUIREMENTS = {
    "project_detection": 95,
    "project_selection": 90,
    "path_construction": 100,  # Security critical
    "user_interaction": 85,
    "error_handling": 90,
    "overall": 90
}

def check_coverage():
    report = run_coverage_analysis()
    for module, required in COVERAGE_REQUIREMENTS.items():
        actual = report.get_coverage(module)
        assert actual >= required, f"{module} coverage {actual}% < {required}%"
```

## Test Data Management

### Test Fixtures

```python
# Reusable test data
@pytest.fixture
def empty_domain():
    """Domain with no projects"""
    return create_test_domain("test-domain")

@pytest.fixture
def single_project_domain():
    """Domain with one project"""
    domain = create_test_domain("test-domain")
    create_test_project(domain, "single-project")
    return domain

@pytest.fixture
def multi_project_domain():
    """Domain with multiple projects"""
    domain = create_test_domain("test-domain")
    for i in range(5):
        create_test_project(domain, f"project-{i}")
    return domain

@pytest.fixture
def corrupted_project():
    """Project with invalid structure"""
    project = create_test_project("broken")
    remove_directory(f"{project}/00-pm")  # Break it
    return project
```

## Monitoring and Metrics

### Runtime Metrics

```python
# Track performance in production
METRICS = {
    "detection_time": [],
    "selection_time": [],
    "switch_time": [],
    "error_rate": 0,
    "user_cancellations": 0
}

def track_metric(metric, value):
    if metric in METRICS:
        if isinstance(METRICS[metric], list):
            METRICS[metric].append(value)
        else:
            METRICS[metric] += value

def report_metrics():
    return {
        "avg_detection": statistics.mean(METRICS["detection_time"]),
        "avg_selection": statistics.mean(METRICS["selection_time"]),
        "error_rate": METRICS["error_rate"] / total_operations,
        "cancel_rate": METRICS["user_cancellations"] / total_prompts
    }
```

## Test Results Documentation

### Test Report Template

```markdown
## Project Awareness Test Report

**Date**: 2025-01-16
**Version**: 1.0.0
**Environment**: Development

### Summary
- Total Tests: 127
- Passed: 125
- Failed: 2
- Coverage: 92%

### Failed Tests
1. test_special_characters - Unicode handling issue
2. test_concurrent_access - Race condition detected

### Performance
- Detection: 8ms average
- Selection UI: 45ms render
- Project switch: 120ms

### Recommendations
1. Fix Unicode handling before release
2. Add mutex for concurrent access
3. Consider caching for better performance
```