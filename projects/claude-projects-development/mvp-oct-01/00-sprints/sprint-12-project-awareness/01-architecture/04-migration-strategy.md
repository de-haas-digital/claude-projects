# Migration Strategy for Project Awareness

## Overview

Strategy for updating existing output-styles to include project awareness without breaking current functionality.

## Migration Phases

### Phase 1: Foundation (Week 1)
- Create shared utilities for project detection
- Implement core detection patterns
- Test with single output-style pilot
- Document patterns and helpers

### Phase 2: Critical Styles (Week 2)
- Update high-usage output-styles
  - `deep-research`
  - `claude-projects-builder`
  - `app-prototyping-rapid`
- Maintain backward compatibility
- Gather user feedback

### Phase 3: Full Rollout (Week 3)
- Update remaining output-styles
- Remove compatibility shims
- Standardize patterns
- Update documentation

## Backward Compatibility

### Compatibility Layer

```python
def get_working_directory():
    """Compatible directory resolution"""

    # New behavior: Project awareness
    if has_project_context():
        return get_project_directory()

    # Legacy behavior: Current directory
    else:
        return os.getcwd()
```

### Feature Detection

```python
def supports_project_awareness():
    """Check if output-style has new capabilities"""

    return hasattr(output_style, 'PROJECT_CONTEXT') and \
           callable(getattr(output_style, 'detect_project', None))
```

### Gradual Enhancement

```xml
<gradual_migration>
# Step 1: Add detection (non-breaking)
if detect_project():
    use_project_context()
else:
    use_legacy_behavior()

# Step 2: Add warnings (deprecation)
if not PROJECT_CONTEXT:
    warn("Project context recommended")
    use_legacy_behavior()

# Step 3: Require context (breaking)
if not PROJECT_CONTEXT:
    error("Project context required")
    prompt_project_selection()
</gradual_migration>
```

## Update Patterns

### Pattern 1: Minimal Change

Add project detection without changing core logic:

```python
# Before
def research_workflow():
    create_plan()
    execute_search()
    validate_results()

# After (minimal change)
def research_workflow():
    ensure_project_context()  # Added
    create_plan()
    execute_search()
    validate_results()
```

### Pattern 2: Full Integration

Integrate project awareness throughout:

```python
# After (full integration)
def research_workflow():
    project = select_project()

    with project_context(project):
        create_plan(project)
        execute_search(project)
        validate_results(project)
```

### Pattern 3: Hybrid Approach

Support both modes during transition:

```python
def research_workflow(project=None):
    # Auto-detect if not specified
    if not project:
        project = detect_or_prompt_project()

    # Proceed with project context
    if project:
        return new_workflow(project)
    else:
        return legacy_workflow()
```

## Testing Strategy

### Test Matrix

| Output-Style | Legacy Mode | Detection Mode | Full Mode |
|--------------|-------------|----------------|-----------|
| deep-research | ✓ Must Pass | ✓ Must Pass | ✓ Target |
| builder | ✓ Must Pass | ✓ Must Pass | ⚠️ Optional |
| app-prototyping | ✓ Must Pass | ✓ Must Pass | ✓ Target |

### Regression Tests

```python
def test_legacy_compatibility():
    """Ensure old workflows still function"""

    # Simulate legacy environment
    with legacy_mode():
        # Should work without project context
        result = run_workflow()
        assert result.success

def test_new_features():
    """Verify project awareness works"""

    # Simulate new environment
    with project_mode("test-project"):
        result = run_workflow()
        assert result.project == "test-project"
```

### Migration Validation

```python
def validate_migration(output_style):
    """Check if migration successful"""

    checks = [
        has_detection_capability,
        handles_no_project,
        handles_single_project,
        handles_multi_project,
        preserves_legacy_behavior
    ]

    for check in checks:
        assert check(output_style), f"Failed: {check.__name__}"
```

## Communication Plan

### User Notification

```markdown
## Output-Style Update: Project Awareness

Your output-style has been updated with project awareness capabilities.

### What's New:
- Automatic project detection
- Smart project selection
- Improved workflow organization

### What's Changed:
- You may be prompted to select a project
- File paths now include project context
- Better multi-project support

### Action Required:
- None (backward compatible)
- Optional: Review project structure

### Learn More:
- Run ':help project-awareness'
- See documentation: /docs/project-awareness.md
```

### Developer Guidelines

```markdown
## Updating Your Output-Style

### Required Changes:
1. Add project detection at entry point
2. Update file operations to use project paths
3. Pass context to subagents
4. Update todo items with project context

### Provided Utilities:
- `detect_project()` - Auto-detect current project
- `select_project()` - Interactive selection
- `ensure_project()` - Guard for operations
- `project_path()` - Safe path construction

### Examples:
See `deep-research` output-style for reference implementation
```

## Risk Mitigation

### Risk: Breaking Changes

**Mitigation:**
- Extensive testing before deployment
- Phased rollout with monitoring
- Quick rollback capability
- Compatibility mode flag

### Risk: User Confusion

**Mitigation:**
- Clear communication
- Intuitive prompts
- Helpful error messages
- Documentation and examples

### Risk: Performance Impact

**Mitigation:**
- Cache detection results
- Lazy loading of project info
- Optimize scanning algorithms
- Background detection when possible

## Rollback Plan

### Quick Disable

```python
# Global flag for emergency disable
ENABLE_PROJECT_AWARENESS = False

def check_feature():
    if not ENABLE_PROJECT_AWARENESS:
        return use_legacy()
```

### Version Control

```bash
# Tag versions before/after migration
git tag pre-project-awareness
git tag post-project-awareness-v1

# Quick rollback if needed
git checkout pre-project-awareness
```

### Feature Flag

```json
// .claude/settings.json
{
  "features": {
    "project_awareness": {
      "enabled": true,
      "fallback_mode": "legacy",
      "styles": ["deep-research", "builder"]
    }
  }
}
```

## Success Metrics

### Adoption Metrics
- % of output-styles updated
- % of users using project context
- Average time to project selection

### Quality Metrics
- Error rate before/after
- User satisfaction scores
- Support ticket volume

### Performance Metrics
- Detection time
- Operation latency
- Memory usage

## Timeline

### Week 0: Preparation
- [ ] Design review complete
- [ ] Test environment ready
- [ ] Utilities implemented
- [ ] Documentation drafted

### Week 1: Foundation
- [ ] Core patterns implemented
- [ ] Pilot output-style updated
- [ ] Initial testing complete
- [ ] Feedback collected

### Week 2: Critical Styles
- [ ] Top 3 styles updated
- [ ] Integration tests passing
- [ ] User communication sent
- [ ] Monitoring in place

### Week 3: Full Rollout
- [ ] All styles updated
- [ ] Documentation published
- [ ] Training complete
- [ ] Metrics tracking

### Week 4: Stabilization
- [ ] Issues resolved
- [ ] Performance optimized
- [ ] Lessons learned documented
- [ ] Next steps planned

## Post-Migration

### Cleanup Tasks
1. Remove compatibility shims
2. Delete legacy code paths
3. Update all documentation
4. Archive migration artifacts

### Enhancement Opportunities
1. Add project templates
2. Implement project search
3. Create project dashboards
4. Add project analytics

### Long-term Vision
- Projects as first-class citizens
- Cross-project workflows
- Project hierarchies
- Project sharing and collaboration