# Claude Projects Framework - Subagents

## Overview

Subagents are specialized AI agents that handle focused tasks within the Claude Projects Framework. They operate in isolated contexts, providing domain expertise and task-specific capabilities while maintaining clear boundaries and predictable behavior.

## Architecture

### Execution Model

Subagents follow a stateless, isolated execution pattern:

```
Main Context
    ↓
Task Definition
    ↓
Subagent Launch (isolated)
    ↓
Task Execution
    ↓
Result Return
    ↓
Main Context Resume
```

### Key Characteristics

- **Isolated Execution**: Each subagent runs in its own context
- **Stateless Operation**: No memory between invocations
- **Single Response**: One message returned per invocation
- **No Coordination**: Cannot communicate with other agents
- **Focused Purpose**: Each handles specific task types

## Framework Subagents

### Core Infrastructure Agents

#### validation-specialist
**Purpose**: Validates architectures and components with stage-by-stage quality gates

**Capabilities**:
- 5-phase validation methodology
- Component integrity checks
- Framework compliance validation
- Recovery guidance generation

**Usage**:
```
/task validation-specialist "Validate the output-style at .claude/output-styles/deep-research.md"
```

**Validation Phases**:
1. Discovery - Component identification
2. Analysis - Structural validation
3. Planning - Test strategy
4. Execution - Running validations
5. Reporting - Results and remediation

#### subagent-builder
**Purpose**: Creates domain-specific Claude Code subagents using systematic methodology

**Capabilities**:
- 5-phase building process (RESEARCH→THINK→DESIGN→PLAN→BUILD→VALIDATE)
- Template generation
- Framework integration
- Official frontmatter format

**Usage**:
```
/task subagent-builder "Create a code-reviewer agent for Python projects"
```

**Output Location**: `.claude/agents/[agent-name].md`

#### claude-projects-hook-manager
**Purpose**: Creates and maintains methodology enforcement hooks

**Capabilities**:
- Hook classification (Framework/Domain/Builder)
- Script generation with Sprint 56 performance tiers
- MANIFEST.md maintenance
- settings.json registration

**Usage**:
```
/task claude-projects-hook-manager "Create a pre-hook for enforcing test coverage"
```

**Classifications**:
- **Framework**: 3-5s execution, universal operations
- **Domain**: 1-2s execution, domain-specific logic
- **Builder**: 10-30s execution, development tools

#### claude-projects-documentation-generator
**Purpose**: Creates comprehensive documentation for components

**Capabilities**:
- README generation
- API documentation
- User guides creation
- Integration documentation
- Cross-reference management

**Usage**:
```
/task claude-projects-documentation-generator "Generate API documentation for the validation hooks"
```

**Documentation Types**:
- Component READMEs
- API references
- User guides
- Integration guides
- Migration documentation

#### claude-projects-test-runner
**Purpose**: Executes comprehensive testing for components and workflows

**Capabilities**:
- End-to-end testing
- Component testing
- Performance testing
- Failure analysis
- Metrics reporting

**Usage**:
```
/task claude-projects-test-runner "Test the deep-research workflow end-to-end"
```

**Test Types**:
- Unit tests
- Integration tests
- End-to-end tests
- Performance benchmarks
- Regression tests

## Deep Research Domain Agents

### Research Planning and Refinement

#### deep-research-question-refiner
**Purpose**: Adaptive question refinement for research tasks

**Capabilities**:
- Input classification (question/file/topic)
- Progressive refinement sequences
- Sprint-appropriate scoping
- Quality optimization

**Usage**:
```
/task deep-research-question-refiner "Refine: How does quantum computing impact cryptography?"
```

#### deep-research-sprint-planner
**Purpose**: Adaptive sprint planning for research projects

**Capabilities**:
- Intelligent input classification
- Progressive question expansion
- Dependency analysis
- Sprint optimization

**Usage**:
```
/task deep-research-sprint-planner "Plan sprints for researching renewable energy storage"
```

