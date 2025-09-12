# Sketch to Prototype User Guide

## Overview

This guide provides step-by-step instructions for transforming application sketches and conceptual ideas into working prototypes using the claude-projects app-prototyping domain. The process follows a structured 3-phase methodology optimized for speed and iteration.

## Prerequisites

### Required Tools
- **Claude Code**: Access to claude-projects framework
- **Sketching Tool**: Physical sketches, Figma, Sketch, or similar design tool
- **Development Environment**: Node.js, npm/yarn, Git
- **Image Capture**: Camera or screenshot capability for uploading sketches

### Recommended Preparation
- **Concept Clarity**: Basic understanding of app purpose and target users
- **Scope Definition**: Clear boundaries of what the prototype should demonstrate
- **Timeline Awareness**: Realistic expectations for 2-7 day prototype development
- **Technology Preferences**: General preferences for frameworks (React, Vue, etc.)

## Phase 1: From Sketch to Technical Specification

### Step 1: Project Initialization

#### Create New App Prototyping Project
```bash
# Navigate to claude-projects workspace
cd /path/to/claude-projects

# Initialize new prototype project
app-prototyping:start "your-app-name"

# This creates: projects/app-prototyping/your-app-name/
```

#### Setup Project Charter
```bash
# Navigate to project management directory
cd projects/app-prototyping/your-app-name/00-pm/

# Edit project charter with your app details
# File: 02-charter.md
```

**Charter Template**:
```markdown
# [Your App Name] Project Charter

## Vision
Transform [concept description] into working prototype for [target users]

## Success Criteria
- [ ] Core functionality demonstrated
- [ ] User flow validation completed  
- [ ] Technical feasibility proven
- [ ] [Specific app goals achieved]

## Timeline
- Analysis: [X days]
- Build: [Y days] 
- Validation: [Z days]

## Constraints
- Technology preferences: [frameworks, libraries]
- Platform targets: [web, mobile, desktop]
- Performance requirements: [specific needs]
```

### Step 2: Sketch Upload and Organization

#### Prepare Sketch Materials
Upload your sketches to the appropriate directory:

```bash
# Navigate to analysis directory
cd ../01-analyze/idea-sketches/

# Create organized subdirectories
mkdir -p ui-sketches user-flows feature-lists inspiration
```

**Sketch Organization Pattern**:
```
01-analyze/idea-sketches/
├── ui-sketches/           # Screen mockups and layouts
│   ├── home-screen.jpg    # Main application interface
│   ├── user-profile.png   # User account screens
│   ├── core-feature.pdf   # Primary functionality screens
│   └── navigation.svg     # Menu and navigation concepts
├── user-flows/            # Process and workflow diagrams
│   ├── onboarding-flow.png
│   ├── main-task-flow.jpg
│   └── error-scenarios.pdf
├── feature-lists/         # Written requirements and notes
│   ├── core-features.md   # Essential functionality
│   ├── nice-to-have.md    # Optional enhancements
│   └── technical-notes.md # Performance, security, integration needs
└── inspiration/           # Reference materials and competitors
    ├── competitor-apps/   # Screenshots of similar applications
    └── design-patterns/   # UI patterns and inspiration sources
```

#### Sketch Quality Guidelines

**Effective Sketches Include**:
- **Screen Labels**: Clear identification of each screen/view
- **User Actions**: Buttons, links, and interactive elements marked
- **Data Flow**: How information moves between screens
- **Content Areas**: Where dynamic content appears
- **Navigation Patterns**: How users move through the application

**Sketch Enhancement Tips**:
```markdown
## Screen Annotation Example

### Home Screen (home-screen.jpg)
- Header: App logo + user profile avatar
- Main content: Dashboard with key metrics/recent items
- Navigation: Bottom tab bar (Home, Search, Profile, Settings)
- Primary action: Large "+" button for main task creation
- Secondary actions: Filter/sort options in top-right

### User Flow Notes (main-task-flow.jpg)  
1. User taps "+" button from home screen
2. Modal opens with task creation form
3. User fills required fields + optional details
4. Tap "Save" → confirmation + return to home
5. New task appears in dashboard list
```

### Step 3: Technical Analysis with app-prototyping-analyzer

#### Invoke Analysis Subagent
```bash
# From project root directory
Task: app-prototyping-analyzer
Context: @/projects/app-prototyping/your-app-name/01-analyze/
Instructions: "Analyze uploaded sketches for [your-app-name]. Create technical specifications for [list key features]. Focus on [React/Vue/Angular] for rapid prototyping targeting [web/mobile/both]. Timeline: [X days]. Special requirements: [performance/accessibility/integration needs]."
```

