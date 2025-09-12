# App Prototyping Domain
**Transform sketches and ideas into working application prototypes using rapid development methodology**

## Domain Overview

The App Prototyping domain provides a structured 3-phase methodology for rapidly converting application concepts into functional prototypes. This domain specializes in rapid iteration cycles, modern web technologies, and validation-driven development.

### Core Methodology: Analyze → Build → Validate

**Phase 1: Analyze** - Convert sketches to technical specifications
**Phase 2: Build** - Rapid prototype development using modern frameworks  
**Phase 3: Validate** - Testing, user feedback, and iteration guidance

### Technology Focus Areas

- **Frontend Frameworks**: React, Vue.js, Angular
- **Full-Stack Solutions**: Next.js, Nuxt.js, SvelteKit
- **Component Libraries**: Material-UI, Chakra UI, Tailwind UI
- **Rapid Prototyping**: Storybook, Figma integration, design systems
- **Validation Tools**: A/B testing, analytics, user feedback systems

## Architecture Components

### 1. Output Style: app-prototyping-rapid.md
**Location**: `.claude/output-styles/app-prototyping-rapid.md`
**Purpose**: Orchestrates the 3-phase rapid prototyping workflow with technology-specific guidance

### 2. Specialist Subagents

#### app-prototyping-analyzer
- **Purpose**: Converts sketches and ideas into technical specifications
- **Inputs**: Sketches, wireframes, concept descriptions
- **Outputs**: Technical requirements, architecture recommendations, technology selection

#### app-prototyping-builder  
- **Purpose**: Rapid prototype development and code generation
- **Inputs**: Technical specifications, design requirements
- **Outputs**: Working prototype code, component implementations, deployment configs

#### app-prototyping-validator
- **Purpose**: Testing strategy and validation framework setup
- **Inputs**: Prototype applications, validation requirements
- **Outputs**: Test suites, feedback collection systems, iteration recommendations

### 3. Project Structure

Each app prototyping project follows the universal framework structure:

```
projects/app-prototyping/{PROJECT}/
├── 00-pm/                     # Project management
│   ├── 01-status.md          # Current status and progress
│   ├── 02-charter.md         # Project charter and objectives
│   ├── 03-stakeholders.md    # Stakeholder mapping
│   ├── 04-requirements.md    # Requirements documentation
│   └── 05-sprints/           # Sprint planning and execution
├── 01-analyze/                # Phase 1: Technical Analysis
│   ├── idea-sketches/         # Original sketches and concepts
│   ├── user-research/         # User personas and journey maps
│   ├── technical-specs/       # Architecture and tech requirements
│   └── prototype-plan.md      # Development roadmap
├── 02-build/                  # Phase 2: Rapid Development
│   ├── components/            # Reusable UI components
│   ├── pages/                 # Application pages and views
│   ├── services/              # API integration and data layer
│   ├── styles/                # Styling and design system
│   ├── config/                # Build and deployment configuration
│   └── prototype-app/         # Main application code
├── 03-validate/               # Phase 3: Testing and Feedback
│   ├── test-suites/           # Automated testing code
│   ├── user-testing/          # User feedback and testing results
│   ├── analytics/             # Usage metrics and insights
│   ├── iterations/            # Improvement cycles and versions
│   └── validation-report.md   # Testing results and next steps
└── 99-research/               # Continuous research and learning
    ├── technology-research/    # Framework and tool exploration
    ├── design-patterns/        # UI/UX pattern library
    ├── performance-analysis/   # Speed and optimization insights
    └── market-analysis/        # Competitive research and trends
```

### 4. Hook Integration

**Quality Gates**:
- `pre-build-tech-validation.sh` - Validates technology choices before development
- `post-prototype-quality-check.sh` - Ensures code quality and performance standards
- `pre-validate-deployment-ready.sh` - Confirms prototype readiness for testing

**Phase Transitions**:
- `phase1-to-phase2-prototyping.sh` - Validates analysis completeness
- `phase2-to-phase3-prototyping.sh` - Ensures prototype functionality

### 5. Command Shortcuts

**Project Management**:
- `app-prototyping:start` - Initialize new prototype project
- `app-prototyping:status` - Check project progress across phases
- `app-prototyping:deploy` - Deploy prototype for testing

**Development Workflow**:
- `app-prototyping:analyze` - Run technical analysis phase
- `app-prototyping:build` - Execute rapid build phase  
- `app-prototyping:validate` - Launch validation and testing

