# App Prototyping Best Practices

## Philosophy: Speed, Quality, and Learning

The app-prototyping domain is optimized for rapid iteration cycles that maximize learning while maintaining quality standards. These best practices represent patterns learned from successful prototype development within the claude-projects framework.

## Core Principles

### 1. Prototype for Learning, Not Perfection
**Goal**: Validate core hypotheses quickly rather than build production-ready applications
**Practice**: Focus on user workflows and functionality over visual polish
**Framework Integration**: Use framework's phase-based structure to maintain scope discipline

### 2. Technology Selection for Velocity
**Goal**: Choose tools that accelerate development rather than optimize for scale
**Practice**: Prioritize familiar technologies and comprehensive ecosystems
**Framework Integration**: Document technology rationale for future iteration cycles

### 3. Validation-Driven Development
**Goal**: Every prototype feature should be designed to test specific hypotheses
**Practice**: Define success criteria and measurement methods before building
**Framework Integration**: Use validation phase to guide next iteration priorities

### 4. Iterative Scope Management
**Goal**: Maintain rapid iteration cycles through disciplined scope control
**Practice**: Build MVP first, add features based on user feedback
**Framework Integration**: Use sprint structure to manage scope creep and timeline pressure

## Phase-Specific Best Practices

## Phase 1: Analysis Best Practices

### Sketch Preparation Excellence

#### High-Quality Sketch Practices
```markdown
## Effective Sketch Checklist

### Visual Elements
- [ ] Screen elements labeled clearly
- [ ] User actions indicated with arrows/annotations
- [ ] Content areas marked with placeholder text
- [ ] Interactive elements (buttons, links) highlighted
- [ ] Navigation patterns shown across screens

### Functional Documentation
- [ ] User flows documented step-by-step
- [ ] Data requirements specified for each screen
- [ ] Error states and edge cases considered
- [ ] Performance requirements noted (load times, offline needs)
- [ ] Integration points identified (APIs, third-party services)

### Context Information
- [ ] Target user personas defined
- [ ] Platform preferences specified (mobile/web/both)
- [ ] Timeline constraints documented
- [ ] Success criteria established
- [ ] Competitive context provided
```

#### Technology Selection Strategy

**Decision Framework**:
```mermaid
graph TD
    Start[Project Requirements] --> Platform{Platform Target?}
    
    Platform -->|Mobile| Mobile[React Native + Expo]
    Platform -->|Web| Web[React/Vue/Next.js]
    Platform -->|Both| Universal[Next.js + React Native]
    
    Mobile --> Speed{Development Speed Priority?}
    Web --> Speed
    Universal --> Speed
    
    Speed -->|Maximum| Rapid[CRA + Material-UI]
    Speed -->|Balanced| Standard[Next.js + Tailwind]
    Speed -->|Custom| Advanced[Custom Stack]
    
    Rapid --> Validate[Validate with Team]
    Standard --> Validate
    Advanced --> Validate
```

**Technology Selection Principles**:

1. **Maximize Team Familiarity**: Choose technologies team already knows
2. **Optimize for Iteration Speed**: Prioritize hot reload, good dev tools
3. **Minimize Configuration Overhead**: Use opinionated frameworks with sensible defaults
4. **Plan for Easy Deployment**: Select technologies with straightforward hosting options

#### Risk Assessment and Mitigation

**Common Technical Risks**:
```markdown
## Risk Assessment Template

### High-Risk Items (Likely to block progress)
| Risk | Impact | Probability | Mitigation Strategy |
|------|--------|-------------|-------------------|
| Complex authentication integration | 2-3 days delay | High | Use Auth0 or Supabase auth |
| Real-time data synchronization | Major complexity | Medium | Start with polling, add websockets later |
| Cross-platform mobile issues | Platform-specific bugs | Medium | Test on both platforms early |

### Medium-Risk Items (May slow progress)
| Risk | Impact | Probability | Mitigation Strategy |
|------|--------|-------------|-------------------|  
| Third-party API limitations | Feature scope reduction | Medium | Have backup API options |
| Performance with large datasets | User experience degradation | Low | Implement pagination and caching |
| Browser compatibility issues | Testing complexity | Low | Define minimum browser support |
```

