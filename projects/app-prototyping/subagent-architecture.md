# App Prototyping Subagent Architecture

## Overview

The app-prototyping domain employs three specialist subagents that work in parallel QA chains to execute the rapid prototyping methodology. Each subagent focuses on a specific phase of the analyze → build → validate workflow.

## Architecture Pattern: Parallel QA Chains

### Chain Execution Model
```mermaid
graph LR
    subgraph "Chain 1: Analysis Pipeline"
        A1[app-prototyping-analyzer] --> VA1[validation-specialist] --> TA1[test-runner]
    end
    
    subgraph "Chain 2: Building Pipeline"
        B1[app-prototyping-builder] --> VB1[validation-specialist] --> TB1[test-runner]
    end
    
    subgraph "Chain 3: Validation Pipeline"
        V1[app-prototyping-validator] --> VV1[validation-specialist] --> TV1[test-runner]
    end
```

### Quality Assurance Integration
Each specialist subagent is followed by validation-specialist and test-runner to ensure quality output:

| **Chain** | **Primary Agent** | **Validation Focus** | **Test Focus** |
|-----------|-------------------|---------------------|----------------|
| Chain 1 | app-prototyping-analyzer | Requirements accuracy, feasibility | Technical spec validation |
| Chain 2 | app-prototyping-builder | Code quality, functionality | Prototype testing, deployment |
| Chain 3 | app-prototyping-validator | Testing methodology, feedback quality | Validation completeness |

## Subagent Specifications

### 1. app-prototyping-analyzer

**File Location**: `.claude/agents/app-prototyping-analyzer.md`

**Primary Role**: Technical Analysis Specialist
- Converts sketches and conceptual ideas into actionable technical specifications
- Performs technology stack analysis and selection
- Creates development roadmaps and resource estimates

**Core Capabilities**:
- **Sketch Analysis**: Interpret wireframes, mockups, and concept drawings
- **Requirements Extraction**: Convert visual concepts into functional requirements
- **Technology Selection**: Recommend optimal frameworks and tools for rapid development
- **Architecture Planning**: Design component structure and data flow
- **Feasibility Assessment**: Evaluate technical complexity and development timeline

**Input Context Requirements**:
- Sketch files or wireframe images (uploaded to 01-analyze/idea-sketches/)
- Conceptual descriptions and feature requirements
- Target platform specifications (web, mobile, desktop)
- Timeline constraints and resource availability
- Performance and scalability requirements

**Output Specifications**:
- Technical requirements documentation (01-analyze/technical-specs/architecture.md)
- Technology selection with rationale (01-analyze/technical-specs/technology-selection.md)
- Component breakdown and structure (01-analyze/technical-specs/component-architecture.md)
- Development timeline and resource estimates (01-analyze/prototype-plan.md)
- Risk assessment and mitigation strategies

**Invocation Pattern**:
```bash
Task: app-prototyping-analyzer
Context: @/project-root/01-analyze/
Instructions: "Analyze uploaded sketches for [project-name]. Create technical specifications for [specific-features]. Focus on [technology-preferences] for rapid prototyping. Timeline: [X days/weeks]."
```

**Integration Points**:
- **Phase Transition**: Creates specifications that drive Phase 2 (BUILD)
- **Hook Integration**: Triggers validation hooks after analysis completion
- **Framework Integration**: Follows universal project structure for deliverables

### 2. app-prototyping-builder

**File Location**: `.claude/agents/app-prototyping-builder.md`

**Primary Role**: Rapid Development Specialist  
- Transforms technical specifications into working prototype code
- Implements UI components and application logic
- Sets up development environment and build processes

**Core Capabilities**:
- **Code Generation**: Create React/Vue/Angular components and pages
- **API Implementation**: Build backend services and data integration
- **UI Development**: Implement responsive designs with component libraries
- **Build Configuration**: Set up development and deployment pipelines
- **Performance Optimization**: Implement basic performance best practices

**Technology Expertise**:
- **Frontend**: React, Vue.js, Angular, Next.js, Nuxt.js
- **Component Libraries**: Material-UI, Chakra UI, Tailwind UI, Vuetify
- **Build Tools**: Webpack, Vite, Create React App, Vue CLI
- **Deployment**: Vercel, Netlify, Firebase Hosting
- **Testing**: Jest, Cypress, Testing Library

**Input Context Requirements**:
- Technical specifications from analysis phase (01-analyze/technical-specs/)
- Design requirements and UI mockups
- Component library preferences and design system
- API endpoints and data requirements
- Deployment target and hosting preferences

**Output Specifications**:
- Complete prototype application code (02-build/prototype-app/)
- Reusable component library (02-build/components/)
- API service implementations (02-build/services/)
- Build and deployment configuration (02-build/config/)
- Development setup instructions (02-build/prototype-app/README.md)

**Invocation Pattern**:
```bash
Task: app-prototyping-builder
Context: @/project-root/01-analyze/ @/project-root/02-build/
Instructions: "Build prototype for [project-name] based on technical specs. Implement [specific-features] using [chosen-framework]. Include [component-library] integration. Target deployment: [platform]."
```

**Code Generation Patterns**:
- **Component-First Development**: Build reusable UI components
- **Page-Based Architecture**: Implement application pages and routing
- **Service Layer**: Create API integration and data management
- **Configuration-Driven**: Environment-specific settings and deployment

### 3. app-prototyping-validator

**File Location**: `.claude/agents/app-prototyping-validator.md`

**Primary Role**: Validation and Testing Specialist
- Designs testing strategies and user validation frameworks
- Implements automated testing suites and user feedback systems
- Analyzes prototype performance and user experience metrics

