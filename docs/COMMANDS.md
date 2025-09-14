# Claude Projects Framework - Commands

## Overview

Commands are user automation shortcuts that simplify complex operations and provide domain-specific functionality within the Claude Projects Framework. They enable quick access to common workflows, multi-step processes, and framework utilities through a simple `/command` syntax.

## Architecture

### Execution Model

Commands follow a declarative pattern:

```
User Input
    ↓
/command [name] [parameters]
    ↓
Command Resolution
    ↓
YAML Frontmatter Parsing
    ↓
Implementation Execution
    ↓
Result to User
```

### Command Structure

Each command file contains:

```yaml
---
name: command-name
version: 1.0.0
type: command
description: Brief description
parameters:
  - name: param1
    required: true
    description: Parameter description
---

# Implementation

[Markdown instructions for execution]
```

## Framework Commands

### Core Utilities

#### auto-switch
**Purpose**: Automatically switches output-style based on current directory

**Usage**:
```
/command auto-switch
```

**Behavior**:
- Detects current project domain
- Switches to appropriate output-style
- Confirms switch to user

#### smart-switch
**Purpose**: Intelligent context-aware style switching

**Usage**:
```
/command smart-switch [optional-style]
```

**Features**:
- Analyzes current work context
- Suggests best output-style
- Allows manual override
- Preserves work state

#### workspace-init
**Purpose**: Initializes Claude Projects workspace

**Usage**:
```
/command workspace-init
```

**Actions**:
- Creates directory structure
- Sets up configuration files
- Initializes git repository
- Configures Obsidian plugins

### Sprint Management

#### new-sprint
**Purpose**: Creates new development sprint

**Usage**:
```
/command new-sprint "sprint-58-feature-description"
```

**Creates**:
```
projects/claude-projects-development/mvp/00-pm/05-sprints/sprint-58-feature-description/
├── README.md           # Sprint goals
├── 00-planning/       # Planning documents
├── 01-implementation/ # Implementation files
├── 02-testing/       # Test results
├── 03-documentation/ # Sprint docs
└── .ceremony-state.json # State tracking
```

### Validation Commands

#### guardian-validate
**Purpose**: Comprehensive framework validation

**Usage**:
```
/command guardian-validate [component]
```

**Validates**:
- Project structure compliance
- Hook configurations
- Output-style definitions
- Subagent specifications
- Command definitions

**Output**: Validation report with pass/fail status

### Documentation Commands

#### docs-framework
**Purpose**: Access framework documentation

**Usage**:
```
/command docs-framework [topic]
```

**Topics**:
- architecture
- hooks
- agents
- output-styles
- commands

#### docs-development
**Purpose**: Access development documentation

**Usage**:
```
/command docs-development [topic]
```

**Topics**:
- sprints
- builder-tools
- contribution
- testing

#### docs-bridge
**Purpose**: Bridge between documentation systems

**Usage**:
```
/command docs-bridge generate
```

**Generates**:
- Cross-references
- Index files
- Navigation structures
- Search indices

## Deep Research Commands

### Research Workflow Commands

#### research-plan
**Location**: `.claude/commands/deep-research/research-plan.md`

**Purpose**: Creates comprehensive research plan

**Usage**:
```
/command research-plan "research question or topic"
```

**Workflow**:
1. Refines research questions
2. Creates search strategies
3. Defines validation criteria
4. Generates sprint plan

#### parallel-search
**Location**: `.claude/commands/deep-research/parallel-search.md`

**Purpose**: Executes parallel search operations

**Usage**:
```
/command parallel-search batch-1.json
```

**Features**:
- Concurrent search execution
- Knowledge graph integration
- Deduplication
- Result aggregation

#### fact-check
**Location**: `.claude/commands/deep-research/fact-check.md`

**Purpose**: Validates claims and findings

**Usage**:
```
/command fact-check claims.json
```

**Process**:
1. Extracts claims
2. Searches for verification
3. Analyzes consensus
4. Generates confidence scores

#### knowledge-expand
**Location**: `.claude/commands/deep-research/knowledge-expand.md`

**Purpose**: Expands knowledge graph

**Usage**:
```
/command knowledge-expand iteration-2
```

**Actions**:
- Identifies knowledge gaps
- Generates expansion queries
- Integrates new findings
- Updates knowledge graph

#### cite-manage
**Location**: `.claude/commands/deep-research/cite-manage.md`

**Purpose**: Manages research citations

**Usage**:
```
/command cite-manage [action] [parameters]
```

**Actions**:
- `add` - Add new citations
- `dedupe` - Remove duplicates
- `format` - Format bibliography
- `export` - Export citations

#### research-synthesize
**Location**: `.claude/commands/deep-research/research-synthesize.md`

**Purpose**: Synthesizes research findings

**Usage**:
```
/command research-synthesize sprint-3
```

**Generates**:
- Executive summary
- Comprehensive synthesis
- Key findings
- Recommendations

## Creating Custom Commands

### Command File Structure

Create in `.claude/commands/[name].md`:

```yaml
---
name: my-command
version: 1.0.0
type: command
description: What this command does
category: utility|workflow|validation|documentation
parameters:
  - name: target
    required: true
    type: string
    description: Target for operation
  - name: options
    required: false
    type: object
    description: Additional options
---

# Implementation

## Step 1: Validation
Check parameters and prerequisites

## Step 2: Execution
Perform the main operation

## Step 3: Reporting
Return results to user
```

