# App Prototyping Workflow Integration Guide

## Integration with claude-projects Framework

The app-prototyping domain fully integrates with the claude-projects framework's five architectural control points, providing rapid application prototyping capabilities while maintaining framework consistency and quality standards.

## Framework Control Points Integration

### 1. Output Style Integration (Workflow Orchestration)

**File**: `.claude/output-styles/app-prototyping-rapid.md`

**Framework Integration**:
- Implements 3-phase methodology within framework structure
- Integrates with universal project structure (00-pm/, 99-research/)
- Supports parallel QA chain execution
- Maintains framework file placement and naming conventions

**Workflow Orchestration Pattern**:
```mermaid
graph TD
    Start[User Request] --> Style[app-prototyping-rapid.md]
    Style --> Phase1[Phase 1: ANALYZE]
    Style --> Phase2[Phase 2: BUILD]  
    Style --> Phase3[Phase 3: VALIDATE]
    
    Phase1 --> Hook1[Phase transition hook]
    Phase2 --> Hook2[Phase transition hook]
    Phase3 --> Hook3[Quality gate hook]
    
    Hook1 --> QA1[QA Chain 1: Analysis]
    Hook2 --> QA2[QA Chain 2: Building]
    Hook3 --> QA3[QA Chain 3: Validation]
```

### 2. Subagent Integration (Task Specialization)

**Specialist Subagents**:
- **app-prototyping-analyzer**: Technical analysis from sketches
- **app-prototyping-builder**: Rapid prototype development
- **app-prototyping-validator**: Testing and feedback systems

**Framework Integration Pattern**:
- Each subagent operates in isolated context (framework requirement)
- Only main Claude Code session orchestrates multiple subagents
- Subagents follow framework tool usage patterns
- Output conforms to universal project structure

**Parallel QA Chain Execution**:
```bash
# Framework-compliant subagent invocation
Task: app-prototyping-analyzer
Context: @/projects/app-prototyping/mobile-app/01-analyze/
Instructions: "Analyze sketches for iOS expense tracker. Focus on React Native + Expo stack. Timeline: 3 days."

# Followed automatically by QA chain:
# validation-specialist → test-runner
```

### 3. CLAUDE.md Integration (System Context)

**System-Wide Context Integration**:
- Projects follow universal structure pattern
- Respects framework layer separation (config/deliverables/ops/presentation)
- Integrates with framework quality standards
- Maintains consistency with framework anti-patterns

**Project Assignment Integration**:
```
ALL app-prototyping work assigned to projects:
✅ projects/app-prototyping/{PROJECT}/ 
❌ Standalone prototyping work
```

### 4. Hooks & Commands Integration (Enforcement)

#### Hook Integration Points

**Phase Transition Hooks**:
```bash
# .claude/hooks/phase1-to-phase2-app-prototyping.sh
#!/bin/bash
# Validates analysis completeness before build phase
# Checks: technical-specs/, architecture.md, technology-selection.md

PROJECT_PATH="$1"
ANALYSIS_DIR="${PROJECT_PATH}/01-analyze"

# Validate required analysis artifacts
if [[ ! -f "${ANALYSIS_DIR}/technical-specs/architecture.md" ]]; then
    echo "ERROR: Architecture specification missing"
    exit 2
fi

if [[ ! -f "${ANALYSIS_DIR}/technical-specs/technology-selection.md" ]]; then
    echo "ERROR: Technology selection missing"  
    exit 2
fi

if [[ ! -f "${ANALYSIS_DIR}/prototype-plan.md" ]]; then
    echo "ERROR: Prototype plan missing"
    exit 2
fi

echo "SUCCESS: Analysis phase complete, ready for build"
exit 0
```

**Quality Gate Hooks**:
```bash
# .claude/hooks/post-prototype-quality-check.sh
#!/bin/bash
# Validates prototype code quality and functionality

PROTOTYPE_PATH="$1/02-build/prototype-app"

# Check if prototype builds successfully
cd "$PROTOTYPE_PATH" || exit 1

if npm install && npm run build; then
    echo "SUCCESS: Prototype builds successfully"
else
    echo "WARNING: Prototype build issues detected"
    exit 1
fi

# Basic functionality tests
if npm test -- --watchAll=false; then
    echo "SUCCESS: Basic tests pass"
    exit 0
else
    echo "WARNING: Some tests failing"
    exit 1
fi
```

#### Command Integration

**Project Management Commands**:
```markdown
## .claude/commands/app-prototyping/start.md

# App Prototyping Project Starter

Creates complete app prototyping project structure with initial analysis setup.

## Usage
```bash
app-prototyping:start "mobile-expense-tracker"
```

## Implementation
1. Create project directory: `projects/app-prototyping/{PROJECT}/`
2. Initialize universal structure (00-pm/, 01-analyze/, 02-build/, 03-validate/, 99-research/)
3. Create initial PM files (charter, stakeholders, requirements)
4. Trigger app-prototyping-analyzer for initial setup guidance
```

**Development Workflow Commands**:
```markdown
## .claude/commands/app-prototyping/build.md

# Rapid Prototype Builder

Executes build phase with complete QA chain validation.

## Usage
```bash
app-prototyping:build
```

## Implementation
1. Validate current directory is app-prototyping project
2. Check phase1-to-phase2 transition hook
3. Invoke app-prototyping-builder with project context
4. Execute validation-specialist → test-runner QA chain
5. Trigger post-prototype-quality-check hook
```

### 5. Terminal Integration (Obsidian Entry Point)

**Visual Integration**:
- App prototyping projects visible in Obsidian graph view
- Standard terminal integration with universal color palette
- Project navigation through Obsidian file browser
- Template integration for consistent file creation

