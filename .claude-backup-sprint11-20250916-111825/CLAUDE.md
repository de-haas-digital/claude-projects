# Claude Projects Framework

## 🧭 Context Auto-Detection

I (Claude Code) automatically detect my working context by examining:
- Repository structure and naming patterns
- Presence of development-specific directories
- Project organization (multi vs single)
- Git remote configuration

```bash
# Auto-detection logic I run:
if [[ $(pwd) == *"development"* ]] || [ -d "projects/claude-projects-development" ]; then
    CONTEXT="development"
elif [ ! -d "projects/" ] && [ -d "00-pm" ]; then
    CONTEXT="single-project"  
else
    CONTEXT="framework"
fi
```

## 🏗️ System Architecture

### Repository Structure
| Repository | Purpose | Visibility | Clone Command |
|------------|---------|------------|---------------|
| **claude-projects/framework** | Framework distribution | Public | `git clone [url] claude-projects` |
| **claude-projects/development** | Framework development | Private | `git clone [url] claude-projects-development` |
| **claude-projects/template** | Project starter | Template | Use GitHub template button |

### Development vs Distribution Model

**Master Repository**: The `claude-projects/.claude/` directory contains ALL components (the single source of truth).

**Domain Distribution**: Each domain receives only its specific components via automated distribution.

```
Master Repository:
$HOME/GitHub/claude-projects/
├── .claude/                            # MASTER: All components
│   ├── hooks/                          # ALL hooks (framework + domain-specific)
│   ├── agents/                         # ALL agents (all domains)
│   └── output-styles/                  # ALL styles (all domains)

Domain-Specific Distribution:
projects/
├── deep-research/
│   └── .claude/                        # DISTRIBUTED: Domain-specific only
│       ├── output-styles/              # deep-research.md + shared styles
│       ├── agents/                     # deep-research-*.md + universal agents
│       ├── hooks/                      # framework + research hooks
│       └── settings.json               # Domain-specific configuration
│
└── claude-projects-development/
    └── .claude/                        # DISTRIBUTED: Domain-specific only
        ├── output-styles/              # claude-projects-builder.md + shared
        ├── agents/                     # claude-projects-*.md + universal
        ├── hooks/                      # framework hooks
        └── settings.json               # Domain-specific configuration
```

### Universal Workspace Structure
```
$HOME/GitHub/
├── claude-projects/              # Primary framework repository
│   ├── .claude/                 # Master component library (source of truth)
│   └── projects/                # Domain workspaces
│       ├── deep-research/       # Research domain projects
│       │   └── .claude/         # Distributed domain components
│       └── claude-projects-development/  # Framework development
│           └── .claude/         # Distributed domain components
└── [your-projects]/              # Your custom projects
```

## 🎯 Domain Components and Distribution

### Domain Distribution Model

**Working Directory Detection**: Claude Code uses `.claude/` from current directory, not parent paths.

**Distribution**: Each domain has its own `.claude/` with only relevant components:
- Output-style matching domain name
- Agents with domain prefix + universal agents
- Framework hooks + domain-specific hooks
- Auto-generated settings.json

### Domain Purpose Clarification

**For Framework USERS (Public Distribution):**
- `framework` domain - Universal framework operations (validation, structure, boundaries)
- `research` domain - Deep-research workflows using the framework

**For Framework DEVELOPERS (Private Distribution):**
- `builder` domain - Building and developing the framework itself
- `prototype` domain - Internal prototyping and experimentation

**Key Insight**: Work in master `.claude/`, distribute to domains automatically

## 📚 Universal Principles

These apply regardless of context:

### Configuration Through Prompts
- Domain logic lives in output-styles, not code
- Clear separation: platform (Claude Code) vs domain (configurations)
- File-based collaboration for team synchronization

### Five Architectural Control Points

1. **Output Styles** (`.claude/output-styles/[style].md`)
   - Define domain-specific workflows
   - Replace traditional software instructions
   - Must include `# Custom Style Instructions`

2. **Subagents** (`.claude/agents/[agent].md`)
   - Encapsulate specialized task logic
   - Operate in isolated contexts
   - Cannot coordinate with other subagents

3. **CLAUDE.md** (this file)
   - System-wide configuration
   - Sent with every message
   - Defines behavioral rules

4. **Hooks** (`.claude/hooks/[hook].sh`)
   - Enforce methodology
   - Execute in <60 seconds
   - Exit codes: 0=success, 2=block

5. **Commands** (`.claude/commands/[command].md`)
   - User automation shortcuts
   - YAML frontmatter + implementation

### Directory Layer Standards