**Core Capabilities**:
- **Test Strategy Design**: Create comprehensive testing plans
- **Automated Testing**: Implement unit, integration, and E2E tests
- **User Testing Setup**: Design user testing scenarios and feedback collection
- **Analytics Integration**: Set up user behavior tracking and metrics
- **Performance Monitoring**: Implement performance measurement and optimization

**Testing Expertise**:
- **Unit Testing**: Jest, Vitest, component testing frameworks
- **Integration Testing**: API testing, service integration validation
- **E2E Testing**: Cypress, Playwright, user workflow testing
- **Performance Testing**: Lighthouse, Web Vitals, load testing
- **User Testing**: User session design, feedback collection systems

**Input Context Requirements**:
- Working prototype application from build phase (02-build/prototype-app/)
- User personas and testing scenarios (01-analyze/user-research/)
- Performance requirements and success criteria
- Analytics requirements and conversion goals
- Feedback collection preferences and user testing scope

**Output Specifications**:
- Automated test suites (03-validate/test-suites/)
- User testing scripts and scenarios (03-validate/user-testing/)
- Analytics tracking implementation (03-validate/analytics/)
- Performance monitoring setup (integrated in prototype)
- Validation report template (03-validate/validation-report.md)

**Invocation Pattern**:
```bash
Task: app-prototyping-validator
Context: @/project-root/02-build/ @/project-root/03-validate/
Instructions: "Create validation framework for [project-name]. Implement [testing-types] for [specific-features]. Set up user testing for [target-personas]. Include [analytics-requirements] tracking."
```

**Validation Methodologies**:
- **Technical Validation**: Automated testing and performance monitoring
- **User Experience Validation**: User testing and feedback collection
- **Business Validation**: Analytics, conversion tracking, success metrics
- **Iterative Improvement**: Data-driven enhancement recommendations

## Subagent Orchestration Patterns

### Sequential Phase Execution
```mermaid
sequenceDiagram
    participant User
    participant Analyzer
    participant Builder  
    participant Validator
    participant Hooks
    
    User->>Analyzer: Upload sketches + requirements
    Analyzer->>Hooks: Trigger phase1-completion hook
    Hooks->>Builder: Validate specs, trigger build
    Builder->>Hooks: Trigger phase2-completion hook
    Hooks->>Validator: Validate prototype, trigger validation
    Validator->>User: Deliver validation framework
```

### Parallel Quality Assurance
Each specialist subagent runs in its own QA chain:
- **Primary Agent Execution**: Core domain-specific work
- **Validation Specialist**: Quality and completeness verification
- **Test Runner**: Automated testing and verification

### Cross-Subagent Integration

#### Data Flow Between Subagents
1. **Analyzer → Builder**: Technical specifications and architecture decisions
2. **Builder → Validator**: Working prototype and implementation details
3. **Validator → Next Iteration**: Feedback and improvement recommendations

#### Shared Context Management
- **Universal Project Structure**: All subagents follow same directory conventions
- **Standardized Deliverables**: Consistent file formats and naming
- **Cross-Reference Linking**: Specifications reference implementation, tests reference features
- **Version Control**: Git-based tracking of all subagent outputs

## Hook Integration Points

### Phase Transition Hooks
- **pre-phase2-prototyping.sh**: Validates analysis completeness before build
- **pre-phase3-prototyping.sh**: Validates prototype functionality before validation
- **post-validation-prototyping.sh**: Processes validation results and recommendations

### Quality Gate Hooks  
- **pre-build-tech-validation.sh**: Ensures technology choices are feasible
- **post-prototype-quality-check.sh**: Validates code quality and performance standards
- **post-user-testing-analysis.sh**: Processes user feedback and metrics

### Continuous Integration Hooks
- **pre-commit-prototype-validation.sh**: Basic quality checks on prototype updates
- **post-deploy-prototype-monitoring.sh**: Sets up monitoring for deployed prototypes

## Command Integration

### Domain-Specific Commands
- **app-prototyping:analyze**: Invokes analyzer with project context
- **app-prototyping:build**: Invokes builder with analysis results
- **app-prototyping:validate**: Invokes validator with prototype context
- **app-prototyping:iterate**: Runs full analyze→build→validate cycle

### Workflow Commands
- **app-prototyping:start**: Initialize project and run analyzer
- **app-prototyping:status**: Check progress across all three phases
- **app-prototyping:deploy**: Deploy prototype for user testing
- **app-prototyping:report**: Generate comprehensive validation report

## Error Handling and Recovery

### Subagent Failure Patterns
- **Analysis Failures**: Insufficient sketch detail, unclear requirements
- **Build Failures**: Technology compatibility issues, missing dependencies
- **Validation Failures**: Testing framework setup issues, user recruitment problems

### Recovery Strategies
- **Context Enhancement**: Provide additional context and clarification
- **Technology Fallback**: Switch to alternative technology stack
- **Scope Adjustment**: Reduce prototype complexity for timeline constraints
- **Iterative Approach**: Break complex prototypes into smaller iterations

## Performance and Scaling

### Optimization Strategies
- **Parallel Execution**: Run QA chains simultaneously for faster completion
- **Context Caching**: Reuse analysis results across related prototypes
- **Template Utilization**: Leverage proven patterns for common scenarios
- **Progressive Enhancement**: Start with MVP, add features iteratively

### Scaling Patterns
- **Team Collaboration**: Multiple team members can work with different subagents
- **Portfolio Management**: Manage multiple prototypes with same architecture
- **Knowledge Accumulation**: Build domain expertise through repeated iterations
- **Process Refinement**: Continuously improve subagent effectiveness

---

This architecture enables rapid, high-quality prototype development through specialized subagents working in coordinated QA chains while maintaining consistency with the claude-projects framework standards.