**Deliverables**: Optimized sprint plans with dependency graphs

### Search and Execution

#### deep-research-planner
**Purpose**: Create multi-dimensional search strategies

**Capabilities**:
- Strategic query mapping
- Progressive search building
- Parallel task definition
- Sprint-aware optimization

**Usage**:
```
/task deep-research-planner "Create search strategy for AI ethics research"
```

**Output**: `01-plan/search-batch.json`

#### deep-research-executor
**Purpose**: Execute knowledge-aware web searches

**Capabilities**:
- Knowledge graph querying
- Redundancy avoidance
- Three-layer knowledge architecture
- Comprehensive result capture

**Usage**:
```
/task deep-research-executor "Execute search batch for sprint-1"
```

**Knowledge Layers**:
1. Permanent - Core validated knowledge
2. Working - Current sprint knowledge
3. Cache - Temporary search results

### Validation and Fact-Checking

#### deep-research-fact-checker
**Purpose**: Validate claims through cross-reference verification

**Capabilities**:
- Multi-source verification
- Semantic search
- Consensus analysis
- Confidence scoring

**Usage**:
```
/task deep-research-fact-checker "Verify claims from research iteration 1"
```

**Output**: `03-validate/fact-checks/`

#### deep-research-parallel-validator
**Purpose**: Execute parallel validation of claim batches

**Capabilities**:
- Batch processing (3-5 claims)
- Independent fact-checking
- Consensus resolution
- Dispute tracking

**Usage**:
```
/task deep-research-parallel-validator "Validate batch-1 claims with consensus"
```

### Knowledge Building and Synthesis

#### deep-research-knowledge-builder
**Purpose**: Sprint-aware incremental knowledge graph construction

**Capabilities**:
- Hierarchical organization
- Sprint tagging
- Cross-sprint backlinking
- Node existence checking

**Usage**:
```
/task deep-research-knowledge-builder "Build knowledge graph from sprint-2 results"
```

**Output**: `99-research/knowledge-graph/`

#### deep-research-citation-manager
**Purpose**: Sprint-aware citation management with deduplication

**Capabilities**:
- Metadata extraction
- Cross-sprint deduplication
- CSL-JSON standards
- Usage analytics

**Usage**:
```
/task deep-research-citation-manager "Manage citations for current sprint"
```

**Deliverables**:
- Master citations.json
- Sprint bibliographies
- Citation analytics

#### deep-research-synthesizer
**Purpose**: Generate comprehensive research syntheses

**Capabilities**:
- Knowledge graph analysis
- Theme identification
- Narrative synthesis
- Academic methodology

**Usage**:
```
/task deep-research-synthesizer "Synthesize findings for sprint-3"
```

**Output**: `04-sprints/{sprint_id}/`

## Creating Custom Subagents

### Using subagent-builder

The recommended approach for creating new agents:

```
/task subagent-builder "Create a database-migration agent for PostgreSQL"
```

### Manual Creation Structure

```yaml
---
name: domain-specific-agent
version: 1.0.0
type: agent
tools: [Read, Write, Grep, Glob, sequential-thinking]
---

# Agent Name

## Purpose
Clear description of what this agent does

## Capabilities
- Specific capability 1
- Specific capability 2
- Specific capability 3

## Methodology
Detailed workflow description

## Usage
Example invocation and expected results

## Deliverables
What the agent produces and where
```

## Agent Development Workflow

### Phase 1: Research
- Analyze domain requirements
- Study existing patterns
- Identify tool needs
- Define success criteria

### Phase 2: Think
- Plan agent architecture
- Design workflow stages
- Map dependencies
- Calculate resource needs

### Phase 3: Design
- Create agent structure
- Define parameters
- Specify outputs
- Document methodology

### Phase 4: Plan
- Break into implementation tasks
- Set validation criteria
- Define test cases
- Plan integration

### Phase 5: Build
- Implement agent logic
- Add error handling
- Include progress tracking
- Create documentation

