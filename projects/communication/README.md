# Communication Domain

A comprehensive framework for strategic communication management using Claude Code.

## Domain Architecture

The communication domain provides shared components and a structured template for creating multiple communication projects.

### Domain Structure
```
communication/
├── .claude/                    # Shared domain components
│   ├── agents/                # Communication specialists
│   ├── hooks/                 # Workflow automation
│   ├── output-styles/         # Communication workflows
│   └── commands/              # Domain commands
└── [YOUR-PROJECT]/            # Create any number of projects
    └── (see project structure below)
```

## Creating a New Project

1. Create your project directory:
```bash
mkdir projects/communication/my-campaign-2025
cd projects/communication/my-campaign-2025
```

2. Initialize the standard + domain-specific structure:
```bash
# Standard framework directories
mkdir -p {00-pm,00-sprints,01-architecture,02-operations,99-research}

# Communication domain-specific directories
mkdir -p {03-templates,04-campaigns,05-content-library,06-style-guides,07-analytics}
```

3. Use the communication output style for specialized workflows

## Project Structure

Each communication project extends the standard framework with domain-specific directories:

### Standard Framework Directories
- **00-pm/**: Project management and status tracking
- **00-sprints/**: Sprint-based development with activities
- **01-architecture/**: System design and architecture
- **02-operations/**: Operational procedures
- **99-research/**: Research and reference materials

### Communication Domain Extensions
- **03-templates/**: Reusable message templates and frameworks
- **04-campaigns/**: Campaign planning, execution, and tracking
- **05-content-library/**: Repository of approved content assets
- **06-style-guides/**: Brand voice, tone, and style guidelines
- **07-analytics/**: Performance metrics and optimization data

## Example Projects

### mvp-communication/
A reference implementation showing the complete structure and sprint-based development approach.

You can create unlimited projects within this domain, each with its own:
- Campaigns and messaging strategies
- Content libraries and templates
- Brand guidelines and analytics

## Domain Components

### Output Styles
- `communication`: Main communication workflow orchestrator
- `documentation-writer`: Specialized documentation creation

### Agents
- `communication-editorial-validator`: Content quality assurance
- `communication-message-optimizer`: Message effectiveness optimization
- `communication-readme-architect`: Documentation structure specialist
- `communication-research-integrator`: Research synthesis
- `communication-segment-analyzer`: Audience segmentation

### Commands
- `/generate-messaging`: Create strategic messages
- `/message-test`: Test message effectiveness
- `/optimize-content`: Optimize content performance
- `/segment-analyzer`: Analyze audience segments
- `/push-to-remotes`: Deploy to repositories

### Hooks
Pre/post execution hooks for quality gates and automation

## Integration

This domain integrates with:
- MCP servers for enhanced capabilities
- Claude API for content generation
- Sequential thinking for strategy development
- Obsidian for knowledge management

## Development

Each project maintains its own sprint cycles in `[PROJECT]/00-sprints/`.