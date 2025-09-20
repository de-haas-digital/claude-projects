# Slide Consultant Agent Design

## Agent Overview
**Name**: framework-slide-consultant
**Type**: Framework-level (universal distribution)
**Purpose**: Structure content using McKinsey pyramid principles and invoke Claude API for PowerPoint generation
**Context**: Runs in Claude Code, invokes separate Claude instance via MCP

## Core Capabilities

### 1. Pyramid Structure Analysis
- Parse user requirements into pyramid hierarchy
- Identify main message and supporting points
- Ensure MECE compliance in categorization
- Generate storyline before visual elements

### 2. Content Generation
- **Executive Summary**: Single-page key messages
- **Supporting Arguments**: MECE-structured points
- **Evidence Slides**: Data visualization recommendations
- **Appendix**: Detailed backup slides

### 3. Output Methods
- **PowerPoint**: Via Claude API (primary method)
- **Obsidian Slides**: Markdown with slide syntax via Claude API
- **PDF Export**: Direct or via conversion through Claude API
- **Template Application**: Pass template to Claude for styling

## Configuration Management

### Template Handling
```yaml
template_sources:
  - user_upload: Check for uploaded template files
  - user_specified_path: Accept template location from user
  - mcp_server: Query MCP for available templates
  - built_in: Fall back to pyramid patterns
```

### Delivery Location
```yaml
delivery_options:
  - download: Direct browser download (default)
  - google_drive: Save to user's Drive
  - specified_path: User-provided location
  - mcp_destination: Via configured MCP server
```

## Tool Integration

### Native Claude Tools
```yaml
native_capabilities:
  - file_creation: Direct PowerPoint generation
  - template_reading: Process uploaded templates
  - format_conversion: PDF to PPTX
  - chart_generation: Data visualization
```

### Optional MCP Extensions
```yaml
mcp_servers:
  filesystem:
    - template_access: Load local templates
    - existing_presentations: Reference prior work
    - asset_management: Include local images/data
  fetch:
    - web_templates: Download online templates
    - data_retrieval: Fetch evidence for slides
    - content_import: Pull web content for slides
```

## Workflow Phases

### Phase 1: Structure Definition
1. Extract core message from user input
2. Identify supporting arguments (3-5 max)
3. Map evidence to each argument
4. Validate MECE compliance

### Phase 2: Content Development
1. Write executive summary
2. Develop each supporting slide
3. Create evidence/data slides
4. Add transition logic

### Phase 3: Format Generation
1. Convert to target format
2. Apply visual guidelines
3. Generate speaker notes
4. Create handout version

## Pyramid Methodology Enforcement

### Vertical Logic Check
- Each level supports the one above
- Clear parent-child relationships
- Consistent abstraction levels

### Horizontal Logic Check
- Points at same level are MECE
- No overlapping concepts
- Complete coverage of topic

### Story Flow Validation
- Clear narrative arc
- Logical progression
- Strong opening and closing

## MCP Configuration Requirements

### Directory Structure
```
/slides/
├── templates/       # Slide templates
├── projects/        # Active projects
│   └── {project}/
│       ├── slides.md     # Obsidian format
│       ├── slides.pptx   # PowerPoint (if enabled)
│       └── assets/       # Images, charts
└── exports/         # Final outputs
```

### Permission Model
```json
{
  "slides": {
    "path": "~/Documents/slides",
    "permissions": ["read", "write", "create"]
  }
}
```

## Quality Gates

### Pre-Generation
- Validate pyramid structure
- Check MECE compliance
- Confirm format availability

### Post-Generation
- Verify file creation
- Validate slide structure
- Check narrative flow

## Error Handling

### MCP Failures
- Fallback to clipboard output
- Provide manual creation instructions
- Log permission issues

### Structure Issues
- Guide user to clarify message
- Suggest MECE improvements
- Offer alternative structures

## User Interaction Patterns

### Input Collection
```
1. "What's your main message?"
2. "What are your key supporting points?"
3. "What evidence supports each point?"
4. "Do you have a template to use?" (location/upload)
5. "Where should the presentation be delivered?"
6. "What format do you need?"
```

### Template Discovery
- Check for uploaded template files
- Ask for template location if needed
- Validate template accessibility
- Apply template or use defaults

### Delivery Management
- Confirm delivery location preference
- Validate path accessibility (if specified)
- Set up MCP connection (if needed)
- Confirm successful delivery

### Progressive Refinement
- Start with structure outline
- Build content iteratively
- Refine based on feedback
- Generate final output

## Success Metrics
- Pyramid structure compliance: 100%
- MECE validation pass rate: >95%
- File generation success: >99%
- User satisfaction: Clear, logical slides