### Phase 2: Build Best Practices

#### Component-Driven Development

**Organization Strategy**:
```
02-build/components/
├── common/              # Universal components (Button, Input, Modal)
│   ├── Button/
│   │   ├── Button.jsx
│   │   ├── Button.test.js
│   │   ├── Button.stories.js
│   │   └── index.js
├── layout/              # Layout components (Header, Sidebar, Footer)  
├── feature/             # Domain-specific components
│   ├── UserProfile/
│   ├── ExpenseForm/
│   └── ReportDashboard/
└── index.js            # Component library exports
```

**Component Quality Standards**:
```javascript
// Example: High-quality prototype component
import React from 'react';
import PropTypes from 'prop-types';

const Button = ({ 
  children, 
  variant = 'primary', 
  size = 'medium',
  loading = false,
  disabled = false,
  onClick,
  ...props 
}) => {
  return (
    <button
      className={`btn btn-${variant} btn-${size}`}
      disabled={disabled || loading}
      onClick={onClick}
      {...props}
    >
      {loading ? <Spinner size="small" /> : children}
    </button>
  );
};

Button.propTypes = {
  children: PropTypes.node.isRequired,
  variant: PropTypes.oneOf(['primary', 'secondary', 'danger']),
  size: PropTypes.oneOf(['small', 'medium', 'large']),
  loading: PropTypes.bool,
  disabled: PropTypes.bool,
  onClick: PropTypes.func
};

export default Button;
```

#### Rapid Development Techniques

**Code Generation Patterns**:
```bash
# Use Plop.js for component generation
npm install --save-dev plop

# .plopfile.js - Component generator
module.exports = function (plop) {
  plop.setGenerator('component', {
    description: 'Create a new React component',
    prompts: [
      {
        type: 'input',
        name: 'name',
        message: 'Component name:'
      },
      {
        type: 'list',
        name: 'type',
        message: 'Component type:',
        choices: ['common', 'layout', 'feature']
      }
    ],
    actions: [
      {
        type: 'add',
        path: 'src/components/{{type}}/{{pascalCase name}}/{{pascalCase name}}.jsx',
        templateFile: 'templates/component.hbs'
      },
      {
        type: 'add',
        path: 'src/components/{{type}}/{{pascalCase name}}/{{pascalCase name}}.test.js',
        templateFile: 'templates/component.test.hbs'
      }
    ]
  });
};

# Generate component quickly
npx plop component
```

**API Integration Patterns**:
```javascript
// Service layer for consistent API integration
class ApiService {
  constructor(baseURL) {
    this.baseURL = baseURL;
    this.headers = {
      'Content-Type': 'application/json'
    };
  }

  async request(endpoint, options = {}) {
    const url = `${this.baseURL}${endpoint}`;
    const config = {
      headers: this.headers,
      ...options
    };

    try {
      const response = await fetch(url, config);
      
      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }
      
      return await response.json();
    } catch (error) {
      console.error('API request failed:', error);
      throw error;
    }
  }

  async get(endpoint) {
    return this.request(endpoint);
  }

  async post(endpoint, data) {
    return this.request(endpoint, {
      method: 'POST',
      body: JSON.stringify(data)
    });
  }
}

// Usage in components
const api = new ApiService(process.env.REACT_APP_API_URL);

const useUserData = (userId) => {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get(`/users/${userId}`)
      .then(setUser)
      .catch(console.error)
      .finally(() => setLoading(false));
  }, [userId]);

  return { user, loading };
};
```

#### Performance Optimization for Prototypes

