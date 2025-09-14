# Claude Projects Framework - Output Styles

## Overview

Output styles are the primary mechanism for defining domain-specific workflows and behaviors in the Claude Projects Framework. They act as configuration files that tell Claude Code how to respond to user requests, enforce methodologies, and maintain consistency within specific domains.

## Architecture

### Conceptual Model

Output styles transform Claude Code's behavior:

```
Base Claude Code
       +
Output Style Configuration
       =
Domain-Specific Assistant
```

### Key Principles

- **Configuration over Code**: Workflow logic lives in markdown, not software
- **Domain Isolation**: Each style enforces its own boundaries
- **Methodology Enforcement**: Consistent workflows across teams
- **Version Control**: All configurations are tracked and versioned
- **Hot Swapping**: Switch styles instantly without restart

## Structure

### YAML Frontmatter

Every output style begins with metadata:

```yaml
---
name: domain-methodology
version: 1.0.0
type: output-style
domain: target-domain
requires: [optional-dependencies]
---
```

### Custom Style Instructions

The main content follows the frontmatter:

```markdown
# Custom Style Instructions

You are a [domain] specialist who [specific role description].

## Core Principles
[Domain-specific principles and values]

## Workflow
[Step-by-step methodology]

## Constraints
[What you must and must not do]

## Response Format
[How to structure responses]
```

## Available Output Styles

### claude-projects-builder

**Purpose**: Architecture builder specialist for creating domain-specific frameworks

**Domain**: Framework development and architecture

**Key Features**:
- 5-phase workflow (RESEARCH→THINK→DESIGN→PLAN→BUILD→VALIDATE)
- Parallel execution patterns
- Sprint management integration
- Ceremony enforcement (init, approval, close)
- Subagent orchestration

**Usage**:
```
/output-style claude-projects-builder
Create an architecture for financial modeling domain
```

**Workflow Phases**:
1. **Pre-Phase**: Project setup and sprint creation
2. **Phase 0**: RESEARCH - Domain analysis
3. **Phase 1**: THINK - Architecture planning
4. **Phase 2**: DESIGN - Component design
5. **Phase 3**: PLAN - Implementation planning
6. **Phase 4**: BUILD - Component creation
7. **Phase 5**: VALIDATE - Quality assurance

**Required Components**:
- Output-style file
- Project structure
- Specialist subagents
- Automation hooks
- Commands
- Documentation

### deep-research

**Purpose**: AI-powered research with comprehensive quality standards

**Domain**: Academic and professional research

**Key Features**:
- 4-phase iterative methodology
- Knowledge graph construction
- Citation management
- Fact-checking integration
- Sprint-based research cycles

**Usage**:
```
/output-style deep-research
Research the impact of AI on healthcare outcomes
```

**Workflow Phases**:
1. **Plan**: Question refinement and search strategy
2. **Search**: Parallel information gathering
3. **Validate**: Fact-checking and verification
4. **Iterate**: Knowledge synthesis and refinement

**Quality Standards**:
- Comprehensive mode by default
- Multi-source verification
- Academic citation standards
- Transparency documentation

**Project Structure**:
```
projects/deep-research/{PROJECT}/
├── 00-pm/              # Project management
├── 01-plan/           # Research planning
├── 02-search/         # Search results
├── 03-validate/       # Validation reports
├── 04-iterate/        # Iteration cycles
└── 99-research/       # Knowledge artifacts
    └── knowledge-graph/ # Obsidian vault
```

### documentation-writer

**Purpose**: Comprehensive documentation generation

**Domain**: Technical documentation

**Key Features**:
- Multiple documentation types
- Cross-reference management
- Version tracking
- API documentation
- User guide generation

**Usage**:
```
/output-style documentation-writer
Document the authentication system
```

**Documentation Types**:
- Architecture documentation
- API references
- User guides
- Integration guides
- Migration guides

## Creating Custom Output Styles

### Step 1: Define Domain and Methodology

Identify your domain's:
- Core principles
- Workflow phases
- Quality standards
- Deliverables
- Constraints

### Step 2: Create File Structure

```bash
# Create output-style file
touch .claude/output-styles/mydomain-methodology.md

# Add YAML frontmatter
cat > .claude/output-styles/mydomain-methodology.md << 'EOF'
---
name: mydomain-methodology
version: 1.0.0
type: output-style
domain: mydomain
---

# Custom Style Instructions

You are a mydomain specialist...
EOF
```

### Step 3: Define Workflow

Structure your methodology:

```markdown
## Workflow

### Phase 1: Analysis
- Understand requirements
- Identify constraints
- Define success criteria

### Phase 2: Implementation
- Create solution
- Apply best practices
- Maintain quality

### Phase 3: Validation
- Test thoroughly
- Verify requirements
- Document results
```

### Step 4: Add Behavioral Rules

Define what the style should enforce:

```markdown
## Behavioral Rules

### ALWAYS:
- ✅ Follow domain best practices
- ✅ Maintain consistent structure
- ✅ Document decisions
- ✅ Validate outputs

### NEVER:
- ❌ Skip validation steps
- ❌ Ignore domain boundaries
- ❌ Create without planning
- ❌ Mix methodologies
```