**Detailed Instructions Template**:
```bash
Instructions: "Analyze uploaded sketches for mobile expense tracking app. Create technical specifications for:
- User authentication and profile management
- Expense entry with photo capture
- Category management and budgeting  
- Reporting and data visualization
- Data export functionality

Focus on React Native + Expo for rapid mobile prototyping targeting iOS and Android. Timeline: 5 days. 

Special requirements:
- Offline capability for expense entry
- Photo storage and compression
- Real-time budget notifications
- Export to CSV/PDF formats"
```

#### Review Analysis Outputs

The analyzer creates comprehensive technical documentation:

**Architecture Specification** (`01-analyze/technical-specs/architecture.md`):
- Component hierarchy and relationships
- Data model and state management approach
- API requirements and integration points
- Security considerations and authentication flow

**Technology Selection** (`01-analyze/technical-specs/technology-selection.md`):
- Framework choice with rationale (React Native + Expo)
- Component library recommendation (NativeBase)
- State management solution (Zustand)
- Backend services (Supabase for data + auth)
- Development and deployment tools

**Development Plan** (`01-analyze/prototype-plan.md`):
- Feature priority matrix (MVP vs nice-to-have)
- Implementation timeline with milestones
- Risk assessment and mitigation strategies
- Resource requirements and team allocation

### Step 4: Analysis Review and Iteration

#### Validate Technical Specifications
```bash
# Check analysis completeness
app-prototyping:status

# Review hook validation results
cat ops/validation/phase1-analysis-results.md
```

**Analysis Quality Checklist**:
- [ ] All sketched screens have component breakdowns
- [ ] Technology choices align with timeline and skill requirements
- [ ] Data model supports all identified features
- [ ] Security and performance considerations addressed
- [ ] Development plan is realistic and achievable

#### Request Analysis Refinements
If analysis needs adjustment:

```bash
Task: app-prototyping-analyzer  
Context: @/projects/app-prototyping/your-app-name/01-analyze/
Instructions: "Refine analysis focusing on [specific areas]. Adjust [technology/timeline/scope] based on [new constraints/requirements]. Update [specific documents] with [detailed changes needed]."
```

## Phase 2: From Specification to Working Prototype

### Step 5: Development Environment Setup

#### Pre-Build Validation
```bash
# Ensure analysis phase completion
cd projects/app-prototyping/your-app-name/

# Check phase transition readiness  
app-prototyping:status
```

The framework automatically validates:
- Required technical specifications exist
- Technology selections are feasible
- Development plan is complete
- No blocking issues in analysis phase

### Step 6: Prototype Development with app-prototyping-builder

#### Invoke Build Subagent
```bash
Task: app-prototyping-builder
Context: @/projects/app-prototyping/your-app-name/01-analyze/ @/projects/app-prototyping/your-app-name/02-build/
Instructions: "Build [your-app-name] prototype based on technical specifications. Implement [priority features list] using [selected technology stack]. Include [component library] integration and [specific functionality]. Target deployment to [platform/service] for user testing."
```

**Detailed Build Instructions**:
```bash
Instructions: "Build expense tracking mobile app prototype based on technical specifications. Implement:

Priority Features:
1. User authentication (email/password + social login)
2. Expense entry with camera integration  
3. Category management with budgets
4. Basic reporting dashboard
5. Data export functionality

Technology Stack:
- React Native + Expo for cross-platform mobile
- NativeBase for UI components
- Zustand for state management  
- Supabase for backend (database + auth + storage)
- Expo Camera for photo capture

Include NativeBase component library integration and offline-first data synchronization. Target deployment to Expo Go for initial user testing with TestFlight/Play Console later."
```

#### Monitor Build Progress

The builder creates a complete application structure:

**Component Development** (`02-build/components/`):
- Reusable UI components with consistent styling
- Form components with validation and error handling
- Navigation components matching sketched user flows
- Custom components for domain-specific functionality

**Application Pages** (`02-build/pages/`):
- Authentication screens (login, signup, password reset)
- Main application screens matching sketches
- Settings and profile management screens
- Help and onboarding screens

**Services and Integration** (`02-build/services/`):
- API integration layers
- Authentication and user management
- Data synchronization and offline support
- File upload and media handling

**Configuration and Deployment** (`02-build/config/`):
- Environment configuration for development/testing/production
- Build scripts and deployment configurations
- Testing setup and continuous integration
- Documentation for setup and deployment