**Essential Performance Practices**:
```javascript
// 1. Lazy loading for routes
const Dashboard = lazy(() => import('../pages/Dashboard'));
const Profile = lazy(() => import('../pages/Profile'));

// 2. Image optimization
const OptimizedImage = ({ src, alt, ...props }) => {
  return (
    <img
      src={src}
      alt={alt}
      loading="lazy"
      style={{ maxWidth: '100%', height: 'auto' }}
      {...props}
    />
  );
};

// 3. Memoized expensive calculations
const ExpenseReport = ({ expenses }) => {
  const totalExpenses = useMemo(() => {
    return expenses.reduce((sum, expense) => sum + expense.amount, 0);
  }, [expenses]);

  const categorySummary = useMemo(() => {
    return expenses.reduce((acc, expense) => {
      acc[expense.category] = (acc[expense.category] || 0) + expense.amount;
      return acc;
    }, {});
  }, [expenses]);

  return (
    <div>
      <h2>Total: ${totalExpenses}</h2>
      <CategoryChart data={categorySummary} />
    </div>
  );
};

// 4. Virtual scrolling for large lists (react-window)
import { FixedSizeList as List } from 'react-window';

const VirtualizedExpenseList = ({ expenses }) => {
  const Row = ({ index, style }) => (
    <div style={style}>
      <ExpenseItem expense={expenses[index]} />
    </div>
  );

  return (
    <List
      height={400}
      itemCount={expenses.length}
      itemSize={80}
      itemData={expenses}
    >
      {Row}
    </List>
  );
};
```

### Phase 3: Validation Best Practices

#### User Testing Excellence

**Session Planning Template**:
```markdown
## User Testing Session Plan

### Objectives (2-3 maximum)
1. Validate core user flow completion rate
2. Identify major usability friction points
3. Measure user satisfaction with key features

### Participant Profile
- **Primary persona**: [specific user type]
- **Experience level**: [relevant experience]
- **Technology comfort**: [device/platform familiarity]
- **Recruitment method**: [where to find participants]

### Tasks (3-5 maximum)
1. **Registration/Onboarding** (5 minutes)
   - Success criteria: Complete account setup
   - Key observations: Confusion points, completion rate

2. **Core Feature Usage** (15 minutes)  
   - Success criteria: Complete primary task successfully
   - Key observations: Task completion time, error recovery

3. **Secondary Feature** (10 minutes)
   - Success criteria: Discover and use additional functionality
   - Key observations: Feature discoverability, usefulness perception

### Data Collection Focus
- **Quantitative**: Completion rates, task duration, error frequency
- **Qualitative**: User satisfaction, confusion points, feature requests
- **Behavioral**: Navigation patterns, help-seeking behavior, recovery strategies
```

**Remote Testing Setup**:
```javascript
// Simple feedback collection widget
const FeedbackWidget = () => {
  const [feedback, setFeedback] = useState({ rating: 0, comment: '' });
  const [isSubmitted, setIsSubmitted] = useState(false);

  const submitFeedback = async () => {
    await fetch('/api/feedback', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        ...feedback,
        timestamp: Date.now(),
        userAgent: navigator.userAgent,
        page: window.location.pathname
      })
    });
    setIsSubmitted(true);
  };

  if (isSubmitted) {
    return <div className="feedback-thanks">Thank you for your feedback!</div>;
  }

  return (
    <div className="feedback-widget">
      <h3>How was this feature?</h3>
      <StarRating value={feedback.rating} onChange={(rating) => setFeedback({...feedback, rating})} />
      <textarea
        placeholder="Tell us about your experience..."
        value={feedback.comment}
        onChange={(e) => setFeedback({...feedback, comment: e.target.value})}
      />
      <button onClick={submitFeedback}>Send Feedback</button>
    </div>
  );
};
```

#### Analytics Implementation

