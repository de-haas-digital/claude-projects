# App Prototyping Project Structure Guide

## Universal Structure Overview

Every app prototyping project follows the claude-projects framework universal structure, adapted for rapid application development workflows.

## Directory Breakdown

### 00-pm/ - Project Management (Required)

Standard project management structure following framework conventions:

```
00-pm/
├── 01-status.md           # Current project status and progress tracking
├── 02-charter.md          # Project objectives, scope, and success criteria  
├── 03-stakeholders.md     # Team members, users, and decision makers
├── 04-requirements.md     # Functional and technical requirements
└── 05-sprints/            # Sprint-based development planning
    ├── sprint-01/         # Initial sprint (analysis phase)
    ├── sprint-02/         # Build sprint(s)
    ├── sprint-03/         # Validation sprint
    └── sprint-{n}/        # Additional iteration sprints
```

**Purpose**: Maintain project visibility, track progress, manage stakeholder communication.

### 01-analyze/ - Technical Analysis Phase

Convert concepts into actionable technical specifications:

```
01-analyze/
├── idea-sketches/              # Original concept materials
│   ├── ui-sketches/           # Hand-drawn or digital wireframes
│   ├── user-flows/            # User journey diagrams
│   ├── feature-lists/         # Requirements and functionality notes
│   └── inspiration/           # Reference materials and examples
├── user-research/             # User-centered design foundation
│   ├── personas/              # Target user profiles
│   ├── user-stories/          # Feature requirements as user stories
│   ├── journey-maps/          # Complete user experience flows
│   └── pain-points/           # Problem validation and priorities
├── technical-specs/           # Architecture and implementation planning
│   ├── architecture.md        # System design and component structure
│   ├── technology-selection.md # Framework and tool choices with rationale
│   ├── data-model.md          # Database schema and data flow
│   ├── api-specification.md   # Backend service requirements
│   └── integration-requirements.md # Third-party services and APIs
└── prototype-plan.md          # Development roadmap and timeline
```

**Outputs from this phase**:
- Clear technical requirements
- Technology stack decisions
- Architecture blueprint
- Development timeline
- Resource requirements

### 02-build/ - Rapid Development Phase

Structured code organization for fast, maintainable prototype development:

```
02-build/
├── components/                 # Reusable UI components
│   ├── common/                # Universal components (buttons, forms, etc.)
│   ├── layout/                # Page structure components (header, nav, footer)
│   ├── feature/               # Domain-specific components
│   └── index.js               # Component library exports
├── pages/                     # Application pages and routes
│   ├── auth/                  # Authentication pages (login, signup, etc.)
│   ├── dashboard/             # Main application interface
│   ├── settings/              # User configuration pages
│   ├── public/                # Marketing and informational pages
│   └── index.js               # Page routing configuration
├── services/                  # Data layer and business logic
│   ├── api/                   # Backend API integration
│   ├── auth/                  # Authentication service
│   ├── data/                  # Data processing and transformation
│   └── utils/                 # Utility functions and helpers
├── styles/                    # Design system and styling
│   ├── global.css             # Global styles and resets
│   ├── variables.css          # Design tokens (colors, spacing, etc.)
│   ├── components.css         # Component-specific styles
│   └── themes/                # Multiple theme variations
├── config/                    # Build and deployment configuration
│   ├── webpack.config.js      # Build tool configuration
│   ├── package.json           # Dependencies and scripts
│   ├── .env.example          # Environment variable template
│   └── deployment/            # Deployment scripts and configs
└── prototype-app/             # Main application entry point
    ├── public/                # Static assets (images, icons, etc.)
    ├── src/                   # Source code entry point
    ├── tests/                 # Basic functionality tests
    ├── README.md              # Setup and running instructions
    └── CHANGELOG.md           # Version history and changes
```

**Code Organization Principles**:
- **Component-First**: Reusable, isolated components
- **Feature-Based**: Group related functionality together  
- **Configuration-Driven**: Environment-specific settings
- **Test-Ready**: Structure supports easy test addition

### 03-validate/ - Testing and Feedback Phase

Systematic validation and iteration framework:

```
03-validate/
├── test-suites/               # Automated testing code
│   ├── unit-tests/           # Component and function tests
│   ├── integration-tests/    # API and data flow tests
│   ├── e2e-tests/            # End-to-end user journey tests
│   └── performance-tests/    # Speed and load testing
├── user-testing/             # Human user validation
│   ├── test-scripts/         # Standardized user testing procedures
│   ├── user-feedback/        # Collected feedback and observations
│   ├── usability-reports/    # Analysis of user behavior
│   └── iteration-priorities/ # Ranked improvement opportunities
├── analytics/                # Usage metrics and insights
│   ├── tracking-setup/       # Analytics configuration
│   ├── usage-reports/        # User behavior data
│   ├── performance-metrics/  # App speed and reliability data
│   └── conversion-analysis/  # Goal completion tracking
├── iterations/               # Improvement cycles
│   ├── version-1.0/          # Initial prototype iteration
│   ├── version-1.1/          # First improvement cycle
│   ├── version-{n}/          # Subsequent iterations
│   └── roadmap.md            # Future improvement planning
└── validation-report.md      # Summary findings and next steps
```

