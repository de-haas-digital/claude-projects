# Hooks Distribution MANIFEST

## Purpose

This MANIFEST defines the **distribution rules** for hooks across domains and repositories, implementing the Sprint 18 naming convention architecture.

## Sprint 18 Naming Convention Model

**Development (Local)**: All hooks live in `~/GitHub/claude-projects/.claude/hooks/` for convenience.

**Distribution (Automatic)**: Hooks are automatically distributed to domains based on classification:

## Hook Classification & Distribution Rules

### New Naming Convention (Sprint 18)

All hooks follow these semantic patterns:

#### Universal Hooks: `universal-*`
- **Purpose**: Core framework operations required by ALL domains
- **Distribution**: Deploy to every domain automatically
- **Registry**: Managed centrally in `.claude/hooks/registry.json`
- **Source**: claude-projects-development domain

#### Development Hooks: `claude-projects-development-*`
- **Purpose**: Framework development workflow operations
- **Distribution**: Deploy ONLY to claude-projects-development domain
- **Registry**: Private to development domain
- **Source**: claude-projects-development domain

#### Domain-Specific Hooks: `{domain}-*`
- **Purpose**: Domain-specific operations (lean-canvas, deep-research, etc.)
- **Distribution**: Deploy ONLY to the specific domain
- **Registry**: Managed by individual domains
- **Source**: Individual domains

#### Legacy Hooks: `framework-*` (DEPRECATED)
- **Status**: Migration required to universal-* or claude-projects-development-*
- **Action**: Automated migration via hook-manager
- **Timeline**: Phase out in Sprint 19

### Public Repository: `claude-projects/framework`

These hooks provide functionality for framework users (domains: `framework`, `research`, `canvas`, and `installation-system`):

#### Universal Domain Hooks (1)
```
universal-auto-distribute.sh                 # Automatic distribution of framework-level assets
```

#### Framework Domain Hooks (13)
```
prompt-framework-trigger-switch.sh          # Auto-switches output styles based on context
post-framework-sync-docs.sh                 # Syncs documentation after changes
post-framework-trigger-validation.sh        # Triggers validation after operations
post-framework-sprint-closedown.sh          # Triggers automatic closedown after validation
post-framework-design-approval-gate.sh      # Triggers design approval gate when 3+ docs in 01-architecture/
pre-framework-validate-structure.sh         # Validates project structure before operations
pre-framework-validate-sprint-naming.sh     # Validates sprint naming conventions
pre-framework-install-validate.sh           # Validates installation environment prerequisites before testing
stop-framework-check-quality.sh             # Quality checks at session end
pre-framework-check-boundary.sh             # Checks domain boundaries before operations
post-framework-trigger-docs.sh              # Triggers documentation updates after writes
pre-framework-communication-template-selector.sh  # Smart template selection for communication tasks
post-framework-communication-quality-gate.sh   # Quality gate for communication content validation
```

#### Installation-System Domain Hooks (1)
```
post-installation-system-verify.sh          # Installation success validation and end-to-end functionality verification
```

#### Research Domain Hooks (6)
```
pre-research-validate-plan.sh               # Validates research planning phase
post-research-check-transition.sh           # Checks phase transitions
pre-research-guard-citations.sh             # Guards citation integrity
post-research-validate-knowledge.sh         # Validates knowledge graph updates
post-research-check-quality.sh              # Quality gates for search results
post-research-validate-iteration.sh         # Validates research iterations
```

#### Canvas Domain Hooks (1)
```
post-canvas-check-iteration.sh              # Monitors canvas updates for iteration opportunities
```

**Total Count**: 22 hooks (1 universal + 13 framework + 1 installation-system + 6 research + 1 canvas)
**Purpose**: Framework usage (universal operations, research workflows, canvas methodologies, and installation validation)
**Access**: Public

### Private Repository: `claude-projects/development`

These hooks contain proprietary methodologies and internal tools:

#### Claude-Projects-Development Domain (domain: `claude-projects-development`)
```
post-claude-projects-development-auto-distribute.sh  # Domain-specific distribution hook for private assets
```

**Count**: 2 hooks
**Domain**: claude-projects-development
**Purpose**: Domain-specific distribution management for private assets
**Access**: Private (development domain only)
**Classification**: Development tier, specialized for handling proprietary methodology distribution

#### Installation-System Domain (domain: `installation-system`, private tier)
```
pre-installation-system-gap-detector.sh     # Real-time installation gap detection during tool preparation
post-installation-system-gap-detector.sh    # Real-time installation gap analysis after tool execution
```

**Count**: 2 hooks
**Domain**: installation-system (private tier)
**Purpose**: Real-time installation documentation gap detection and continuous improvement
**Access**: Private (development domain only)
**Classification**: Domain tier, specialized for Installation-as-Testing methodology and competitive advantage workflows
**Performance**: 10-20s (domain tier compliance)
**Features**:
  - Dual-mode PreToolUse/PostToolUse gap detection with 20s timeout compliance
  - Integration with installation-system-gap-detector agent for systematic analysis
  - Real-time gap identification during installation workflows
  - Continuous improvement feedback loop for Installation-as-Testing paradigm
  - Documentation enhancement automation with actionable recommendations
  - User experience gap detection (confusion points, missing steps)
  - Integration gap detection (Obsidian Terminal, MCP servers)
  - Critical gap blocking with exit code 2 for installation failures
  - Warning system with exit code 1 for improvement opportunities

