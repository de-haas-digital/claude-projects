# Lean Canvas API Reference

**Complete command documentation with parameters, examples, and integration patterns**

## Table of Contents

1. [Command Overview](#command-overview)
2. [Core Commands](#core-commands)
3. [Advanced Commands](#advanced-commands)
4. [Parameter Reference](#parameter-reference)
5. [Integration Patterns](#integration-patterns)
6. [Error Handling](#error-handling)
7. [Examples Library](#examples-library)

## Command Overview

The lean-canvas domain provides six specialized commands for systematic business model development. All commands integrate seamlessly with the framework's hook system and provide optional deep-research integration.

### Command Categories

```yaml
Creation Commands:
  - canvas-create: Initialize new canvas projects

Validation Commands:
  - canvas-validate: Test canvas hypotheses

Research Commands:
  - canvas-research: Deep research for canvas segments

Evolution Commands:
  - canvas-iterate: Evidence-based canvas updates
  - canvas-pivot: Strategic direction changes

Analysis Commands:
  - canvas-compare: Multi-canvas insights
```

### Universal Parameters

All commands support these framework-level parameters:

```yaml
Global Parameters:
  --debug: Enable debug mode with verbose logging
  --dry-run: Preview command execution without changes
  --verbose: Increase output detail level
  --quiet: Suppress non-essential output
  --help: Display command-specific help

Integration Parameters:
  --with-validation: Auto-trigger validation after execution
  --research-integration: Enable deep-research delegation
  --quality-gates: Enable hook-based quality assurance
```

## Core Commands

### canvas-create

**Purpose**: Initialize new LEAN canvas project with guided workflow

```yaml
Command: canvas-create
Agent: lean-canvas-creator
Category: Creation
Priority: High (required for all canvas work)
```

#### Syntax
```bash
/command canvas-create <project_name> [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `project_name` | string | Yes | - | Unique project identifier |
| `--research-level` | enum | No | light | Research depth configuration |
| `--time-box` | integer | No | 60 | Maximum minutes for creation |
| `--template` | string | No | standard | Canvas template type |
| `--validation-setup` | boolean | No | true | Auto-setup validation framework |

#### Research Levels

```yaml
light:
  Duration: 30-60 minutes
  Sources: WebSearch only
  Evidence: Basic market validation
  Use Case: Rapid ideation, early exploration

standard:
  Duration: 1-2 hours
  Sources: WebSearch + targeted deep-research
  Evidence: Enhanced validation with research backing
  Use Case: Business planning, investor preparation

deep:
  Duration: Multi-day
  Sources: Comprehensive deep-research integration
  Evidence: Full evidence chains and analysis
  Use Case: Strategic decisions, market entry
```

#### Examples

**Basic Canvas Creation**:
```bash
# Quick canvas for rapid ideation
/command canvas-create food-delivery-app

# Creates:
# - projects/lean-canvas/food-delivery-app/
# - Complete 5-phase directory structure
# - Initial canvas template
# - Basic validation framework
```

**Standard Canvas with Research**:
```bash
# Enhanced canvas with targeted research
/command canvas-create fintech-lending --research-level=standard --time-box=120

# Creates:
# - Full project structure
# - Research-backed canvas development
# - Enhanced validation experiments
# - Evidence integration framework
```

**Deep Research Canvas**:
```bash
# Comprehensive research-backed canvas
/command canvas-create healthcare-ai --research-level=deep --template=b2b

# Creates:
# - Complete research project integration
# - Evidence-backed assumptions throughout
# - Strategic decision support framework
# - Investor-ready documentation
```

#### Project Structure Created

```yaml
projects/lean-canvas/{project_name}/
├── 00-pm/                     # Project management
│   ├── charter.md            # Project overview and goals
│   ├── requirements.md       # Business requirements
│   └── status.md             # Current project status
├── 01-hypothesis/             # Problem-solution hypotheses
│   ├── problem-definition.md
│   ├── solution-concepts.md
│   └── initial-assumptions.md
├── 02-canvas/                 # Canvas iterations
│   ├── v1-initial-canvas.md
│   └── current-canvas.md     # → points to latest
├── 03-validation/             # Testing and feedback
│   ├── experiments/
│   ├── interviews/
│   └── metrics/
├── 04-iteration/              # Refinements and pivots
│   ├── learning-log.md
│   ├── pivot-analysis.md
│   └── evolution-history.md
└── 99-research/               # Customer research
    ├── market-analysis.md
    ├── competitive-landscape.md
    └── deep-research/         # Deep-research integration
```

#### Integration Patterns

```bash
# Framework integration example
/command canvas-create startup-idea --research-level=standard --with-validation

# Automatic integrations:
# 1. Hook system validates project structure
# 2. Deep-research agents provide market data
# 3. Validation framework sets up experiments
# 4. Quality gates ensure methodology compliance
```

### canvas-validate

**Purpose**: Comprehensive canvas validation and testing workflow

```yaml
Command: canvas-validate
Agent: lean-canvas-validator
Category: Validation
Priority: High (critical for evidence-based development)
```

#### Syntax
```bash
/command canvas-validate [validation_type] [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `validation_type` | enum | No | all | Focus area for validation |
| `--with-research` | boolean | No | false | Enable research integration |
| `--research-depth` | enum | No | light | Research rigor level |
| `--sample-size` | integer | No | 10 | Target interview/survey count |
| `--confidence-level` | float | No | 0.8 | Statistical confidence target |
| `--parallel-experiments` | boolean | No | true | Run experiments simultaneously |

#### Validation Types

```yaml
problem:
  Focus: Problem-solution fit validation
  Methods: Customer interviews, problem ranking
  Metrics: Problem resonance, urgency, frequency
  Duration: 1-2 weeks
  Sample: 5-15 potential customers

solution:
  Focus: Solution effectiveness testing
  Methods: Prototypes, mockups, feature testing
  Metrics: Solution preference, usability, value perception
  Duration: 1-3 weeks
  Sample: 8-20 target users

customer:
  Focus: Customer segment validation
  Methods: Segment interviews, persona validation
  Metrics: Segment homogeneity, accessibility, size
  Duration: 2-4 weeks
  Sample: 10-30 across segments

market:
  Focus: Market opportunity validation
  Methods: Market research, competitive analysis
  Metrics: Market size, growth, competitive positioning
  Duration: 1-4 weeks
  Sample: Research-based evidence

business-model:
  Focus: Revenue and cost model testing
  Methods: Pricing interviews, cost analysis
  Metrics: Willingness to pay, cost structure validation
  Duration: 2-6 weeks
  Sample: 15-50 potential customers

all:
  Focus: Comprehensive canvas validation
  Methods: All above methods in systematic sequence
  Metrics: Overall canvas strength and evidence
  Duration: 4-12 weeks
  Sample: Combined across all validation types
```

#### Examples

**Problem Validation**:
```bash
# Focus on problem-solution fit
/command canvas-validate problem --sample-size=12

# Executes:
# 1. Design problem validation experiments
# 2. Create customer interview guides
# 3. Set up metrics tracking
# 4. Generate validation report with insights
```

**Comprehensive Validation with Research**:
```bash
# Full canvas validation with research backing
/command canvas-validate all --with-research --research-depth=standard --sample-size=25

# Executes:
# 1. Parallel validation across all segments
# 2. Deep-research integration for market data
# 3. Statistical analysis of results
# 4. Evidence-based recommendations
```

**Solution Testing**:
```bash
# Test solution effectiveness with prototypes
/command canvas-validate solution --parallel-experiments --confidence-level=0.85

# Executes:
# 1. Multiple solution variants testing
# 2. A/B testing frameworks
# 3. User experience validation
# 4. Feature prioritization based on feedback
```

#### Validation Framework

```yaml
Build-Measure-Learn Integration:
  Build: Design experiments based on hypotheses
  Measure: Execute validation with proper sampling
  Learn: Analyze results and generate insights

Customer Development:
  Discovery: Problem and customer interviews
  Validation: Solution and business model testing
  Efficiency: Scale validation processes
  Company Building: Growth validation

Evidence Collection:
  Quantitative: Surveys, metrics, conversion rates
  Qualitative: Interviews, observations, feedback
  Behavioral: User testing, prototype interactions
  Market: Research data, competitive analysis
```

### canvas-research

**Purpose**: Dedicated research workflow for specific canvas segments

```yaml
Command: canvas-research
Agent: lean-canvas-researcher
Category: Research
Priority: Medium (optional but recommended)
```

#### Syntax
```bash
/command canvas-research <segment> [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `segment` | enum | Yes | - | Canvas segment to research |
| `--depth` | enum | No | standard | Research rigor level |
| `--focus` | string | No | general | Specific focus within segment |
| `--time-limit` | integer | No | 240 | Maximum minutes for research |
| `--sources` | string[] | No | all | Research source preferences |
| `--integration` | boolean | No | true | Auto-integrate findings to canvas |

#### Research Segments

```yaml
market:
  Focus: Market size, trends, opportunities
  Deliverables: TAM/SAM/SOM analysis, growth forecasts
  Research Types: Market reports, industry analysis
  Time Investment: 2-8 hours (depth dependent)

customer:
  Focus: Customer segments, personas, journey mapping
  Deliverables: Segment analysis, persona development
  Research Types: Customer interviews, surveys, behavioral data
  Time Investment: 4-16 hours (depth dependent)

competitive:
  Focus: Competitive landscape and positioning
  Deliverables: Competitor analysis, SWOT, differentiation
  Research Types: Competitive intelligence, feature comparison
  Time Investment: 2-6 hours (depth dependent)

problem:
  Focus: Problem validation and evidence
  Deliverables: Problem priority, alternatives, evidence
  Research Types: Customer research, market analysis
  Time Investment: 2-8 hours (depth dependent)

solution:
  Focus: Solution effectiveness and alternatives
  Deliverables: Solution comparison, feasibility analysis
  Research Types: Technology research, case studies
  Time Investment: 3-12 hours (depth dependent)

regulatory:
  Focus: Compliance, legal, regulatory landscape
  Deliverables: Compliance requirements, risk assessment
  Research Types: Legal research, regulatory analysis
  Time Investment: 4-16 hours (depth dependent)

technology:
  Focus: Technology trends, feasibility, roadmap
  Deliverables: Technology assessment, roadmap
  Research Types: Technical analysis, trend research
  Time Investment: 3-12 hours (depth dependent)
```

#### Examples

**Market Research**:
```bash
# Standard market analysis
/command canvas-research market --depth=standard --focus="b2b-saas"

# Delivers:
# - Market size analysis (TAM/SAM/SOM)
# - Growth trends and forecasts
# - Market opportunity assessment
# - Integration with canvas market assumptions
```

**Deep Competitive Analysis**:
```bash
# Comprehensive competitive research
/command canvas-research competitive --depth=deep --time-limit=480

# Delivers:
# - Complete competitor landscape mapping
# - Feature comparison matrix
# - Pricing analysis and positioning
# - Competitive advantage identification
```

**Customer Segment Research**:
```bash
# Customer-focused research with integration
/command canvas-research customer --focus="enterprise-buyers" --integration

# Delivers:
# - Customer segment validation
# - Buyer persona development
# - Decision-making process analysis
# - Canvas customer segment updates
```

### canvas-iterate

**Purpose**: Guided canvas iteration based on evidence and learnings

```yaml
Command: canvas-iterate
Agent: lean-canvas-iterator
Category: Evolution
Priority: High (essential for canvas improvement)
```

#### Syntax
```bash
/command canvas-iterate [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `--iteration-type` | enum | No | refinement | Type of iteration to perform |
| `--evidence-source` | string | No | validation | Source of learning/evidence |
| `--segments` | string[] | No | all | Canvas segments to update |
| `--version-increment` | enum | No | minor | Version increment type |
| `--rationale-required` | boolean | No | true | Require change rationale |

#### Iteration Types

```yaml
refinement:
  Scope: Minor updates based on feedback
  Trigger: Customer interviews, small validation insights
  Impact: Incremental improvements to existing model
  Version: Minor increment (v1.1, v1.2)

pivot:
  Scope: Major direction changes
  Trigger: Validation failure, market shifts
  Impact: Fundamental business model changes
  Version: Major increment (v1 → v2)

scale:
  Scope: Market or feature expansion
  Trigger: Validation success, growth opportunity
  Impact: Business model extension
  Version: Major increment with expansion

focus:
  Scope: Narrowing scope based on learnings
  Trigger: Resource constraints, validation clarity
  Impact: Simplified, focused business model
  Version: Minor increment with simplification

optimization:
  Scope: Efficiency improvements
  Trigger: Operational learnings, cost analysis
  Impact: Improved unit economics or operations
  Version: Minor increment with optimization
```

#### Examples

**Evidence-Based Refinement**:
```bash
# Update canvas based on customer interviews
/command canvas-iterate --iteration-type=refinement --evidence-source="customer-interviews-batch-2"

# Process:
# 1. Analyze customer interview findings
# 2. Identify required canvas updates
# 3. Update relevant segments with evidence
# 4. Document change rationale
# 5. Create new canvas version
```

**Strategic Pivot**:
```bash
# Major pivot based on validation results
/command canvas-iterate --iteration-type=pivot --segments="customer,problem,solution" --version-increment=major

# Process:
# 1. Analyze pivot triggers and evidence
# 2. Guide pivot decision-making
# 3. Update multiple canvas segments
# 4. Maintain pivot history and rationale
# 5. Set up new validation framework
```

## Advanced Commands

### canvas-pivot

**Purpose**: Structured pivot management and decision support

```yaml
Command: canvas-pivot
Agent: lean-canvas-iterator
Category: Evolution
Priority: Medium (situational use)
```

#### Syntax
```bash
/command canvas-pivot [pivot_type] [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `pivot_type` | enum | No | auto-detect | Specific pivot type |
| `--analysis-depth` | enum | No | standard | Pivot analysis rigor |
| `--evidence-threshold` | float | No | 0.7 | Evidence strength required |
| `--risk-assessment` | boolean | No | true | Include risk analysis |
| `--timeline` | integer | No | 30 | Pivot execution timeline (days) |

#### Pivot Types

```yaml
customer-segment:
  Description: Same solution, different target market
  Trigger: Low customer adoption, segment mismatch
  Changes: Customer segments, channels, value proposition
  Risk Level: Medium
  Timeline: 2-4 weeks

problem:
  Description: Same customer, different problem focus
  Trigger: Problem not urgent/frequent enough
  Changes: Problem definition, solution features
  Risk Level: Medium-High
  Timeline: 3-6 weeks

solution:
  Description: Same problem, different solution approach
  Trigger: Solution not effective/preferred
  Changes: Solution components, technology approach
  Risk Level: High
  Timeline: 4-12 weeks

business-model:
  Description: Same solution, different monetization
  Trigger: Revenue model not viable
  Changes: Revenue streams, cost structure
  Risk Level: Low-Medium
  Timeline: 2-6 weeks

platform:
  Description: Application change (app to platform, etc.)
  Trigger: Market opportunity in different application
  Changes: Solution scope, customer segments, channels
  Risk Level: High
  Timeline: 6-12 weeks
```

#### Examples

**Customer Segment Pivot**:
```bash
# Pivot to different customer segment
/command canvas-pivot customer-segment --analysis-depth=deep --risk-assessment

# Process:
# 1. Analyze current customer segment performance
# 2. Evaluate alternative segments
# 3. Assess pivot risks and requirements
# 4. Execute structured pivot with documentation
```

### canvas-compare

**Purpose**: Multi-canvas analysis and portfolio insights

```yaml
Command: canvas-compare
Agent: lean-canvas-synthesizer
Category: Analysis
Priority: Medium (valuable for strategic decisions)
```

#### Syntax
```bash
/command canvas-compare [options]
```

#### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `--scope` | enum | No | project | Analysis scope |
| `--include-research` | boolean | No | false | Include research findings |
| `--metrics` | string[] | No | standard | Comparison metrics |
| `--output-format` | enum | No | report | Output format preference |
| `--strategic-insights` | boolean | No | true | Generate strategic recommendations |

#### Comparison Scopes

```yaml
project:
  Scope: Compare versions within single project
  Analysis: Canvas evolution, learning progression
  Insights: Iteration effectiveness, pivot success
  Use Case: Project optimization, decision validation

portfolio:
  Scope: Compare across multiple projects
  Analysis: Cross-project patterns, resource allocation
  Insights: Portfolio optimization, strategic priorities
  Use Case: Resource planning, strategic direction

market:
  Scope: Compare canvases within same market
  Analysis: Market positioning, competitive dynamics
  Insights: Market opportunity assessment
  Use Case: Market entry, competitive strategy

temporal:
  Scope: Compare same canvas across time periods
  Analysis: Market evolution, validation progress
  Insights: Trend analysis, strategic adaptation
  Use Case: Strategic planning, market timing
```

#### Examples

**Portfolio Analysis**:
```bash
# Strategic portfolio comparison
/command canvas-compare --scope=portfolio --include-research --strategic-insights

# Delivers:
# 1. Cross-project strategic insights
# 2. Resource allocation recommendations
# 3. Portfolio optimization guidance
# 4. Market opportunity prioritization
```

## Parameter Reference

### Data Types

```yaml
string: Text parameter (e.g., project names, descriptions)
integer: Numeric parameter (e.g., time limits, sample sizes)
float: Decimal parameter (e.g., confidence levels, thresholds)
boolean: True/false parameter (e.g., enable/disable features)
enum: Predefined options (e.g., research depth, validation type)
string[]: Array of text values (e.g., segments, sources)
```

### Enum Values

```yaml
Research Depth:
  - light: Basic WebSearch validation
  - standard: Enhanced with targeted research
  - deep: Comprehensive research integration

Validation Types:
  - problem: Problem-solution fit
  - solution: Solution effectiveness
  - customer: Customer segment validation
  - market: Market opportunity validation
  - business-model: Revenue model validation
  - all: Comprehensive validation

Canvas Segments:
  - problem: Problem definition and validation
  - customer: Customer segments and personas
  - value-proposition: Unique value proposition
  - solution: Solution features and approach
  - channels: Customer acquisition channels
  - revenue: Revenue streams and pricing
  - costs: Cost structure and key resources
  - metrics: Key performance indicators
  - advantage: Unfair advantage and barriers

Iteration Types:
  - refinement: Minor improvements
  - pivot: Major direction changes
  - scale: Expansion and growth
  - focus: Scope narrowing
  - optimization: Efficiency improvements

Pivot Types:
  - customer-segment: Target market change
  - problem: Problem focus change
  - solution: Solution approach change
  - business-model: Monetization change
  - platform: Application type change
```

## Integration Patterns

### Hook Integration

```yaml
Pre-Execution Hooks:
  pre-canvas-validate-structure.sh:
    Trigger: Before any canvas command
    Purpose: Validate project structure compliance
    Block Conditions: Missing directories, invalid structure

Post-Execution Hooks:
  post-canvas-check-iteration.sh:
    Trigger: After canvas modifications
    Purpose: Monitor evolution and trigger workflows
    Actions: Quality checks, validation reminders

  post-canvas-trigger-validation.sh:
    Trigger: After canvas creation or major updates
    Purpose: Automatic validation workflow initiation
    Actions: Experiment setup, interview scheduling

Stop Hooks:
  stop-canvas-quality-check.sh:
    Trigger: At project completion
    Purpose: Final quality assurance
    Actions: Completeness check, methodology compliance
```

### Framework Integration

```yaml
Parallel Execution:
  Multiple validation experiments run simultaneously
  Research tasks execute in parallel when possible
  Cross-canvas comparisons leverage parallel analysis

Quality Gates:
  Methodology compliance at each phase
  Evidence requirements for depth levels
  Version control and documentation standards

Cross-Domain Integration:
  Seamless deep-research delegation
  Validation-specialist methodology compliance
  Framework-wide knowledge synthesis
```

## Error Handling

### Common Error Conditions

```yaml
Project Structure Errors:
  missing-project-directory:
    Cause: Command run outside canvas project
    Solution: Run canvas-create or navigate to project

  invalid-canvas-file:
    Cause: Malformed canvas file structure
    Solution: Regenerate canvas from template

Parameter Errors:
  invalid-research-depth:
    Cause: Unsupported depth value
    Solution: Use light|standard|deep

  invalid-segment:
    Cause: Unrecognized canvas segment
    Solution: Use valid segment identifier

Integration Errors:
  research-delegation-failed:
    Cause: Deep-research agents unavailable
    Solution: Fallback to light mode, retry later

  validation-setup-failed:
    Cause: Validation framework initialization error
    Solution: Check validation-specialist availability
```

### Error Messages and Solutions

```bash
# Error: Project structure validation failed
Error: Canvas project structure incomplete
Solution: Run '/command canvas-create project-name' to initialize proper structure

# Error: Invalid research depth
Error: Research depth 'comprehensive' not recognized
Valid options: light, standard, deep
Solution: Use '/command canvas-research segment --depth=standard'

# Error: Canvas file not found
Error: No canvas file found in 02-canvas/ directory
Solution: Ensure current-canvas.md exists or run canvas-iterate to create new version
```

## Examples Library

### Complete Workflow Examples

#### Rapid Ideation Workflow
```bash
# 30-minute canvas creation and validation setup
/command canvas-create meal-kit-service --research-level=light --time-box=30
/command canvas-validate problem --sample-size=8
/command canvas-iterate --iteration-type=refinement
```

#### Business Planning Workflow
```bash
# Comprehensive canvas with research backing
/command canvas-create b2b-productivity --research-level=standard
/command canvas-research market --depth=standard
/command canvas-research competitive --depth=standard
/command canvas-validate all --with-research --sample-size=25
/command canvas-compare --include-research --strategic-insights
```

#### Strategic Decision Workflow
```bash
# Deep research-backed analysis for major decisions
/command canvas-create fintech-platform --research-level=deep
/command canvas-research market --depth=deep
/command canvas-research regulatory --depth=deep
/command canvas-validate business-model --with-research --research-depth=deep
/command canvas-pivot customer-segment --analysis-depth=deep
```

#### Portfolio Management Workflow
```bash
# Multi-canvas strategic analysis
/command canvas-compare --scope=portfolio --strategic-insights
/command canvas-research market --focus="cross-portfolio-opportunities"
/command canvas-iterate --iteration-type=optimization --evidence-source="portfolio-analysis"
```

This comprehensive API reference provides complete documentation for all lean-canvas domain commands, parameters, and integration patterns.