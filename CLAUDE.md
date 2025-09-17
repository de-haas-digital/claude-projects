# Claude Projects Framework

**Version**: 4.0
**Architecture**: Domain Distribution Model
**Configuration**: This file + domain-specific CLAUDE.md

## Core Architecture

The framework operates through five control points:

| Control Point | Location | Purpose |
|--------------|----------|---------|
| CLAUDE.md | Root & Domain | System configuration |
| Output Styles | .claude/output-styles/ | Domain workflows |
| Subagents | .claude/agents/ | Task specialization |
| Hooks | .claude/hooks/ | Methodology enforcement |
| Commands | .claude/commands/ | User automation |

Each control point serves a specific role in the framework's operation, with clear separation of concerns.

## Project Structure

All projects follow this universal pattern:

```
$HOME/GitHub/claude-projects/
├── .claude/                    # Master components (source of truth)
├── .message-bus/               # Cross-domain service requests
│   ├── requests/              # Incoming requests
│   ├── processing/            # Active processing
│   └── responses/             # Completed responses
├── ops/                        # Operational tooling (maintenance scripts)
├── projects/                   # Domain workspaces
│   └── {domain}/              # Domain directory
│       ├── .claude/           # Domain-specific components
│       └── {project}/         # Project work (deliverables created here)
│           ├── 00-pm/         # Project management (REQUIRED)
│           ├── 00-sprints/    # Sprint execution (REQUIRED)
│           └── 99-research/   # Research assets (OPTIONAL)
```

### Sprint Structure
```
00-sprints/sprint-{N}-{slug}/
├── .ceremony-state.json       # Workflow tracking (REQUIRED)
├── README.md                  # Goals & deliverables
├── 01-{phase}/                # Phase directories
└── 99-artifacts/              # Sprint outputs
```

## Context Capabilities

| Context | Detection | Capabilities | Restrictions |
|---------|-----------|--------------|--------------|
| **Framework** | No "development" in path | Use styles, create projects, execute commands | Cannot modify core files |
| **Development** | Has "development" in path | All framework operations plus core modifications | None |
| **Single-Project** | No projects/ directory | Project-specific work only | Cannot access other projects |

### Working Directory Rules
- Claude Code loads `.claude/` from current directory only
- Each domain has isolated `.claude/` configuration
- No parent directory traversal for `.claude/`
- Domain detection is automatic based on path

## Active Domains

| Domain | Output Style | Type | Registry | Purpose |
|--------|-------------|------|----------|---------|
| claude-projects-development | claude-projects-builder | framework | private | Framework development |
| deep-research | deep-research | user | public | AI-powered research |
| framework | - | framework | public | Universal operations |

### Domain Configuration
- Each domain has minimal CLAUDE.md (8-10 lines)
- State tracking in STATUS.md (not sent to Claude)
- Components distributed based on MANIFEST.md
- Automatic style loading by domain

## Quality Standards

### Required Standards
| Aspect | Standard |
|--------|----------|
| File Size | <500 lines |
| Naming | kebab-case |
| Directory Depth | Max 3 levels |
| Documentation | Markdown format |
| Structure | Phase-based |

### Critical Anti-Patterns
**Never:**
- Mix configuration with state
- Create project-specific CLAUDE.md files
- Skip required directories (00-pm/, 00-sprints/)
- Put workflow logic in Obsidian plugins
- Work outside project structure

**Always:**
- Keep logic in output-styles and subagents
- Maintain layer separation
- Follow universal project structure
- Create sprints in 00-sprints/ directory
- Use STATUS.md for state tracking

## Hook Guidelines

### Requirements
- Execute in <60 seconds
- Exit codes: 0=success, 2=block, other=warning
- Never block 99-research/ operations
- Must be idempotent
- Run in parallel when possible

### Sprint 18 Naming Convention
Hook names must follow semantic classification patterns:

| Classification | Pattern | Distribution | Purpose |
|----------------|---------|--------------|---------|
| **Universal** | `universal-*` | ALL domains | Core framework operations |
| **Development** | `claude-projects-development-*` | Dev domain only | Framework development workflow |
| **Domain** | `{domain}-*` | Specific domain | Domain-specific operations |
| **Legacy** | `framework-*` | DEPRECATED | Requires migration |

