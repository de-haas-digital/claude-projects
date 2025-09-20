# Repository Inventory

## Core Framework Repositories

### 1. claude-projects
- **Purpose**: Main framework installation and core components
- **Audience**: All users (end users, builders, contributors)
- **Key Components**:
  - `.claude/` framework directory
  - Installation scripts and validators
  - Core documentation (CLAUDE.md)
  - MCP server configurations
- **Status**: Production

### 2. claude-projects-builder
- **Purpose**: Advanced tools for framework builders and domain creators
- **Audience**: Framework builders and advanced users
- **Key Components**:
  - Domain creation tools
  - Agent development utilities
  - Hook builders
  - Output style generators
- **Status**: Builder preview

## Domain Repositories

### 3. claude-development
- **Purpose**: Software development domain
- **Audience**: Software developers
- **Key Features**:
  - Code generation and refactoring
  - Testing frameworks
  - CI/CD integration
  - Development workflows

### 4. claude-communication
- **Purpose**: Strategic communication and content creation
- **Audience**: Content creators, marketers, communicators
- **Key Features**:
  - Message template management
  - Campaign planning tools
  - Content optimization
  - Analytics integration

### 5. claude-neurodiversity
- **Purpose**: Neurodiversity support and accessibility
- **Audience**: Neurodiverse individuals and support teams
- **Key Features**:
  - Adaptive communication tools
  - Task management systems
  - Sensory accommodation features
  - Executive function support

## Supporting Repositories

### Configuration Repositories
- Project-specific configurations
- Integration settings
- Custom workflows

### Example Projects
- Reference implementations
- Best practice demonstrations
- Tutorial projects

## Repository Relationships

```mermaid
graph TD
    A[claude-projects] --> B[Domain Repos]
    A --> C[claude-projects-builder]
    B --> D[claude-development]
    B --> E[claude-communication]
    B --> F[claude-neurodiversity]
    C --> B
    G[Projects] --> B
    H[Configurations] --> A
```

## Documentation Requirements

Each repository needs:
1. Clear README with purpose and getting started
2. CLAUDE.md for Claude Code specific instructions
3. Installation or setup documentation
4. Usage examples
5. Contribution guidelines (if applicable)