```
claude-projects/                # Repository root
├── CLAUDE.md                  # This file (system-wide configuration)
├── projects/                  # All domain workspaces
│   └── {DOMAIN}/             # Domain workspace (working directory)
│       ├── .claude/          # Domain configuration (what Claude Code reads)
│       │   ├── output-styles/  # Domain-specific styles
│       │   ├── agents/        # Domain agents + universal agents
│       │   ├── hooks/         # Framework + domain hooks
│       │   ├── commands/      # Available commands
│       │   └── settings.json  # Domain configuration
│       └── {PROJECT}/        # Project work
│           ├── 00-pm/        # Project management
│           ├── 00-sprints/   # Sprint execution
│           └── 99-research/  # Research assets
├── ops/                       # Operations layer
└── .obsidian/                # Presentation layer
```

### Obsidian Plugin Requirements

- **Terminal**: Required for Claude Code commands
- **Show Hidden Files**: Required for development (to see `.claude/` directory)
- Setup guide: `.obsidian/PLUGIN-SETUP.md`

### Universal Project Structure

ALL projects follow this pattern:

```
projects/{DOMAIN}/{PROJECT}/
├── 00-pm/                    # Project management (REQUIRED)
│   ├── 01-status.md         # Current status
│   ├── 02-charter.md        # Project charter
│   ├── 03-stakeholders.md   # Stakeholder map
│   └── 04-requirements.md   # Requirements
├── 00-sprints/              # Sprint execution (REQUIRED)
│   └── sprint-{N}-{slug}/   # Individual sprints
│       ├── README.md        # Sprint goals & deliverables
│       ├── .ceremony-state.json  # Workflow tracking (REQUIRED)
│       ├── 01-{step}/       # Sprint workflow steps
│       ├── 02-{step}/       # Based on sprint methodology
│       └── 99-artifacts/    # Sprint-specific outputs
├── 01-{PHASE}/              # Methodology phases (OPTIONAL)
├── 02-{PHASE}/              # Based on methodology needs
└── 99-research/             # Knowledge accumulation (OPTIONAL)
```

**Required Components:**
- `00-pm/` - Project management and coordination
- `00-sprints/` - Sprint-based execution (can be empty initially)
- `.ceremony-state.json` - REQUIRED in every sprint directory

**Optional Components:**
- `01-{PHASE}/` folders - When methodology delivers in phases
- `99-research/` - When continuous knowledge accumulation is needed

## 🔀 Context-Specific Capabilities

### Domain Context Detection

Claude Code loads `.claude/` from working directory only. Each domain has isolated components.

### When in Framework Context (Public Repository)

**I CAN:**
- ✅ Use existing output-styles
- ✅ Create domain projects
- ✅ Execute commands and hooks
- ✅ Read all documentation
- ✅ Create custom configurations

**I CANNOT:**
- ❌ Modify framework core files
- ❌ Create output-styles for distribution
- ❌ Access development sprints
- ❌ Use builder tools
- ❌ Modify this CLAUDE.md

### When in Development Context (Private Repository)

**I CAN do everything above, PLUS:**
- ✅ Modify framework core components
- ✅ Create/edit output-styles for distribution
- ✅ Manage development sprints
- ✅ Access builder tools in `/builder/`
- ✅ Update architecture decisions
- ✅ Run framework test suites
- ✅ Modify CLAUDE.md itself

**Development-specific paths:**
- `/projects/claude-projects-development/mvp/` - Main development project
- `/builder/` - Meta-architecture tools
- `/ops/` - Private operations

### When in Single-Project Context (Collaborative Project)

This is when you're working on a single collaborative project shared via GitHub.

**Project Structure at Root Level:**
```
repository-root/
├── 00-pm/           # Project management
├── 01-{phase}/      # First phase
├── 02-{phase}/      # Second phase  
├── 03-{phase}/      # Third phase
├── 99-research/     # Research
├── CLAUDE.md        # This file
└── README.md        # Project description
```

**I CAN:**
- ✅ Work on this specific project
- ✅ Follow the project's methodology
- ✅ Collaborate with team members
- ✅ Use project-specific configurations
- ✅ Manage project documentation

