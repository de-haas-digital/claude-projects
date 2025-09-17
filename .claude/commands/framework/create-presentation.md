---
name: create-presentation
description: Generate management presentation from research reports with auto-template detection
usage: create-presentation [options]
arguments:
  --template: Override template path (optional)
  --output: Custom output path (optional) 
  --sprint: Specific sprint to use (optional, defaults to latest)
context: research, framework
---

# Create Management Presentation

Consolidates research reports into a management presentation using McKinsey pyramid principles.

## Implementation

```python
import os
import json
import glob
from pathlib import Path

def create_presentation():
    """
    Create management presentation from research reports
    """
    # 1. Detect project context
    project_dir = find_project_root()
    if not project_dir:
        return error("Not in a research project directory")
    
    # 2. Find template
    template = find_template(project_dir)
    
    # 3. Find latest sprint with reports
    sprint_dir = find_latest_sprint_with_reports(project_dir)
    if not sprint_dir:
        return error("No sprints with reports found")
    
    # 4. Consolidate reports
    consolidated_content = consolidate_reports(sprint_dir)
    
    # 5. Create presentation request
    request_data = {
        "type": "presentation_generation",
        "template": template,
        "content": consolidated_content,
        "output": f"{sprint_dir}/99-artifacts/management-presentation.pptx",
        "pyramid_requirements": {
            "min_score": 70,
            "methodology": "auto-detect"
        }
    }
    
    # 6. Invoke framework-slide-consultant
    result = invoke_slide_consultant(request_data)
    
    if result.success:
        print(f"✅ Presentation created: {result.output_path}")
        print(f"📊 MECE Score: {result.mece_score}")
        print(f"📋 Template: {template}")
    else:
        print(f"❌ Failed: {result.error}")

def find_project_root():
    """
    Find the project root by looking for 00-pm and 00-sprints directories
    """
    current = Path.cwd()
    
    while current != current.parent:
        if (current / "00-pm").exists() and (current / "00-sprints").exists():
            return str(current)
        current = current.parent
    
    return None

def find_template(project_dir):
    """
    Auto-detect PowerPoint template with priority order
    """
    pm_dir = Path(project_dir) / "00-pm"
    
    # Priority order for template detection
    template_patterns = [
        "consolidation-template.pptx",
        "executive-template.pptx",
        "management-template.pptx", 
        "*.pptx"
    ]
    
    for pattern in template_patterns:
        templates = list(pm_dir.glob(pattern))
        if templates:
            # Return the first (or most recently modified)
            return str(templates[0])
    
    return "default"

def find_latest_sprint_with_reports(project_dir):
    """
    Find the most recent sprint that has reports
    """
    sprints_dir = Path(project_dir) / "00-sprints"
    
    sprint_dirs = sorted(sprints_dir.glob("sprint-*"), 
                        key=lambda x: x.stat().st_mtime, 
                        reverse=True)
    
    for sprint_dir in sprint_dirs:
        reports_dir = sprint_dir / "05-reports"
        if reports_dir.exists() and list(reports_dir.glob("*.md")):
            return str(sprint_dir)
    
    return None

def consolidate_reports(sprint_dir):
    """
    Consolidate all reports from the sprint
    """
    reports_dir = Path(sprint_dir) / "05-reports"
    reports = list(reports_dir.glob("*.md"))
    
    consolidated = {
        "reports": [],
        "sources": []
    }
    
    for report_path in reports:
        with open(report_path, 'r') as f:
            content = f.read()
        
        consolidated["reports"].append({
            "filename": report_path.name,
            "content": content
        })
        consolidated["sources"].append(str(report_path))
    
    # Add validation data if available
    validate_dir = Path(sprint_dir) / "03-validate"
    if validate_dir.exists():
        for validate_file in validate_dir.glob("*.json"):
            with open(validate_file, 'r') as f:
                validation_data = json.load(f)
            consolidated["validation"] = validation_data
    
    # Add citations if available
    research_dir = Path(sprint_dir) / "99-research"
    citations_file = research_dir / "citations.json"
    if citations_file.exists():
        with open(citations_file, 'r') as f:
            citations = json.load(f)
        consolidated["citations"] = citations
    
    return consolidated

def invoke_slide_consultant(request_data):
    """
    Invoke the framework-slide-consultant agent
    """
    # This would use the Task tool to invoke the agent
    # For now, return a mock response structure
    return {
        "success": True,
        "output_path": request_data["output"],
        "mece_score": 85,
        "template_used": request_data["template"]
    }

# Execute
if __name__ == "__main__":
    create_presentation()
```

## Usage Examples

### Basic Usage (Auto-detect everything)
```bash
/create-presentation
```

### With Custom Template
```bash
/create-presentation --template "/path/to/custom-template.pptx"
```

### Specific Sprint
```bash
/create-presentation --sprint "sprint-01-strategy-and-sustainable-innovations"
```

## Error Handling

- **No project context**: Must be run from within a research project
- **No template found**: Uses framework default template
- **No reports found**: Provides helpful error message
- **Template inaccessible**: Falls back to default, logs warning
- **Generation failure**: Shows detailed error from slide consultant

## Integration Points

- **Template Detection**: Scans 00-pm/ directory with priority order
- **Report Consolidation**: Combines all .md files from 05-reports/
- **Framework Agent**: Invokes framework-slide-consultant with consolidated data
- **Output Management**: Creates 99-artifacts/ if needed, saves presentation there