# Template Configuration Design

## Overview
Enable projects to define PowerPoint templates for the framework-slide-consultant

## Configuration Methods

### 1. Project-Level Configuration
Create `.claude/templates.json` in any project directory:
```json
{
  "powerpoint": {
    "default": "/Users/stephan/GitHub/claude-projects/projects/templates/pptx/T-BUSINESS-TEMPLATE.md",
    "templates": {
      "t-business": "/Users/stephan/GitHub/claude-projects/projects/templates/pptx/T-BUSINESS-TEMPLATE.md",
      "corporate": "/Users/stephan/GitHub/claude-projects/projects/templates/pptx/CORPORATE-TEMPLATE.md"
    }
  }
}
```

### 2. Environment Variable
```bash
export CLAUDE_PPTX_TEMPLATE="/path/to/template.md"
```

### 3. Direct Request
User can specify in their request:
```
"Using T-BUSINESS-TEMPLATE, create a presentation..."
"Using template at /path/to/template.md, create..."
```

## Template Resolution Order
1. Explicit user request (highest priority)
2. Project `.claude/templates.json`
3. Environment variable
4. Default templates directory scan
5. No template (fallback to standard)

## Template Variable System

### Supported Variables
- `{{TEMPLATE}}` - Full template content or path
- `{{TEMPLATE_NAME}}` - Template identifier
- `{{TEMPLATE_COLORS}}` - Color scheme from template
- `{{TEMPLATE_FONTS}}` - Typography settings

### Variable Substitution in Consultant
The consultant will:
1. Detect template references in user request
2. Load template content from specified location
3. Extract styling parameters
4. Inject into Claude API call for script generation

## Implementation Flow

```mermaid
graph TD
    A[User Request] --> B{Contains Template?}
    B -->|Yes| C[Load Template]
    B -->|No| D[Check Project Config]
    D --> E{Config Exists?}
    E -->|Yes| C
    E -->|No| F[Use Default]
    C --> G[Extract Styling]
    G --> H[Inject into Claude API]
    H --> I[Generate Script]
    F --> I
```

## Template Structure Requirements

Templates must provide:
1. Color definitions (primary, secondary, charts)
2. Typography specifications (fonts, sizes, weights)
3. Slide layout templates
4. Implementation code snippets
5. Usage instructions

## Benefits
- Consistent branding across presentations
- Project-specific styling
- Template reusability
- Easy template switching
- No code modification needed