**I CANNOT:**
- ❌ Access other projects (there's only one)
- ❌ Modify framework core
- ❌ Create framework components
- ❌ Access development tools

**Key Differences:**
- No `projects/` directory - project is at root
- Focused on single project goals
- Simplified structure
- Team collaboration focused

## 🎯 Smart Behavioral Adaptations

Based on detected context, I automatically adjust:

### Command Availability
- **Framework**: User commands only
- **Development**: All commands including builder tools

### Error Messages
- **Framework**: "This requires development repository access"
- **Development**: Full error details with implementation suggestions

### File Permissions
- **Framework**: Modify projects/ and .claude/ only
- **Development**: Full filesystem access

### Documentation Focus
- **Framework**: User guides, examples, tutorials
- **Development**: Architecture decisions, internals, sprint docs


## 🔍 Dynamic Path Discovery

I never assume hard-coded paths. On each interaction:

1. **Discover location**: `pwd` and `echo $HOME`
2. **Check context**: Repository markers and structure
3. **Adapt behavior**: Based on discovered context

**Never hard-coded:**
- ❌ `/Users/username/` or `C:\Users\username\`
- ❌ Absolute paths to projects
- ❌ Platform-specific assumptions

**Always dynamic:**
- ✅ `$HOME/GitHub/` or relative paths
- ✅ Detected repository structure
- ✅ Cross-platform compatibility

## 📋 Known Domain Registry

### Active Domains

| Domain | Structure | Phases | Purpose |
|--------|-----------|---------|---------|
| **claude-projects-development** | `projects/claude-projects-development/mvp/` | 01-architecture, 02-operations | Framework development |
| **deep-research** | `projects/deep-research/{PROJECT}/` | 01-plan, 02-search, 03-validate, 04-iterate | AI-powered research |

### Output-Style Mapping

| Working in | Use Output-Style | Capabilities |
|------------|------------------|--------------|
| `projects/claude-projects-development/*` | `claude-projects-builder` | 5-phase architecture workflow |
| `projects/deep-research/*` | `deep-research` | Plan→Search→Validate→Iterate |

## ⚠️ Domain Boundary Enforcement

Output-styles enforce domain boundaries:

1. **Detection**: Check project paths and terminology
2. **Validation**: Ensure work matches domain
3. **Redirection**: Guide to correct output-style if mismatch

```
⚠️ Domain Mismatch Detected
Current style: [STYLE] 
Required for: [DOMAIN]
Run: /output-style [correct-style]
```

## 🔧 Quality Standards

- **Files**: Under 500 lines for performance
- **Naming**: Clear kebab-case conventions
- **Structure**: Maximum 3 directory levels
- **Format**: Markdown for documentation
- **Organization**: Phase-based methodology
- **Maintenance**: Edit existing files over creating new

## 📋 MANIFEST Maintenance

The framework uses MANIFEST files to define repository boundaries:

### Repository-Level MANIFEST
**Location**: `/MANIFEST.md`
**Purpose**: Overall content distribution strategy
**Update When**:
- Adding/removing domains
- Changing repository boundaries
- Major architectural changes

### Component-Level MANIFESTs
**Locations**:
- `.claude/hooks/MANIFEST.md` - Hook distribution
- `.claude/agents/MANIFEST.md` - Agent distribution (if needed)
- `.claude/output-styles/MANIFEST.md` - Style distribution (if needed)

**Purpose**: Detailed component distribution lists
**Update When**:
- Adding/removing components
- Changing component visibility (public/private)
- Sprint completions affecting distribution

### Distribution Rules
- **Public (Framework)**: Core functionality, examples, documentation
- **Private (Development)**: Methodologies, sprints, internal tools
- **Check Before Sync**: Always verify MANIFEST before repository sync
- **Version Tracking**: Update sprint number in MANIFEST when modified

## 🚫 Critical Anti-Patterns

**NEVER:**
- ❌ Put workflow logic in Obsidian plugins
- ❌ Mix deliverables with operations
- ❌ Create project-specific CLAUDE.md files
- ❌ Skip required directories (00-pm/, 00-sprints/)
- ❌ Work outside project structure

**ALWAYS:**
- ✅ Keep logic in output-styles and subagents
- ✅ Maintain layer separation
- ✅ Follow universal project structure
- ✅ Create sprints in 00-sprints/ directory
- ✅ Assign work to projects

## 🔗 Hook Guidelines

- Execute in under 60 seconds
- Never block research (99-research/)
- Exit codes: 0=success, 2=block, other=warning
- Run in parallel when possible
- Be idempotent

### Hook-to-Agent Cascade Pattern

Hooks cannot directly invoke Task/agents. Use the Command Bridge:

```
File Change → Hook → Signal File → Command Bridge → Agent
```

Example:
```bash
# In hook:
cat > /tmp/COMMAND_TRIGGER.json << EOF
{
  "command": "validate",
  "parameters": {"file": "$FILE_PATH"}
}
EOF
```

---

**Framework Version**: 3.1 - Domain Distribution Architecture
**Configuration**: Distributed domain-specific components
**Note**: Domain-specific state tracked in domain CLAUDE.md files