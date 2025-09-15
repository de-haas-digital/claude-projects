# Claude Code Agent System

This directory contains the **agent orchestration layer** for Claude Projects - the specialized AI agents and output styles that transform Claude Code into an intelligent development environment.

## Agent System Overview

Claude Code operates through specialized agents that orchestrate capabilities rather than writing custom code. Each agent is a domain expert that leverages MCP server integrations to accomplish complex tasks through intelligent coordination.

### Core Philosophy: Orchestration over Implementation

Instead of writing custom code for every problem, the agent system:
- **Orchestrates** existing capabilities through MCP servers
- **Specializes** in specific domains (architecture, building, quality, PM, knowledge)
- **Coordinates** through natural workflow delegation
- **Accumulates** knowledge and patterns for reuse

## Directory Structure

```
.claude/
├── README.md           # This file - agent system overview
├── agents/             # Specialized AI agent definitions
├── docs/               # Parallel agent documentation
└── output-styles/      # Communication pattern templates
```

### Agents Directory (`agents/`)
Contains specialized agent definitions, each focused on specific domains:
- **cpd-architect.md** - System architecture and design governance
- **cpd-builder.md** - Implementation automation and artifact creation
- **cpd-quality.md** - Testing, validation, and quality assurance
- **cpd-documenter.md** - Documentation consciousness and knowledge curation
- **pmo.md** - Project management and organizational structure
- **knowledge.md** - Cross-domain knowledge curation

### Documentation Directory (`docs/`)
Parallel documentation structure providing agent consciousness and operation guides:
- **README.md** - Agent documentation index and navigation
- **agents/[name].md** - Detailed documentation for each agent
- **output-styles/[name].md** - Documentation for each output style

### Output Styles Directory (`output-styles/`)
Communication pattern templates that modify Claude Code's behavior for specific workflows:
- **cpd-pm.md** - Product management workflow orchestration

## Agent Architecture Patterns

### Specialized Domain Agents
Each agent follows the pattern:
```
Agent Definition → Domain Expertise → MCP Integration → Knowledge Capture
```

### Agent-Documentation Parallelism
Every agent has parallel documentation:
```
.claude/agents/[name].md ↔ .claude/docs/agents/[name].md
```

This creates **documentation-as-consciousness** where agents can understand their own operation and evolution.

## Navigation

### For Agent Operations
- **Browse all agents**: [agents/](agents/)
- **Agent documentation**: [docs/](projects/claude-projects-development/mvp%20(depricated)/00-pm/05-sprints/sprint-48/02-implementation/template-docs/README.md)
- **Communication patterns**: [output-styles/](output-styles/)

### For System Understanding
- **System overview**: [../README.md](../README.md)
- **System documentation**: [../docs/](projects/claude-projects-development/mvp%20(depricated)/00-pm/05-sprints/sprint-48/02-implementation/template-docs/README.md)
- **Project work**: [../projects/](../projects/)

### For Development
- **System configuration**: [CLAUDE.md](../CLAUDE.md)
- **Development philosophy**: [../docs/PHILOSOPHY.md](../docs/PHILOSOPHY.md)
- **Workflow patterns**: [../docs/WORKFLOW-PATTERNS.md](../docs/WORKFLOW-PATTERNS.md)

## Agent Lifecycle

### Agent Creation
1. Define agent in `agents/[name].md`
2. Create parallel documentation in `docs/agents/[name].md`
3. Test through natural workflow integration
4. Document patterns and best practices

### Agent Evolution
1. Monitor agent performance and effectiveness
2. Enhance capabilities based on usage patterns
3. Update documentation to reflect new understanding
4. Extract reusable patterns for other agents

### Agent Integration
Agents work together through:
- **Natural delegation**: Workflow needs determine agent involvement
- **MCP coordination**: Shared access to GitHub, Obsidian, Context7, Perplexity
- **Knowledge sharing**: Common documentation and pattern libraries
- **Output style orchestration**: Structured communication patterns

## MCP Server Integration

All agents leverage these MCP servers:
- **GitHub**: Repository operations, PR management, issue tracking
- **Obsidian**: Knowledge graph operations, note linking, vault management
- **Perplexity**: Real-time research, industry best practices
- **Context7**: Technical documentation, code patterns, library reference
- **Sequential Thinking**: Complex analysis and multi-step reasoning

## Quality Standards

### Agent Quality Criteria
- **Single Responsibility**: Each agent has clear domain focus
- **MCP-First**: Leverage existing capabilities before custom solutions
- **Knowledge Integration**: All work contributes to searchable knowledge graphs
- **Natural Delegation**: Workflow-driven agent coordination
- **Documentation Consciousness**: Parallel documentation maintains system awareness

### Implementation Standards
- **File Conservation**: Edit existing files rather than creating new ones
- **Token Efficiency**: Concise, value-focused communication
- **Context Preservation**: Maintain workflow state across interactions
- **Pattern Reuse**: Leverage and enhance existing patterns
- **Quality Validation**: Built-in review and validation processes

## Getting Started

### Using Agents
```bash
# Architecture decisions
claude --agent cpd-architect "design the authentication system"

# Implementation automation
claude --agent cpd-builder "create the deployment pipeline"

# Quality assurance
claude --agent cpd-quality "add test coverage analysis"

# Documentation management
claude --agent cpd-documenter "organize system documentation"

# Project management
claude --output-style cpd-pm "plan the Q2 roadmap"
```

### Understanding Agents
1. Read agent definitions in [agents/](agents/)
2. Study agent documentation in [docs/agents/](docs/agents/)
3. Observe agents in action through natural workflows
4. Contribute to agent evolution through usage patterns

## Remember

This agent system transforms Claude Code from a tool that writes code into an **intelligent orchestration platform** that coordinates specialized capabilities. Each agent is both a domain expert and a system participant, working together to solve complex problems through intelligent coordination rather than custom implementation.

The goal is not just automation, but **accumulated intelligence** - each interaction makes the system smarter, more capable, and more aligned with your workflow needs.