## Quick Start Guide

### 1. Initialize New Prototype Project
```bash
# Create project structure
app-prototyping:start "mobile-expense-tracker"

# This creates: projects/app-prototyping/mobile-expense-tracker/
```

### 2. Phase 1: Analyze Your Concept
```bash
# Switch to analysis phase
cd projects/app-prototyping/mobile-expense-tracker/01-analyze/

# Upload sketches to idea-sketches/
# Run technical analysis
app-prototyping:analyze
```

### 3. Phase 2: Build Rapid Prototype
```bash
# Move to build phase  
cd ../02-build/

# Generate prototype code
app-prototyping:build

# Start development server
npm run dev
```

### 4. Phase 3: Validate with Users
```bash
# Deploy for testing
app-prototyping:deploy

# Setup validation framework
cd ../03-validate/
app-prototyping:validate
```

## Technical Implementation Patterns

### Component-Driven Development
- **Design System Integration**: Leverage established component libraries
- **Storybook Setup**: Component documentation and isolated development
- **Reusable Patterns**: Build once, use across multiple prototypes

### Rapid Iteration Workflow
- **Hot Reloading**: Instant feedback during development
- **Git-Based Versioning**: Track prototype evolution
- **Deployment Pipeline**: One-click prototype sharing

### Validation-First Approach  
- **Analytics Integration**: User behavior tracking from day one
- **A/B Testing Setup**: Compare different approaches quickly
- **Feedback Collection**: Built-in user feedback mechanisms

## Best Practices

### Speed Optimization
- **Template Libraries**: Pre-built starting points for common app types
- **Code Generation**: Automated component and page creation
- **Configuration Management**: Environment-specific settings
- **Dependency Optimization**: Minimal, focused package selections

### Quality Maintenance
- **Automated Testing**: Unit and integration test generation
- **Code Linting**: Consistent style and error prevention  
- **Performance Monitoring**: Real-time prototype performance tracking
- **Security Scanning**: Basic security checks for public prototypes

### User-Centered Validation
- **Persona-Driven Testing**: Validate against specific user types
- **Journey Mapping**: Test complete user workflows
- **Iterative Improvement**: Rapid cycle from feedback to implementation
- **Data-Driven Decisions**: Use metrics to guide development priorities

## Integration with Framework

### Workflow Methodology
- **Phase-Based Structure**: Clear progression from concept to validation
- **Hook-Driven Quality**: Automated checks ensure consistent standards
- **Obsidian Integration**: Visual project management and knowledge capture

### Team Collaboration
- **File-Based Sharing**: All artifacts stored as files for easy sharing
- **Version Control**: Full history of prototype evolution
- **Documentation**: Comprehensive project knowledge capture
- **Handoff Support**: Clear structure for designer-developer collaboration

## Example Projects

### E-commerce Mobile App
- **Concept**: Product catalog with cart and checkout
- **Technologies**: React Native, Stripe integration, Firebase
- **Timeline**: 3-day prototype cycle
- **Validation**: A/B test checkout flows

### SaaS Dashboard Prototype  
- **Concept**: Analytics dashboard with real-time data
- **Technologies**: Next.js, Chart.js, Prisma, PostgreSQL
- **Timeline**: 5-day prototype cycle
- **Validation**: User task completion testing

### Social Media Tool
- **Concept**: Content scheduling and analytics platform  
- **Technologies**: Vue.js, Node.js, MongoDB, social APIs
- **Timeline**: 1-week prototype cycle
- **Validation**: Creator workflow testing

## Resources

### Documentation
- **[Project Structure Guide](project-structure.md)** - Detailed directory explanations
- **[Technology Selection Guide](technology-guide.md)** - Framework comparison and recommendations
- **[Validation Playbook](validation-playbook.md)** - Testing and feedback strategies

### Templates
- **Component Libraries** - Pre-built UI component collections
- **Page Templates** - Common application page layouts
- **Configuration Files** - Build and deployment configurations
- **Testing Frameworks** - Validation and quality assurance setups

### Learning Resources
- **Framework Tutorials** - Getting started with React, Vue, Next.js
- **Design System Guides** - Component library integration patterns
- **Performance Optimization** - Speed and user experience best practices
- **Deployment Strategies** - Hosting and sharing prototype applications

---

**Next Steps**: Use `app-prototyping:start {PROJECT}` to create your first rapid prototype project and explore the methodology in action.