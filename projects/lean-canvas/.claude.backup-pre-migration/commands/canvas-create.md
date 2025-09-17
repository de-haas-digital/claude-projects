---
name: canvas-create
description: Create new LEAN canvas project with optional research depth
agent: lean-canvas-creator
parameters:
  - project_name: string (required)
  - research_level: light|standard|deep (default: light)
usage: "/canvas-create [project-name] [--research-level=light|standard|deep]"
---

# Canvas Create Command

## Purpose
Initialize new LEAN canvas project with guided workflow and optional deep-research integration.

## Usage
```bash
/canvas-create startup-idea --research-level=light
/canvas-create saas-platform --research-level=standard
/canvas-create enterprise-solution --research-level=deep
```

## Parameters
- **project_name** (required): Name for the canvas project
- **research_level** (optional): Research depth configuration
  - `light`: Standard LEAN methodology (30-60 minutes)
  - `standard`: Enhanced with targeted research validation
  - `deep`: Comprehensive research-backed canvas development

## Workflow
1. Create project structure with canvas-specific phases
2. Initialize 9-segment canvas template
3. Guide initial hypothesis development
4. Set up validation framework with optional deep-research integration
5. Configure research depth based on user preference and context

## Project Structure Created
```
projects/lean-canvas/{project}/
├── 00-pm/                     # Project management
├── 01-hypothesis/             # Problem-solution hypotheses
├── 02-canvas/                 # Canvas iterations
├── 03-validation/             # Testing and feedback
├── 04-iteration/              # Refinements and pivots
└── 99-research/               # Customer research
    └── deep-research/         # Deep-research integration (if needed)
```

## Integration
- **Agent**: lean-canvas-creator handles the creation workflow
- **Research Integration**: Delegates to deep-research agents when research_level > light
- **Time Management**: Enforces 30-60 minute sessions for canvas work