# Template Detection Mechanism Design

## Overview
Automatic discovery and utilization of PPTX templates from project 00-pm/ directories.

## Detection Logic

### 1. Template Discovery Pattern
```bash
# Primary search locations (in order)
1. {current_project}/00-pm/*.pptx
2. {current_project}/00-pm/templates/*.pptx
3. {domain}/00-pm/templates/*.pptx
4. Default template (framework provided)
```

### 2. Template Validation
- Check file existence using Read tool
- Verify .pptx extension
- Confirm file accessibility
- Store template path for API invocation

### 3. Template Priority Rules
```
IF project has template in 00-pm/
  USE project-specific template
ELSE IF domain has default template
  USE domain template
ELSE
  USE framework default
```

## Implementation Strategy

### Hook Integration
- `post-research-presentation-trigger.sh`: Detect research completion
- Template scanning logic embedded in hook
- Pass template path to slide consultant

### Command Support
- `/create-presentation`: Manual invocation with template auto-detection
- `--template` flag for override option
- Default behavior: auto-scan 00-pm/

## Technical Requirements

### File System Operations
```bash
# Template discovery function
find_template() {
  local project_dir="$1"
  
  # Check project 00-pm
  if ls "$project_dir/00-pm"/*.pptx 2>/dev/null | head -1; then
    return 0
  fi
  
  # Check project templates subdirectory
  if ls "$project_dir/00-pm/templates"/*.pptx 2>/dev/null | head -1; then
    return 0
  fi
  
  # Fall back to default
  echo "default"
}
```

### Integration Points
1. **Hook Layer**: Template discovery during workflow triggers
2. **Agent Layer**: Template path passed to framework-slide-consultant
3. **API Layer**: Template reference included in Claude API call
4. **Validation Layer**: Template existence verification

## Error Handling

### Scenarios
- Template not found: Fall back to default
- Multiple templates: Use most recently modified
- Invalid template: Log warning, use default
- Permission denied: Alert user, request fix

## Success Metrics
- Template detection rate > 95%
- Zero failed presentations due to template issues
- Automatic fallback success rate = 100%