### Parameter Types

Commands support various parameter types:

```yaml
parameters:
  - name: file_path
    type: string
    pattern: "^[A-Za-z0-9/_-]+\\.md$"

  - name: count
    type: number
    minimum: 1
    maximum: 100

  - name: enable
    type: boolean
    default: true

  - name: items
    type: array
    items:
      type: string

  - name: config
    type: object
    properties:
      key: string
      value: any
```

### Implementation Patterns

#### Simple Execution

```markdown
# Implementation

Execute directly:
```bash
ls -la {target}
```
```

#### Multi-Step Workflow

```markdown
# Implementation

## Phase 1: Setup
Create necessary directories and files

## Phase 2: Process
Execute main logic with parameters

## Phase 3: Cleanup
Remove temporary files and finalize
```

#### Agent Orchestration

```markdown
# Implementation

Delegate to specialists:

1. /task validation-specialist "Validate {target}"
2. /task test-runner "Test {target}"
3. /task documentation-generator "Document {target}"
```

## Command Categories

### Utility Commands
- File operations
- Directory management
- Search and replace
- Format conversion

### Workflow Commands
- Project initialization
- Sprint management
- Phase transitions
- Ceremony execution

### Validation Commands
- Structure validation
- Compliance checking
- Quality assurance
- Performance testing

### Documentation Commands
- Generate documentation
- Update references
- Create guides
- Export reports

## Advanced Features

### Conditional Execution

```markdown
# Implementation

Check context:
- If in development: Full execution
- If in framework: Limited execution
- If in project: Project-specific execution
```

### Parameter Validation

```markdown
# Implementation

Validate parameters:
```javascript
if (!parameters.target.match(/^sprint-\d+/)) {
  throw "Invalid sprint format";
}
```
```

### State Management

```markdown
# Implementation

Maintain state:
1. Read .command-state.json
2. Update with execution
3. Write back state
```

### Error Handling

```markdown
# Implementation

Handle errors gracefully:
- Invalid parameters: Show usage
- Missing files: Create or prompt
- Failed operations: Rollback and report
```

## Testing Commands

### Manual Testing

```bash
# Test command execution
/command my-command test-parameter

# Test with various inputs
/command my-command --help
/command my-command invalid-input
/command my-command valid-input
```

### Automated Testing

Create tests in `ops/test/commands/`:

```python
# test_my_command.py

def test_valid_execution():
    result = execute_command("my-command", "valid-param")
    assert result.success
    assert "expected output" in result.output

def test_invalid_parameter():
    result = execute_command("my-command", "")
    assert not result.success
    assert "parameter required" in result.error
```

## Performance Optimization

### Execution Speed
- Minimize file I/O
- Cache frequent operations
- Use parallel execution
- Early parameter validation

### Resource Usage
- Stream large files
- Clean up temporary files
- Limit memory usage
- Efficient searches

## Best Practices

### Command Design

#### DO:
- ✅ Single, clear purpose
- ✅ Descriptive names
- ✅ Comprehensive help
- ✅ Parameter validation
- ✅ Error messages

#### DON'T:
- ❌ Overload functionality
- ❌ Hidden side effects
- ❌ Ignore errors
- ❌ Skip validation
- ❌ Complex parameters

### Documentation

Every command should include:

1. **Purpose**: Clear description
2. **Usage**: Example invocations
3. **Parameters**: All options explained
4. **Output**: Expected results
5. **Errors**: Common issues

### Naming Conventions

Follow consistent patterns:

```
Domain-specific: domain-action
Workflow: workflow-phase
Utility: tool-operation
Validation: validate-target
Documentation: docs-type
```

## Integration

### With Output Styles

Output styles can use commands:

```markdown
For validation, I execute:
/command guardian-validate
```

### With Hooks

Hooks can trigger commands via signals:

```bash
# In hook: Signal command needed
echo "run:validate-structure" > /tmp/COMMAND_SIGNAL
```

### With Subagents

Commands can orchestrate agents:

```markdown
Execute validation suite:
/task validation-specialist "Check structure"
/command guardian-validate
```

## Troubleshooting

### Common Issues

#### Command Not Found
- Check file location (.claude/commands/)
- Verify YAML frontmatter
- Ensure proper naming

#### Parameter Errors
- Review parameter definitions
- Check required vs optional
- Validate parameter types

#### Execution Failures
- Check prerequisites
- Verify permissions
- Review error messages

### Debug Mode

Enable verbose output:

```yaml
---
name: my-command
debug: true
---
```

## Command Registry

### List Available Commands

```bash
# Show all commands
ls .claude/commands/

# Show domain commands
ls .claude/commands/deep-research/
```

### Command Help

```bash
# Get command help
/command my-command --help

# Show command definition
cat .claude/commands/my-command.md
```

## Future Enhancements

### Planned Features
- Interactive prompts
- Command chaining
- Conditional logic
- Progress indicators
- Command marketplace

### Community Contributions
- Submit via pull requests
- Include documentation
- Provide test cases
- Follow conventions
- Maintain compatibility

---

*Claude Projects Framework - Commands v3.0*
*Last Updated: Sprint 57*