### Phase 6: Validate
- Test functionality
- Verify outputs
- Check performance
- Validate integration

## Best Practices

### Agent Design

#### DO:
- ✅ Single, focused purpose
- ✅ Clear parameter definitions
- ✅ Comprehensive error handling
- ✅ Progress reporting
- ✅ Predictable outputs

#### DON'T:
- ❌ Multiple responsibilities
- ❌ Hidden dependencies
- ❌ State persistence
- ❌ Agent coordination
- ❌ Unbounded execution

### Parameter Design

```python
# Good: Clear, specific parameters
{
  "file_path": "/path/to/file",
  "validation_type": "structure",
  "strict_mode": true
}

# Bad: Vague, overloaded parameters
{
  "input": "validate this somehow",
  "options": "all"
}
```

### Error Handling

Agents should handle errors gracefully:

```
try:
    # Agent logic
except SpecificError as e:
    return {
        "status": "error",
        "error_type": "specific",
        "message": str(e),
        "recovery": "Suggested recovery action"
    }
```

## Performance Considerations

### Execution Time

- **Research agents**: 30-60 seconds typical
- **Validation agents**: 10-30 seconds typical
- **Builder agents**: 60-120 seconds typical
- **Simple task agents**: 5-10 seconds typical

### Resource Usage

- Minimize file I/O operations
- Batch processing when possible
- Early exit for invalid inputs
- Efficient search strategies

### Parallel Execution

When using multiple agents:

```
# Efficient: Parallel execution
/task agent1 "Task 1"
/task agent2 "Task 2"
/task agent3 "Task 3"

# All execute simultaneously
```

## Testing Subagents

### Manual Testing

```bash
# Direct invocation
/task validation-specialist "Test validation of .claude/agents/test-agent.md"

# With specific parameters
/task deep-research-planner "Create search plan for 'machine learning in healthcare'"
```

### Automated Testing

Create test suites in `ops/test/agents/`:

```python
# test_validation_specialist.py

def test_valid_component():
    result = invoke_agent(
        "validation-specialist",
        "Validate .claude/output-styles/test.md"
    )
    assert result["status"] == "pass"

def test_invalid_component():
    result = invoke_agent(
        "validation-specialist",
        "Validate /invalid/path.md"
    )
    assert result["status"] == "fail"
    assert "remediation" in result
```

## Troubleshooting

### Common Issues

#### Agent Not Found
- Verify agent file exists in `.claude/agents/`
- Check file naming convention
- Ensure proper YAML frontmatter

#### Execution Timeout
- Review agent complexity
- Optimize search/processing logic
- Consider breaking into smaller agents

#### Invalid Output
- Verify output format specifications
- Check tool availability
- Review error handling

### Debug Mode

Enable verbose output:

```yaml
---
name: agent-name
version: 1.0.0
type: agent
debug: true  # Enable debug output
---
```

## Integration Patterns

### With Output Styles

Output styles can invoke agents for specific tasks:

```markdown
When validation is needed, I'll use:
/task validation-specialist "Validate the current architecture"
```

### With Hooks

Hooks cannot directly invoke agents. Use signal files:

```bash
# In hook: Create signal
echo "validation_needed" > /tmp/AGENT_SIGNAL

# Command bridge detects and invokes agent
```

### With Commands

Commands can orchestrate multiple agents:

```markdown
# In command definition
Execute parallel validation:
1. /task validation-specialist "Validate structure"
2. /task test-runner "Run tests"
3. /task documentation-generator "Update docs"
```

## Future Enhancements

### Planned Features
- Agent composition capabilities
- Shared context mechanisms
- Performance profiling
- Visual agent designer
- Agent marketplace

### Community Contributions
- Submit agents via pull requests
- Include comprehensive tests
- Document use cases clearly
- Follow naming conventions
- Maintain single responsibility

---

*Claude Projects Framework - Subagents v3.0*
*Last Updated: Sprint 57*