### Step 7: Prototype Testing and Refinement

#### Local Development Setup
```bash
# Navigate to prototype application
cd 02-build/prototype-app/

# Install dependencies and start development server
npm install
npm start

# For mobile: scan QR code with Expo Go
# For web: open localhost in browser
```

#### Basic Functionality Validation
```bash
# Run automated tests
npm test

# Run build process to catch any errors
npm run build

# Check for common issues
npm run lint
```

#### Initial User Testing Setup
```bash
# Deploy to testing platform
app-prototyping:deploy

# This creates shareable testing URL/QR code
```

## Phase 3: From Prototype to Validated Concept

### Step 8: Validation Framework Setup

#### Invoke Validation Subagent
```bash
Task: app-prototyping-validator
Context: @/projects/app-prototyping/your-app-name/02-build/ @/projects/app-prototyping/your-app-name/03-validate/
Instructions: "Create validation framework for [your-app-name]. Implement automated testing for [core features] and user testing scenarios for [target user personas]. Set up analytics tracking for [key metrics]. Include feedback collection for [specific validation questions]."
```

**Validation Instructions Template**:
```bash
Instructions: "Create validation framework for expense tracking app. Implement:

Automated Testing:
- Unit tests for expense calculation logic
- Integration tests for Supabase data sync
- E2E tests for complete user workflows (add expense → categorize → view report)
- Performance tests for photo upload and processing

User Testing Scenarios:  
- New user onboarding and first expense entry
- Budget setup and category management
- Photo capture and expense details workflow
- Report generation and data export
- Offline usage and synchronization

Analytics Tracking:
- User registration and retention rates
- Feature adoption (photo capture, budgets, reports)
- Task completion rates for core workflows
- Error rates and user drop-off points

Feedback Collection:
- Post-task satisfaction surveys
- Feature usefulness ratings
- Comparison to existing expense tracking apps
- Pain points and improvement suggestions"
```

### Step 9: User Testing Execution

#### Remote User Testing Setup

**Recruit Test Participants**:
```markdown
## User Testing Participant Criteria

### Primary Persona: Budget-Conscious Professionals
- Age: 25-45  
- Income: $40k-$100k
- Current expense tracking: Manual or basic apps
- Technology comfort: Moderate to high
- Recruitment: Social media, professional networks

### Secondary Persona: Small Business Owners
- Business type: Freelancer, consultant, small retail
- Expense tracking needs: Business + personal separation
- Current tools: Spreadsheets or accounting software
- Pain points: Time-consuming data entry, receipt organization
```

**User Testing Sessions**:
```markdown
## Remote User Testing Protocol

### Session Structure (45 minutes)
1. Welcome and context (5 min)
2. Background questions (5 min)  
3. Task scenarios (30 min)
4. Feedback interview (5 min)

### Task Scenarios
1. **Onboarding**: Sign up and set up first budget category
2. **Core Workflow**: Add expense with photo and categorization
3. **Data Review**: View spending report and identify trends
4. **Advanced Feature**: Export data or modify budget settings

### Success Metrics
- Task completion rate >80%
- Average task completion time <3 minutes
- User satisfaction rating >4/5
- Feature discoverability >90%
```

#### In-Person User Testing Alternative

**Local Testing Setup**:
```bash
# Set up local testing environment
cd 02-build/prototype-app/
npm start

# Create testing observation sheet
cp 03-validate/user-testing/observation-template.md session-notes.md

# Prepare test devices with prototype installed
```

### Step 10: Data Analysis and Iteration Planning

#### Analytics Review
```bash
# Generate analytics report
app-prototyping:report

# Review key metrics
cd 03-validate/analytics/
cat usage-report.md
```

**Key Metrics to Analyze**:
- **User Engagement**: Session duration, return visits, feature usage
- **Task Completion**: Success rates for core workflows
- **Performance**: Load times, error rates, crash frequency
- **Conversion**: Registration to active user rates

#### User Feedback Synthesis
```markdown
## User Feedback Summary Template

### Positive Feedback Themes (mentioned by 3+ users)
1. "Photo capture makes expense entry much faster"
2. "Budget warnings help me stay on track"
3. "Clean design is easy to understand"

### Pain Points Identified (mentioned by 3+ users)  
1. "Categorization takes too many taps"
2. "Report filtering is confusing"
3. "Offline sync doesn't work reliably"

### Feature Requests (mentioned by 2+ users)
1. Receipt OCR for automatic expense details
2. Recurring expense templates
3. Shared budgets for families/teams

### Priority Improvements
1. **High Priority**: Fix offline sync reliability
2. **Medium Priority**: Streamline categorization workflow
3. **Low Priority**: Add advanced reporting filters
```

