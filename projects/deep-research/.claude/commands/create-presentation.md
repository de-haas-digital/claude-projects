---
name: create-presentation
description: Generate management presentation from research reports with auto-template detection
usage: create-presentation [options]
arguments:
  --template: Override template path (optional)
  --output: Custom output path (optional) 
  --sprint: Specific sprint to use (optional, defaults to latest)
context: research
---

# Create Research Presentation

Consolidates research reports into a management presentation using McKinsey pyramid principles.

## How It Works

1. **Auto-detects** your project context (must be in a research project)
2. **Finds template** in 00-pm/ directory (prioritizes .pptx files)
3. **Consolidates reports** from latest sprint's 05-reports/ directory
4. **Structures content** using McKinsey pyramid methodology
5. **Generates PowerPoint** using framework-slide-consultant agent
6. **Saves presentation** to 99-artifacts/management-presentation.pptx

## Usage Examples

### Basic Usage (Auto-detect everything)
```bash
/create-presentation
```

### With Custom Template
```bash
/create-presentation --template "custom-template.pptx"
```

### Specific Sprint
```bash
/create-presentation --sprint "sprint-01-strategy-and-sustainable-innovations"
```

## What Gets Consolidated

- **All reports** from 05-reports/*.md
- **Validated claims** from 03-validate/ (if available)
- **Citations** from 99-research/citations.json (if available)
- **Evidence** from research artifacts

## Template Priority

1. Custom template (if --template specified)
2. consolidation-template.pptx (in 00-pm/)
3. executive-template.pptx (in 00-pm/)
4. management-template.pptx (in 00-pm/)
5. Any .pptx file (in 00-pm/)
6. Framework default template

## Generated Presentation Structure

1. **Title Slide** - Project and sprint identification
2. **Executive Summary** - Main consolidated message
3. **Key Themes** - 3-4 major findings (MECE compliant)
4. **Supporting Evidence** - Data and citations
5. **Recommendations** - Consolidated action items
6. **Appendix** - Detailed research references

## Requirements

- Must be run from within a research project
- Project must have 00-pm/ and 00-sprints/ directories
- At least one sprint with reports in 05-reports/
- PowerPoint template available (or uses default)

## Error Messages

- `"Not in a research project directory"` - Run from project root
- `"No sprints with reports found"` - Need reports in 05-reports/
- `"Template not accessible"` - Check template file permissions
- `"MECE score too low"` - Content needs restructuring