# Communication Domain Configuration

**Domain**: communication
**Style**: communication
**Version**: 3.0
**Type**: domain
**Registry**: public

## Overview

The communication domain provides structured frameworks for creating and managing strategic communications, messaging, and content campaigns using Claude Code.

## Domain Structure

```
communication/
├── .claude/                    # Domain components
│   ├── agents/                # Communication specialists
│   ├── hooks/                 # Workflow automation
│   ├── output-styles/         # Communication workflows
│   └── commands/              # Domain commands
└── {{PROJECT}}/               # Specific project
    ├── 00-pm/                 # Project management
    ├── 00-sprints/            # Sprint execution (with activities if requiered)
    ├── 01-architecture/       # Communication architecture
    ├── 02-operations/         # Operational procedures
    ├── 03-templates/          # Message templates
    ├── 04-campaigns/          # Campaign management
    ├── 05-content-library/    # Content repository
    ├── 06-style-guides/       # Brand & style guides
    ├── 07-analytics/          # Performance analytics
    └── 99-research/           # Research assets
```

## Key Features

- Strategic messaging development with MCP-powered content generation
- Campaign planning and execution
- Content template management
- Brand consistency enforcement
- Analytics and optimization
- Deep MCP integration for enhanced capabilities

## Sprint History

- Sprint 29: Initial domain creation
- Sprint 31: MCP integration and comprehensive testing
- Sprint 32: Framework standardization and cleanup (current)