### Automatic Distribution
- **Universal hooks**: Deployed automatically to all domains via claude-terminal
- **Development hooks**: Only in claude-projects-development domain
- **Domain hooks**: Only in their specific domain
- **Registry**: Centralized in `.claude/hooks/registry.json`

### Cross-Domain Communication Patterns

#### Hook-to-Agent Bridge (Same Domain)
```
File Change → Hook → Signal File → Command Bridge → Agent
```
Hooks cannot directly invoke agents. Use signal files for async communication within domain.

#### Message Bus Architecture (Cross-Domain)
Service-oriented architecture for cross-domain communication:
```
Domain A → Request (.message-bus/requests/) → Monitor → Claude -p → Domain B Output Style
```

**How it works:**
1. **Request**: Domain A creates JSON request in `.message-bus/requests/`
2. **Monitor**: `post-service-request-monitor.sh` watches for requests
3. **Execution**: Spawns headless Claude Code: `claude -p --allowed-tools "..."`
4. **Processing**: Target domain's output style processes request with its agents
5. **Deliverables**: Created in `/projects/{target-domain}/{project}/`
6. **Response**: Metadata and references written to `.message-bus/responses/`

**Key Benefits:**
- No agent duplication between domains
- Each domain maintains its own specialized agents
- Asynchronous, background processing
- True service-oriented architecture

## Distribution Architecture

### Version 4.0 Model - Domain Distribution

**Master Repository**:
```
.claude/                        # Registry and distribution rules
├── README.md                   # Architecture documentation
├── hooks/MANIFEST.md           # Hook distribution rules
├── agents/MANIFEST.md          # Agent distribution rules
├── output-styles/MANIFEST.md   # Style distribution rules
└── commands/MANIFEST.md        # Command distribution rules
```

**Domain Repositories**: Components live in domain-specific directories
```
projects/{domain}/.claude/      # Actual component implementations
├── agents/                     # Domain-specific agents
├── hooks/                      # Domain-specific hooks
├── output-styles/              # Domain output-style
├── commands/                   # Domain commands
└── settings.json              # Domain configuration
```

**Key Change**: Master is now a registry/reference, not a component store. This improves performance and domain isolation.

## Quick Reference

### Essential Paths
| Path | Purpose |
|------|---------|
| `/projects/claude-projects-development/mvp-oct-01/` | Development |
| `/projects/deep-research/{project}/` | Research projects |
| `/projects/{domain}/{project}/` | Domain projects |

### File Naming Conventions
| Type | Pattern | Example |
|------|---------|---------|
| Sprints | sprint-{N}-{slug} | sprint-11-optimization |
| Hooks | {pre\|post\|stop}-{domain}-{purpose}.sh | pre-framework-validate.sh |
| Agents | {domain}-{function}.md | deep-research-validator.md |
| Styles | {domain}.md | claude-projects-builder.md |

### Required Components
| Component | Location | Purpose |
|-----------|----------|---------|
| 00-pm/ | Project root | Project management |
| 00-sprints/ | Project root | Sprint execution |
| .ceremony-state.json | Each sprint | Workflow tracking |
| README.md | Each sprint | Goals & deliverables |

## Dynamic Path Discovery

The framework uses dynamic path discovery, never hard-coding paths:

1. **Discover location**: `pwd` and `$HOME` detection
2. **Check context**: Repository markers and structure
3. **Adapt behavior**: Based on discovered context

**Never hard-code:**
- Absolute user paths (`/Users/username/`)
- Platform-specific paths
- Project locations

**Always use:**
- Relative paths or `$HOME`
- Dynamic detection
- Cross-platform compatibility

## Obsidian Integration

### Required Plugins
- **Terminal**: For Claude Code commands
- **Show Hidden Files**: To see `.claude/` directory

### Setup Location
See `.obsidian/PLUGIN-SETUP.md` for detailed configuration.

## Version History

| Version | Description | Key Changes |
|---------|-------------|-------------|
| 4.1 | Message Bus Architecture | Headless Claude Code execution |
| 4.0 | Optimized structure | 44% size reduction, STATUS.md separation |
| 3.1 | Domain distribution | Multi-domain support |
| 3.0 | Framework architecture | Five control points |
| 2.0 | Initial framework | Basic structure |

---

**Note**: Domain-specific state is tracked in domain CLAUDE.md files, not here.
**Configuration**: Distributed based on MANIFEST.md rules