**Essential Metrics Tracking**:
```javascript
// Analytics service for prototypes
class PrototypeAnalytics {
  constructor() {
    this.events = [];
    this.sessionStart = Date.now();
  }

  track(event, properties = {}) {
    const eventData = {
      event,
      properties: {
        ...properties,
        timestamp: Date.now(),
        sessionDuration: Date.now() - this.sessionStart,
        userAgent: navigator.userAgent,
        viewport: {
          width: window.innerWidth,
          height: window.innerHeight
        }
      }
    };

    this.events.push(eventData);
    
    // Send to analytics service
    this.sendEvent(eventData);
  }

  async sendEvent(eventData) {
    try {
      await fetch('/api/analytics', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(eventData)
      });
    } catch (error) {
      console.warn('Analytics tracking failed:', error);
    }
  }

  // Helper methods for common events
  trackPageView(page) {
    this.track('page_view', { page });
  }

  trackUserAction(action, element, context = {}) {
    this.track('user_action', { action, element, ...context });
  }

  trackTaskCompletion(task, duration, success) {
    this.track('task_completion', { task, duration, success });
  }

  trackError(error, context = {}) {
    this.track('error', { 
      message: error.message, 
      stack: error.stack,
      ...context 
    });
  }
}

// Usage in React components
const analytics = new PrototypeAnalytics();

const ExpenseForm = () => {
  const [formData, setFormData] = useState({});
  const [startTime] = useState(Date.now());

  const handleSubmit = async (e) => {
    e.preventDefault();
    
    try {
      await submitExpense(formData);
      analytics.trackTaskCompletion(
        'create_expense', 
        Date.now() - startTime,
        true
      );
    } catch (error) {
      analytics.trackError(error, { context: 'expense_creation' });
    }
  };

  useEffect(() => {
    analytics.trackPageView('expense_form');
  }, []);

  return (
    <form onSubmit={handleSubmit}>
      <input 
        type="number"
        placeholder="Amount"
        onChange={(e) => {
          analytics.trackUserAction('input_change', 'amount_field');
          setFormData({...formData, amount: e.target.value});
        }}
      />
      <button type="submit">Save Expense</button>
    </form>
  );
};
```

## Quality Assurance Integration

### Automated Testing Strategy

**Test Pyramid for Prototypes**:
```javascript
// Unit tests (70% of tests) - Fast feedback on component logic
import { render, screen, fireEvent } from '@testing-library/react';
import Button from './Button';

describe('Button Component', () => {
  test('renders with correct text', () => {
    render(<Button>Click me</Button>);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick when clicked', () => {
    const handleClick = jest.fn();
    render(<Button onClick={handleClick}>Click me</Button>);
    fireEvent.click(screen.getByText('Click me'));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('shows loading state', () => {
    render(<Button loading>Click me</Button>);
    expect(screen.getByRole('button')).toBeDisabled();
    expect(screen.getByTestId('spinner')).toBeInTheDocument();
  });
});

// Integration tests (20% of tests) - API and data flow validation
describe('Expense Creation Flow', () => {
  test('creates expense and updates list', async () => {
    render(<ExpenseApp />);
    
    // Fill form
    fireEvent.change(screen.getByLabelText('Amount'), { target: { value: '25.50' } });
    fireEvent.change(screen.getByLabelText('Category'), { target: { value: 'Food' } });
    
    // Submit
    fireEvent.click(screen.getByText('Save Expense'));
    
    // Wait for API call and UI update
    await waitFor(() => {
      expect(screen.getByText('$25.50 - Food')).toBeInTheDocument();
    });
  });
});

// E2E tests (10% of tests) - Critical user flows
describe('Complete User Journey', () => {
  test('user can register, create expense, and view report', () => {
    cy.visit('/register');
    cy.get('[data-testid=email]').type('user@test.com');
    cy.get('[data-testid=password]').type('password123');
    cy.get('[data-testid=register-btn]').click();
    
    // Should redirect to dashboard
    cy.url().should('include', '/dashboard');
    
    // Create expense
    cy.get('[data-testid=add-expense]').click();
    cy.get('[data-testid=amount]').type('50.00');
    cy.get('[data-testid=category]').select('Transportation');
    cy.get('[data-testid=save]').click();
    
    // Verify expense appears
    cy.contains('$50.00 - Transportation').should('be.visible');
    
    // Check report
    cy.get('[data-testid=reports-tab]').click();
    cy.contains('Transportation: $50.00').should('be.visible');
  });
});
```

### Code Quality Standards