**Terminal Color Integration**:
```bash
# Universal ANSI color palette for app-prototyping domain
APP_PROTOTYPING_PRIMARY="\033[38;5;75m"    # Bright blue
APP_PROTOTYPING_SUCCESS="\033[38;5;76m"    # Bright green  
APP_PROTOTYPING_WARNING="\033[38;5;214m"   # Orange
APP_PROTOTYPING_ERROR="\033[38;5;196m"     # Bright red

echo -e "${APP_PROTOTYPING_PRIMARY}App Prototyping Domain${RESET}"
```

## Methodology Integration

### 5-Phase Framework Adaptation

The app-prototyping domain adapts the framework's methodology structure:

**Standard Framework Phases** → **App-Prototyping Adaptation**:
- **Phase 1**: Requirements → **01-analyze/** (Technical analysis from sketches)
- **Phase 2**: Design → **02-build/** (Rapid prototype development)
- **Phase 3**: Implementation → **03-validate/** (Testing and feedback)
- **Universal PM**: 00-pm/ (Project management - unchanged)
- **Universal Research**: 99-research/ (Continuous learning - unchanged)

### Sprint Integration Pattern

```
00-pm/05-sprints/
├── sprint-01/                 # Analysis sprint
│   ├── 01-planning.md        # Analysis objectives and timeline
│   ├── 02-standup.md         # Daily progress on sketch analysis
│   ├── 03-backlog.md         # Technical requirements backlog
│   └── 04-retrospective.md   # Analysis learnings and improvements
├── sprint-02/                 # Build sprint(s)  
│   ├── 01-planning.md        # Development objectives and features
│   ├── 02-standup.md         # Daily development progress
│   ├── 03-backlog.md         # Feature implementation backlog
│   └── 04-retrospective.md   # Build learnings and technical decisions
└── sprint-03/                 # Validation sprint
    ├── 01-planning.md        # Testing and feedback objectives
    ├── 02-standup.md         # Daily validation progress
    ├── 03-backlog.md         # Testing scenarios and feedback analysis
    └── 04-retrospective.md   # Validation learnings and iteration plans
```

## Quality Standards Integration

### Framework Quality Requirements

**File Size Limits**: ≤500 lines per file for performance
- Large prototypes broken into multiple components
- Configuration files kept concise and focused
- Documentation structured in digestible sections

**Naming Conventions**: Kebab-case throughout
- Component files: `user-registration-form.jsx`
- Configuration files: `webpack-dev-config.js`
- Documentation files: `technology-selection-guide.md`

**Directory Structure**: ≤3 levels deep
- `02-build/components/common/` (3 levels - acceptable)
- `02-build/components/feature/auth/forms/` (5 levels - avoid)

### Domain-Specific Quality Standards

**Code Quality**:
- ESLint/Prettier configuration for consistency
- TypeScript integration for type safety
- Component testing with Testing Library
- Performance optimization with Web Vitals monitoring

**Documentation Quality**:
- README files for all major components
- API documentation for service integrations
- Setup instructions for development environment
- Deployment guides for prototype sharing

**Prototype Quality**:
- Mobile responsiveness testing
- Cross-browser compatibility verification
- Accessibility compliance (WCAG 2.1 AA minimum)
- Performance benchmarks (Lighthouse scores >90)

## Team Collaboration Integration

### File-Based Collaboration

**Framework Advantage**: All artifacts stored as files for easy sharing
- Sketches and wireframes in version control
- Technical specifications as markdown files
- Code implementations in standard project structure
- Test results and feedback as structured data

**Collaboration Patterns**:
```
Team Member Roles:
├── Designer → Uploads sketches to 01-analyze/idea-sketches/
├── Analyst → Uses app-prototyping-analyzer for technical specs
├── Developer → Uses app-prototyping-builder for implementation
├── Tester → Uses app-prototyping-validator for validation
└── PM → Tracks progress through 00-pm/ sprint structure
```

### Handoff Protocols

**Phase-Based Handoffs**:
1. **Design → Analysis**: Sketches and requirements transferred to 01-analyze/
2. **Analysis → Build**: Technical specs guide 02-build/ implementation
3. **Build → Validation**: Working prototype enables 03-validate/ testing
4. **Validation → Iteration**: Feedback guides next sprint planning

**Review Checkpoints**:
- **Hook-Driven Reviews**: Automatic quality checks at phase transitions
- **Sprint Reviews**: Regular team evaluation of progress and decisions
- **Stakeholder Reviews**: Demo sessions using deployed prototypes
- **Retrospective Learning**: Continuous improvement through structured feedback

## Scaling and Portfolio Management

### Multi-Project Organization

```
projects/app-prototyping/
├── mobile-expense-tracker/     # iOS/Android expense tracking app
├── saas-analytics-dashboard/   # Web-based analytics platform
├── social-content-scheduler/   # Social media management tool
├── e-commerce-marketplace/     # Online marketplace prototype
├── shared-components/          # Cross-project component library
├── shared-configs/            # Common build and deployment configs
└── portfolio-metrics/         # Cross-project performance tracking
```

### Knowledge Accumulation

**Cross-Project Learning**:
- **99-research/**: Domain-wide research and pattern library
- **Shared Components**: Reusable UI and logic components
- **Template Evolution**: Improved starting points based on experience
- **Best Practices**: Documented patterns from successful prototypes

**Framework Benefits for Scale**:
- **Consistent Structure**: Easy navigation across multiple prototypes
- **Quality Automation**: Hooks ensure consistent standards
- **Context Sharing**: Subagents benefit from accumulated domain knowledge
- **Team Onboarding**: Standardized patterns accelerate new team member productivity

---

This integration enables rapid application prototyping while maintaining the claude-projects framework's emphasis on structure, quality, and collaborative knowledge work.