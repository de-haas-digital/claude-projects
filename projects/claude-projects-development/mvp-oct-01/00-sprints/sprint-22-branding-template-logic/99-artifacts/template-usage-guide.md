# Template Usage Guide for Framework Slide Consultant

## Quick Start

### Using Templates in Your Request
Simply include the template reference in your request:
```
"Using {{T-BUSINESS-TEMPLATE}}, create a 5-slide presentation about digital transformation"
```

## Template Configuration Methods

### Method 1: Direct Request (Easiest)
Include template name in your presentation request:
- `"Using {{TEMPLATE_NAME}}, create a presentation about..."`
- `"Using T-BUSINESS-TEMPLATE, create slides about..."`
- `"Apply the KUKA-CORPORATE template to a presentation about..."`

### Method 2: Project Configuration
Create `.claude/templates.json` in your project:
```json
{
  "powerpoint": {
    "default": "T-BUSINESS-TEMPLATE",
    "templates": {
      "t-business": "/projects/templates/pptx/T-BUSINESS-TEMPLATE.md",
      "corporate": "/projects/templates/pptx/CORPORATE-TEMPLATE.md",
      "minimal": "/projects/templates/pptx/MINIMAL-TEMPLATE.md"
    }
  }
}
```

### Method 3: Template Directory
Place template files in `.claude/templates/` within your project:
```
project/
├── .claude/
│   └── templates/
│       ├── company-brand.md
│       └── executive-deck.md
└── reports/
    └── [presentations will appear here]
```

## Template File Structure

Templates must include these sections:

```markdown
# Template Name

## Visual Design Language
- Colors (primary, secondary, accent)
- Typography (fonts, sizes, weights)
- Layout specifications

## Slide Templates
- Title slide layout
- Content slide layout
- Chart slide specifications

## Implementation Code
- Python-pptx code snippets
- Color/font definitions
- Layout functions
```

## Available Templates

### T-BUSINESS-TEMPLATE
- **Style**: Deutsche Telekom branding
- **Colors**: Magenta primary (#E20074)
- **Use for**: Corporate presentations, client pitches

### CORPORATE-TEMPLATE
- **Style**: Professional business
- **Colors**: Blue/gray palette
- **Use for**: Internal reports, executive briefings

### MINIMAL-TEMPLATE
- **Style**: Clean and simple
- **Colors**: Black/white with accent
- **Use for**: Academic, research presentations

## Output Location

All presentations are automatically saved to `./reports/` with timestamp:
```
./reports/
├── presentation-digital-transformation-20241201-143022.pptx
├── presentation-quarterly-review-20241201-152045.pptx
└── generate_presentation.py
```

## Example Requests

### Basic Template Usage
```
"Using {{T-BUSINESS-TEMPLATE}}, create a 5-slide presentation about Q4 results with executive summary, revenue charts, key achievements, and next steps."
```

### Without Template (Default Styling)
```
"Create a presentation about market analysis with 4 main sections."
```

### Project with Default Template
If `.claude/templates.json` specifies a default, just request normally:
```
"Create a presentation about product roadmap."
(Will automatically use your project's default template)
```

## Template Benefits

1. **Brand Consistency**: Ensures all presentations follow corporate guidelines
2. **Time Savings**: No manual formatting needed
3. **Professional Output**: Pre-designed layouts and color schemes
4. **Project Flexibility**: Different templates for different projects
5. **Easy Switching**: Change templates without modifying content

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Template not found | Check file path in templates.json |
| Colors not applying | Verify template has color definitions |
| Default styling used | Ensure template name is spelled correctly |
| Reports folder missing | Agent will create it automatically |

## Best Practices

1. **Test templates first**: Run a simple presentation to verify styling
2. **Use project defaults**: Set default template in templates.json
3. **Organize templates**: Keep templates in standard location
4. **Version control**: Track template changes in git
5. **Document templates**: Include usage notes in template files