**ESLint Configuration for Prototypes**:
```javascript
// .eslintrc.js - Balanced rules for rapid development
module.exports = {
  extends: [
    'react-app',
    'react-app/jest'
  ],
  rules: {
    // Enforce good practices without being too strict
    'no-unused-vars': 'warn',
    'no-console': 'warn',
    'react/prop-types': 'warn',
    'react/no-unescaped-entities': 'warn',
    
    // Disable rules that slow down prototyping
    'no-debugger': 'warn', // Allow debugger in development
    'react/jsx-no-target-blank': 'warn', // Warn instead of error
    
    // Accessibility rules (important for user testing)
    'jsx-a11y/alt-text': 'error',
    'jsx-a11y/aria-role': 'error',
    'jsx-a11y/no-autofocus': 'warn'
  }
};
```

**Prettier Configuration**:
```javascript
// .prettierrc - Consistent formatting without debates
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 100,
  "tabWidth": 2,
  "useTabs": false
}
```

## Deployment and Sharing

### Prototype Deployment Strategy

**Development → Testing → Demo Pipeline**:
```yaml
# .github/workflows/prototype-deploy.yml
name: Prototype Deployment

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'
      
      - name: Install dependencies
        run: npm ci
      
      - name: Run tests
        run: npm test -- --coverage --watchAll=false
      
      - name: Build for production
        run: npm run build
      
      - name: Deploy to Netlify
        uses: netlify/actions/cli@master
        with:
          args: deploy --prod --dir=build
        env:
          NETLIFY_SITE_ID: ${{ secrets.NETLIFY_SITE_ID }}
          NETLIFY_AUTH_TOKEN: ${{ secrets.NETLIFY_AUTH_TOKEN }}
```

**Environment Configuration**:
```javascript
// Environment-specific configurations
const config = {
  development: {
    apiUrl: 'http://localhost:3001/api',
    analytics: false,
    debug: true
  },
  testing: {
    apiUrl: 'https://api-staging.yourprototype.com',
    analytics: true,
    debug: false
  },
  production: {
    apiUrl: 'https://api.yourprototype.com',
    analytics: true,
    debug: false
  }
};

export default config[process.env.NODE_ENV || 'development'];
```

## Iteration and Scaling Patterns

### Rapid Iteration Workflow

**Weekly Iteration Cycle**:
```markdown
## Week 1: Build and Test
Monday-Tuesday: Implement priority features
Wednesday-Thursday: Internal testing and refinement  
Friday: User testing session + feedback analysis

## Week 2: Iterate and Validate
Monday: Implement high-priority improvements
Tuesday-Wednesday: Extended user testing
Thursday: Data analysis and next iteration planning
Friday: Stakeholder demo and feedback collection

## Week 3: Scale or Pivot Decision
Analyze cumulative data and decide:
- Continue iterating on current approach
- Pivot to different user segment or use case
- Scale successful prototype toward production
```

### Knowledge Accumulation Strategy

**Component Library Evolution**:
```
99-research/design-patterns/
├── successful-patterns/
│   ├── form-validation-patterns.md
│   ├── data-visualization-components.md
│   └── mobile-navigation-solutions.md
├── failed-experiments/
│   ├── complex-onboarding-flows.md
│   └── feature-heavy-dashboards.md
└── user-feedback-themes/
    ├── accessibility-requirements.md
    ├── performance-expectations.md
    └── feature-request-patterns.md
```

**Cross-Project Pattern Recognition**:
```markdown
## Pattern: Mobile Form Optimization

### Context
Multiple mobile prototypes struggled with form completion rates

### Solution Pattern
1. Single-input screens for complex forms
2. Progress indicators for multi-step processes
3. Smart defaults and auto-completion
4. Clear error messaging with correction guidance

### Implementation Template
```javascript
const MobileFormStep = ({ step, totalSteps, onNext, children }) => (
  <div className="mobile-form-step">
    <ProgressBar current={step} total={totalSteps} />
    <div className="form-content">{children}</div>
    <ContinueButton onClick={onNext} />
  </div>
);
```

### Validation Results
- 40% improvement in form completion rates
- 60% reduction in user drop-off during registration
- 25% decrease in form-related user support requests

### Reuse Across Projects
✅ E-commerce checkout flow
✅ User onboarding sequences  
✅ Data collection forms
❌ Simple login forms (unnecessarily complex)
```

This comprehensive set of best practices enables rapid, high-quality prototype development while building reusable knowledge and patterns for future projects.