**Validation Strategies**:
- **Technical Validation**: Automated testing and performance monitoring
- **User Validation**: Real user testing and feedback collection
- **Business Validation**: Goal achievement and success metrics
- **Iteration Planning**: Data-driven improvement prioritization

### 99-research/ - Continuous Learning (Required)

Domain-specific research and knowledge accumulation:

```
99-research/
├── technology-research/       # Framework and tool exploration
│   ├── framework-comparison/  # React vs Vue vs Angular analysis
│   ├── tool-evaluation/       # Build tools, testing frameworks, etc.
│   ├── performance-studies/   # Speed optimization research
│   └── security-research/     # Best practices and vulnerabilities
├── design-patterns/          # UI/UX pattern library
│   ├── component-patterns/   # Reusable interface patterns
│   ├── interaction-patterns/ # User experience patterns
│   ├── layout-patterns/      # Page structure approaches
│   └── accessibility-patterns/ # Inclusive design practices
├── performance-analysis/     # Speed and optimization insights
│   ├── benchmarks/           # Performance measurement studies
│   ├── optimization-techniques/ # Code and asset optimization
│   ├── caching-strategies/   # Performance improvement methods
│   └── monitoring-approaches/ # Performance tracking methods
└── market-analysis/          # Competitive research and trends
    ├── competitor-analysis/  # Similar applications and approaches
    ├── trend-research/       # Industry direction and innovations
    ├── user-behavior-studies/ # Market user research
    └── technology-adoption/   # Framework popularity and trajectory
```

**Research Integration**:
- **Decision Support**: Research informs technology and design choices
- **Pattern Library**: Build reusable knowledge across projects
- **Competitive Intelligence**: Understand market landscape
- **Continuous Learning**: Stay current with rapidly evolving ecosystem

## File Naming Conventions

### Consistency Standards
- **Kebab-case**: Use hyphens for file and directory names
- **Descriptive Names**: File names clearly indicate content purpose
- **Version Suffixes**: Include version numbers for iterations (v1, v2, etc.)
- **Template Prefixes**: Use prefixes for reusable templates (template-, base-, etc.)

### Examples
```
# Good naming
user-registration-component.jsx
api-integration-service.js  
mobile-dashboard-layout.css
user-testing-script-v2.md

# Avoid
UserRegistration.jsx
apiInt.js
mobile.css
test.md
```

## Integration Points

### Hook System Integration
Projects integrate with framework hooks for quality gates:

- **Phase Transitions**: Hooks validate completion before advancing phases
- **Quality Gates**: Automated checks ensure standards compliance
- **Deployment Triggers**: Hooks manage prototype deployment workflow

### Command System Integration
Projects support framework commands for workflow automation:

- **Project Commands**: Domain-specific shortcuts (`app-prototyping:build`)
- **Phase Commands**: Phase-specific operations (`app-prototyping:analyze`)
- **Validation Commands**: Testing and feedback collection automation

### Obsidian Integration  
Projects leverage Obsidian for knowledge management:

- **Visual Navigation**: Graph view shows project relationships
- **Template System**: Standardized file templates for consistency
- **Linking System**: Cross-reference related projects and research
- **Tag System**: Organize and discover similar patterns across projects

## Scaling Patterns

### Multi-Project Organization
```
projects/app-prototyping/
├── mobile-expense-tracker/    # iOS/Android app prototype
├── saas-analytics-dashboard/  # Web dashboard prototype
├── social-content-scheduler/  # Social media tool prototype
├── shared-components/         # Cross-project reusable components
├── shared-configs/           # Common configuration templates
└── project-templates/        # Starting point templates
```

### Component Library Evolution
- **Individual Projects**: Start with project-specific components
- **Pattern Recognition**: Identify reusable patterns across projects
- **Shared Library**: Extract common components to shared location
- **Version Management**: Maintain component library versions

### Team Collaboration Patterns
- **Parallel Development**: Multiple team members work on different phases
- **Handoff Protocols**: Clear transition procedures between phases
- **Review Processes**: Code review and validation checkpoints
- **Knowledge Sharing**: Research and learnings shared across team

---

This structure provides the foundation for rapid, high-quality application prototyping while maintaining consistency with the claude-projects framework architecture.