#### Communication Domain (domain: `communication`)
```
pre-communication-segment-check.sh          # Validates segment targeting in communication content
post-communication-message-bus-relay.sh     # Cross-domain event publishing via message bus
```

**Count**: 2 hooks
**Domain**: communication
**Purpose**: Communication content validation for effective segment targeting
**Access**: Private (development domain only)
**Classification**: Domain tier, specialized for communication effectiveness and competitive advantage
**Performance**: <2s (high-performance communication validation)
**Features**:
  - Segment targeting validation (SMB, consultant, partner, developer, enterprise)
  - Pain point coverage detection (87% failure rates, talent shortages)
  - Value quantification enforcement (percentages, metrics, time savings)
  - Call-to-action presence validation
  - Communication pattern detection for marketing, outreach, proposals
  - Blocking validation for missing segments or value propositions
  - Warning system for optimization opportunities
  - Sprint 56 performance compliance with sub-2-second validation

#### Claude-Projects-Builder Domain (domain: `builder`)
```
pre-builder-enforce-sprint.sh               # Enforces sprint creation for architectural work
post-builder-monitor-parallel.sh            # Monitors parallel task execution
pre-builder-guard-modification.sh           # Guards against self-modification
pre-builder-validate-subagent.sh            # Validates subagent usage patterns
```

**Count**: 4 hooks
**Domain**: builder
**Purpose**: Internal development workflow
**Access**: Private (internal team only)

#### Deep-Research Domain (domain: `research`)
```
pre-research-validate-plan.sh               # Validates research planning phase
post-research-check-transition.sh           # Checks phase transitions
pre-research-guard-citations.sh             # Guards citation integrity
post-research-validate-knowledge.sh         # Validates knowledge graph updates
post-research-check-quality.sh              # Quality gates for search results
post-research-validate-iteration.sh         # Validates research iterations
```

**Count**: 4 hooks
**Domain**: research
**Purpose**: Advanced research methodologies and competitive advantage workflows
**Access**: Private (internal development only)

## Distribution Rules

1. **Public Hooks** (domain: `universal`, `framework`, `canvas`, `installation-system`):
   - Ship with framework distribution
   - Open source, MIT licensed
   - Community contributions accepted
   - **Location**: `claude-projects/framework`

2. **Private Hooks** (domain: `builder`, `research`, `prototype`, `claude-projects-development`, `installation-system-private`, `communication`):
   - Remain in development repository
   - Proprietary, not distributed
   - Internal maintenance only
   - **Location**: `claude-projects/development`

3. **Domain-Specific Distribution Hooks** (new classification):
   - Handle domain-specific distribution logic
   - Enforce private asset boundaries
   - Integrate with universal distribution engine
   - **Example**: `post-claude-projects-development-auto-distribute.sh`

## Local Development Workflow

1. **Develop**: Work with all hooks in local `claude-projects/.claude/hooks/`
2. **Test**: All hooks available locally for testing
3. **Distribute**: Use domain component to copy to appropriate repositories
4. **Release**: Each repository contains only its designated hooks

This pattern allows monorepo convenience during development with multi-repo distribution for users.

## Validation

Total hooks: 28
- Public: 22 (79%) - 1 universal + 13 framework + 1 installation-system + 6 research + 1 canvas
- Private: 8 (29%) - 1 claude-projects-development + 2 installation-system-private + 2 communication + 4 builder + 4 deep-research (minus duplicates)

## Migration Status

### Sprint 61 Update - Framework Communication Quality Gate Hook
- **Status**: ✅ Framework Communication Quality Gate Hook Added
- **Added**: post-framework-communication-quality-gate.sh
- **Classification**: Framework tier (public)
- **Purpose**: Quality gate for communication content validation after Write/Edit operations
- **Features**:
  - Editorial standards validation (active voice preference, clarity checks)
  - Anti-pattern detection (vague superlatives like "revolutionary", "groundbreaking")
  - Consistency validation (terminology, formatting standards)
  - Accessibility review (global English, sentence complexity analysis)
  - Quality metrics: readability score, jargon density, active voice percentage, sentence complexity
  - Sprint 56 performance compliance (<5 seconds, Framework tier)
  - Exit codes: 0=quality standards met, 1=minor issues (warnings), 2=major issues (revision required)
  - Targets PostToolUse events for Write and Edit tools specifically
  - Skips validation for technical file types (code, config, logs)