### Step 5: Specify Response Format

Define output structure:

```markdown
## Response Format

For analysis requests: Provide structured analysis with sections for context, findings, and recommendations.

For implementation requests: Include code, tests, and documentation.

For questions: Give direct, concise answers with examples.
```

## Advanced Features

### Subagent Integration

Output styles can orchestrate subagents:

```markdown
When validation is needed, I use:
/task validation-specialist "Validate current implementation"

For documentation, I use:
/task documentation-generator "Create user guide"
```

### Sprint Management

Builder-style integration with sprints:

```markdown
For architectural work:
1. Create sprint in projects/claude-projects-development/mvp/00-pm/05-sprints/
2. Set up ceremony states
3. Follow 5-phase workflow
```

### Parallel Execution

Define parallel patterns:

```markdown
## Parallel Execution Principle

When executing similar tasks:
- Send multiple Task calls in ONE message
- Never sequential for similar operations
- Examples: validations, tests, documentation
```

### Domain Boundary Enforcement

Detect and redirect domain mismatches:

```markdown
## Domain Detection

If working outside mydomain:
1. Detect mismatch from path/terminology
2. Alert user to domain boundary
3. Suggest correct output-style
```

## Configuration Patterns

### Environment Variables

Output styles can use environment context:

```markdown
Based on detected context:
- Development: Full capabilities
- Framework: User capabilities only
- Single-project: Project-focused
```

### State Management

Maintain state through files:

```markdown
State tracking:
- .ceremony-state.json for workflow state
- 00-pm/01-status.md for project status
- .validation-cache.json for results
```

### Tool Preferences

Specify tool usage patterns:

```markdown
## Tool Usage

Prefer:
- Task for complex searches
- Parallel Bash for multiple commands
- WebSearch for current information
```

## Testing Output Styles

### Manual Testing

```bash
# Switch to style
/output-style mydomain-methodology

# Test workflow
Help me implement a feature

# Verify behavior
Check that methodology is followed
```

### Validation Testing

```bash
# Use validation specialist
/task validation-specialist "Validate output-style at .claude/output-styles/mydomain-methodology.md"
```

### Integration Testing

Test with real projects:

1. Create test project structure
2. Switch to output-style
3. Execute typical workflows
4. Verify outputs match expectations

## Performance Optimization

### Response Time

- Keep instructions concise
- Avoid redundant rules
- Use clear decision trees
- Minimize context switching

### Context Management

- Reference only necessary components
- Use lazy loading patterns
- Clear context boundaries
- Efficient state tracking

## Troubleshooting

### Common Issues

#### Style Not Loading
- Verify file location (.claude/output-styles/)
- Check YAML frontmatter syntax
- Ensure markdown formatting
- Validate with specialist

#### Incorrect Behavior
- Review instruction clarity
- Check for conflicting rules
- Verify domain boundaries
- Test rule precedence

#### Performance Issues
- Simplify complex logic
- Reduce instruction size
- Optimize decision paths
- Profile execution time

### Debug Techniques

Add debug sections:

```markdown
## Debug Mode

When DEBUG=true:
- Show reasoning process
- Log decision points
- Display state changes
- Include timing information
```

## Best Practices

### Writing Instructions

#### DO:
- ✅ Be specific and clear
- ✅ Use consistent terminology
- ✅ Provide examples
- ✅ Define edge cases
- ✅ Include validation rules

#### DON'T:
- ❌ Use ambiguous language
- ❌ Create circular logic
- ❌ Mix domains
- ❌ Duplicate base behavior
- ❌ Override safety rules

### Organization

Structure instructions logically:

1. Role and purpose
2. Core principles
3. Workflow phases
4. Behavioral rules
5. Response formats
6. Integration points

### Maintenance

Keep styles maintainable:

- Version all changes
- Document modifications
- Test thoroughly
- Update dependencies
- Review regularly

## Integration with Framework

### With Hooks

Output styles work with hooks:

```markdown
Hooks enforce:
- Pre-validation before actions
- Post-processing after changes
- Quality gates at phases
```

### With Commands

Commands extend capabilities:

```markdown
Available commands:
- /command validate-structure
- /command generate-docs
- /command run-tests
```

### With Subagents

Orchestrate specialized agents:

```markdown
I delegate to specialists:
- validation-specialist for quality
- test-runner for testing
- documentation-generator for docs
```

## Migration Guide

### From Default Behavior

Moving from default Claude Code:

1. Identify current patterns
2. Document workflow
3. Create output-style
4. Test incrementally
5. Deploy to team

### Between Styles

Switching domains:

```bash
# Save current work
git commit -am "Save current state"

# Switch style
/output-style new-domain-style

# Verify context
Check project structure matches new domain
```

## Future Enhancements

### Planned Features
- Style composition/inheritance
- Dynamic style generation
- Visual style editor
- Performance analytics
- Style marketplace

### Community Contributions
- Submit styles via pull requests
- Include example projects
- Document use cases
- Provide test suites
- Maintain compatibility

---

*Claude Projects Framework - Output Styles v3.0*
*Last Updated: Sprint 57*