#### Iteration Planning
```bash
# Plan next iteration based on findings
cd 00-pm/05-sprints/
mkdir sprint-04
cp ../SPRINT-TEMPLATE.md sprint-04/01-planning.md

# Edit planning document with improvement priorities
```

**Next Iteration Focus Areas**:
```markdown
## Sprint 4: User Feedback Integration

### Objectives
- [ ] Fix critical user experience issues
- [ ] Implement high-value feature requests  
- [ ] Improve prototype performance and reliability

### Backlog Items
1. **Offline Sync Fix** (High Priority - 2 days)
   - Debug synchronization issues
   - Add user feedback for sync status
   - Test edge cases (airplane mode, poor connection)

2. **Streamlined Categorization** (Medium Priority - 1 day)
   - Reduce taps required for expense categorization
   - Add smart categorization suggestions
   - Improve category management UI

3. **Advanced Reports** (Low Priority - 1 day)  
   - Add date range filtering
   - Improve report visualization
   - Add export format options
```

## Advanced Techniques

### Rapid Iteration Patterns

#### A/B Testing Integration
```bash
# Set up A/B testing for specific features
Task: app-prototyping-validator
Context: @/projects/app-prototyping/your-app-name/03-validate/
Instructions: "Set up A/B testing for [specific feature variations]. Track [conversion metrics] across variants. Implement [traffic split strategy] for [duration period]."
```

#### Performance Optimization Workflow
```bash
# Identify performance bottlenecks  
cd 03-validate/analytics/
lighthouse-ci collect --url="[your-prototype-url]"

# Implement optimizations in build phase
cd ../02-build/prototype-app/
# Make performance improvements

# Re-test and compare metrics
lighthouse-ci compare --baseline="previous-audit.json"
```

### Multi-Platform Prototyping

#### Web + Mobile Approach
```bash
# Create responsive web version
Task: app-prototyping-builder
Context: @/projects/app-prototyping/your-app-name/02-build/
Instructions: "Create responsive web version of mobile prototype. Maintain feature parity while optimizing for desktop/tablet interfaces. Use [Next.js/Nuxt.js] with [Tailwind CSS] for rapid responsive development."

# Test across devices and browsers  
cd 03-validate/test-suites/
cypress run --browser chrome,firefox,edge
```

#### Progressive Web App Enhancement
```javascript
// Add PWA capabilities to existing prototype
// 02-build/prototype-app/public/manifest.json
{
  "name": "Your App Name",
  "short_name": "YourApp",
  "description": "Brief description of your prototype",
  "start_url": "/",
  "display": "standalone",
  "theme_color": "#000000",
  "background_color": "#ffffff",
  "icons": [
    {
      "src": "icon-192.png",
      "sizes": "192x192",
      "type": "image/png"
    }
  ]
}
```

## Troubleshooting Common Issues

### Sketch Analysis Issues

**Problem**: Analyzer can't interpret hand-drawn sketches
**Solution**: 
- Add written annotations explaining screen elements
- Create digital versions using Figma/Sketch
- Include user flow diagrams with step-by-step explanations

**Problem**: Technology recommendations don't match requirements
**Solution**:
- Provide more specific technology constraints in instructions
- Include performance and platform requirements clearly
- Reference similar applications and their technology choices

### Build Phase Issues

**Problem**: Prototype doesn't match original sketch vision
**Solution**:
- Review technical specifications for accuracy
- Provide additional sketch details or clarifications
- Iterate with builder using specific visual feedback

**Problem**: Development timeline exceeded
**Solution**:
- Reduce prototype scope to core functionality only
- Switch to simpler technology stack (Create React App vs Next.js)
- Focus on user flow validation rather than visual polish

### Validation Issues

**Problem**: User testing reveals fundamental usability issues
**Solution**:
- Prioritize critical user experience fixes
- Simplify user flows and reduce cognitive load
- Test with smaller feature set to validate core concept

**Problem**: Low user engagement in testing
**Solution**:
- Improve participant recruitment and motivation
- Shorten testing sessions and focus on key tasks
- Provide clearer context for prototype purpose and stage

---

This guide enables rapid transformation from conceptual sketches to validated working prototypes using the claude-projects framework's structured approach and specialized tooling.