### Sprint 61 Update - Communication Domain Hook
- **Status**: ✅ Communication Domain Hook Added
- **Added**: pre-communication-segment-check.sh
post-communication-message-bus-relay.sh     # Cross-domain event publishing via message bus
- **Classification**: Domain tier (private)
- **Purpose**: Communication content validation for effective segment targeting
- **Features**:
  - Segment targeting validation (SMB, consultant, partner, developer, enterprise)
  - Pain point coverage detection (87% failure rates, talent shortages)
  - Value quantification enforcement (percentages, metrics, time savings)
  - Call-to-action presence validation
  - Communication pattern detection for marketing, outreach, proposals
  - Blocking validation for missing segments or value propositions
  - Warning system for optimization opportunities
  - High-performance validation under 2-second limit
  - Integration with Write and MultiEdit tools for real-time validation

### Sprint 60 Update - Installation-System Gap Detection Domain
- **Status**: ✅ Installation-System Gap Detection Hooks Added
- **Added**:
  - `pre-installation-system-gap-detector.sh`
  - `post-installation-system-gap-detector.sh`
- **Classification**: Domain tier (private)
- **Purpose**: Real-time installation documentation gap detection and continuous improvement
- **Features**:
  - Dual-mode PreToolUse/PostToolUse gap detection with 20s timeout compliance
  - Integration with installation-system-gap-detector agent for systematic analysis
  - Real-time gap identification during installation workflows
  - Continuous improvement feedback loop for Installation-as-Testing paradigm
  - Documentation enhancement automation with actionable recommendations
  - User experience gap detection (confusion points, missing steps)
  - Integration gap detection (Obsidian Terminal, MCP servers)
  - Critical gap blocking with exit code 2 for installation failures
  - Warning system with exit code 1 for improvement opportunities
  - Performance compliance with Sprint 56 domain tier requirements (10-20s)

### Sprint 56 Update - Installation System Validation Hook
- **Status**: ✅ Installation-System Domain Hook Added
- **Added**: post-installation-system-verify.sh
- **Classification**: Framework tier (public)
- **Purpose**: Installation success validation and end-to-end functionality verification
- **Features**:
  - Integration with installation-validator agent for comprehensive verification
  - Installation completeness validation (directory structure, components, configuration)
  - Integration testing (MCP servers, Obsidian Terminal, Claude Code framework access)
  - Performance baseline establishment and metrics collection
  - Success/failure signal generation compatible with existing validation infrastructure
  - Non-blocking operation with comprehensive reporting
  - Sprint 56 performance compliance (15-20s timeout)

### Sprint 56 Update - Installation Validation Hook
- **Status**: ✅ Framework Installation Hook Added
- **Added**: pre-framework-install-validate.sh
- **Classification**: Framework tier (public)
- **Purpose**: Environment prerequisite validation for installation testing
- **Features**:
  - Integration with installation-system environment-checker agent
  - Performance-optimized validation with 45-second timeout compliance
  - Early exit for non-installation operations
  - System prerequisites validation (Claude Code, Git, Node.js, Python)
  - Environment readiness checking with actionable remediation guidance
  - Block installation if critical issues detected

### Sprint 59 Update
- **Status**: ✅ Domain-Specific Distribution Hook Added
- **Added**: post-claude-projects-development-auto-distribute.sh
- **Classification**: Development tier (private)
- **Purpose**: Handle domain-specific distribution logic for private assets
- **Features**:
  - Private asset boundary enforcement
  - MANIFEST compliance validation
  - Competitive advantage exposure detection
  - Integration with universal distribution engine
  - State tracking for distribution operations

### Sprint 18 Update
- **Status**: ✅ Universal Hook Added
- **New hook**: universal-auto-distribute.sh for automatic framework asset distribution
- **Purpose**: Automates distribution of framework-level assets after modifications
- **Performance**: 8-10s (universal hook limit compliance)

### Sprint 57 Update
- **Status**: ✅ Migration Complete
- **Old hooks**: Removed (backed up to `.claude/hooks/backup-sprint-57/`)
- **New hooks**: All 19 hooks using mandatory domain components
- **settings.json**: Updated to use new hook names

## Last Updated

Sprint 61 - Framework Communication Quality Gate Hook
Date: 2025-09-18
Version: 2.8.0

### Change Log
- v2.8.0 (Sprint 61): Added post-framework-communication-quality-gate.sh hook for editorial quality validation after content creation (Framework tier, public)
- v2.7.0 (Sprint 61): Added communication domain hook for segment targeting validation with sub-2-second performance
- v2.6.0 (Sprint 60): Added installation-system gap detection hooks (private tier) for real-time installation improvement
- v2.5.0 (Sprint 56): Added post-installation-system-verify.sh hook for post-installation verification with installation-validator agent integration
- v2.4.0 (Sprint 56): Added pre-framework-install-validate.sh hook for installation environment validation
- v2.3.0 (Sprint 59): Added claude-projects-development domain-specific distribution hook with private asset handling
- v2.2.0 (Sprint 18): Added universal-auto-distribute.sh hook for framework asset distribution
- v2.1.0 (Sprint 58): Added canvas domain with post-canvas-check-iteration hook
- v2.0.2 (Sprint 57): Added post-framework-design-approval-gate hook and registered in settings
- v2.0.1 (Sprint 57): Added post-framework-sprint-closedown hook
- v2.0.0 (Sprint 57): Mandatory domain naming convention
- v1.0.1 (Sprint 56): Initial MANIFEST creation