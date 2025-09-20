# Implementation Approach

## Core Concept
The Slide Consultant agent structures content using McKinsey pyramid principles, then leverages Claude's native PowerPoint creation capabilities (available since September 2025).

## Agent Workflow

### Step 1: Content Gathering
```python
def gather_content(user_input):
    """Extract and structure the user's content needs"""
    return {
        'main_message': extract_main_message(user_input),
        'supporting_points': identify_supporting_points(user_input),
        'evidence': collect_evidence(user_input),
        'template_request': check_for_template(user_input),
        'delivery_location': get_delivery_preference(user_input)
    }
```

### Step 2: Pyramid Structure Validation
```python
def validate_pyramid_structure(content):
    """Ensure content follows pyramid principles"""
    checks = {
        'single_top': has_one_main_message(content),
        'mece_points': are_points_mece(content),
        'evidence_mapped': all_points_have_evidence(content),
        'logical_flow': is_flow_logical(content)
    }
    return all(checks.values()), checks
```

### Step 3: Template Management (Optional)
```python
def handle_template(template_request):
    """Load template if provided"""
    if not template_request:
        return None

    if is_local_path(template_request):
        # Use Filesystem MCP to load template
        return mcp_filesystem.read_file(template_request)
    elif is_url(template_request):
        # Use Fetch MCP to download template
        return mcp_fetch.fetch(template_request)
    else:
        return None
```

### Step 4: Generate Claude Prompt
```python
def generate_powerpoint_prompt(structured_content, template=None):
    """Create prompt for Claude's native PowerPoint generation"""
    prompt = f"""
    Create a PowerPoint presentation with the following structure:

    MAIN MESSAGE:
    {structured_content['main_message']}

    SUPPORTING POINTS (MECE):
    {format_supporting_points(structured_content['supporting_points'])}

    EVIDENCE:
    {format_evidence(structured_content['evidence'])}

    REQUIREMENTS:
    - Follow McKinsey pyramid principle
    - One key message per slide
    - Include executive summary slide
    - Add supporting evidence slides
    - Create professional visualizations for data

    {"TEMPLATE: Use the provided template for styling" if template else ""}

    DELIVERY: {structured_content['delivery_location']}
    """
    return prompt
```

### Step 5: Invoke Claude via MCP
```python
def create_presentation(prompt, template=None):
    """Use Claude API MCP to create presentation"""
    # Use the Claude API MCP Server
    response = mcp_claude_api.invoke({
        "conversation_id": "slide-creation",
        "system_prompt": "You are an expert at creating PowerPoint presentations using the pyramid principle",
        "message": prompt
    })

    # Claude API instance will:
    # 1. Parse the structured prompt
    # 2. Generate PowerPoint slides
    # 3. Apply template if provided
    # 4. Create charts/visualizations
    # 5. Save to specified location
    return response
```

## Example Interaction

```yaml
User: "I need a presentation about our Q3 results showing 20% growth"

Agent:
  1. Extracts: Main message = "Q3 delivered 20% growth"
  2. Identifies: Supporting points (revenue, margins, market share)
  3. Validates: MECE structure
  4. Asks: "Do you have a template to use?"
  5. Asks: "Where should I save the presentation?"
  6. Generates: Structured prompt for Claude
  7. Result: Claude creates PowerPoint natively

Output: Professional PowerPoint following pyramid principles
```

## Key Advantages

### What the Agent Provides:
1. **Structure Enforcement**: Ensures pyramid principle compliance
2. **MECE Validation**: Prevents overlapping or missing arguments
3. **Content Organization**: Arranges information hierarchically
4. **Quality Control**: Validates logical flow and completeness
5. **Template Integration**: Manages template access if needed

### What Claude Provides:
1. **File Creation**: Native PowerPoint generation
2. **Visual Design**: Professional slide layouts
3. **Chart Generation**: Data visualizations
4. **Format Support**: PPTX, PDF, Obsidian
5. **Delivery**: Download or cloud save

## MCP Servers Used
We leverage existing MCP servers, no custom development needed:
- **Claude API MCP Server** (required): Invoke Claude via API
- **Filesystem MCP** (optional): Load local templates
- **Fetch MCP** (optional): Download web templates

## Success Metrics
- Pyramid structure compliance: 100%
- MECE validation: >95% accuracy
- User satisfaction: Clear, logical presentations
- File generation: Leverages Claude's proven capabilities