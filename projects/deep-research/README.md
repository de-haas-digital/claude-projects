# Deep Research Domain
**Transform Claude Code into a comprehensive AI-powered research platform using PSVI methodology**

## Overview

The deep research domain provides a systematic approach to conducting thorough, professional-quality research using Claude Code's specialized capabilities. Built on the **PSVI methodology** (Plan-Search-Validate-Iterate), this domain orchestrates multiple AI specialists to deliver research that meets academic and professional standards.

## What You Get

- **Systematic Research Process**: 4-phase PSVI methodology with clear quality gates
- **Professional Citation Management**: Academic-standard citation formatting and bibliography management
- **AI-Powered Fact Checking**: Systematic claim verification with human-in-the-loop validation
- **Hierarchical Knowledge Building**: Obsidian-optimized knowledge graphs with bidirectional linking
- **Parallel Search Execution**: Multidimensional search strategies for comprehensive coverage
- **Progressive Synthesis**: Iterative knowledge building with gap analysis and expansion

## PSVI Methodology

### Phase 1: PLAN
Transform complex research questions into actionable search strategies through systematic decomposition.

**What Happens:**
- Research scope definition with clear boundaries
- Multidimensional question decomposition into specialized search areas
- Search strategy development with parallel execution planning
- Success criteria establishment and validation metrics

**Key Deliverables:**
- `01-plan/research-scope.md` - Research boundaries and objectives
- `01-plan/question-decomposition.md` - Multidimensional search plan
- `01-plan/search-strategy.md` - Parallel execution methodology
- `01-plan/success-criteria.md` - Measurable research outcomes

### Phase 2: SEARCH
Execute specialized searches across multiple dimensions with professional citation capture.

**What Happens:**
- Parallel search execution across specialized dimensions
- Advanced search techniques with query optimization
- Professional citation capture with source attribution
- Source credibility assessment and reliability scoring

**Key Deliverables:**
- `02-search/search-results/dimension-*-results.md` - Comprehensive search outcomes
- `02-search/source-evaluation/credibility-assessment.md` - Source reliability analysis
- `02-search/source-evaluation/citations-master.md` - Professional bibliography
- `02-search/search-logs.md` - Methodology documentation

### Phase 3: VALIDATE
Systematic fact-checking and validation ensuring research integrity and accuracy.

**What Happens:**
- Comprehensive claim identification and verification
- Citation accuracy auditing with academic compliance
- Source authenticity verification and bias assessment
- Evidence quality evaluation with confidence scoring

**Key Deliverables:**
- `03-validate/fact-checks/claim-verification.md` - Systematic claim validation
- `03-validate/citation-audit/accuracy-report.md` - Citation quality assessment
- `03-validate/source-verification/authenticity-report.md` - Source reliability confirmation
- `03-validate/validation-report.md` - Comprehensive quality assessment

### Phase 4: ITERATE
Build hierarchical knowledge structures and synthesize findings into comprehensive reports.

**What Happens:**
- Hierarchical knowledge base construction with bidirectional links
- Progressive synthesis development through multiple iterations
- Knowledge gap identification and expansion planning
- Comprehensive research summary generation

**Key Deliverables:**
- `04-iterate/knowledge-maps/knowledge-network.md` - Structured knowledge hierarchy
- `04-iterate/synthesis-drafts/final-summary.md` - Comprehensive research synthesis
- `04-iterate/gap-analysis/iteration-plan.md` - Next research iteration planning
- `04-iterate/synthesis-drafts/executive-summary.md` - High-level findings

## Quick Start

### 1. Set Up Your Research Project
```bash
# Create new deep research project
mkdir -p projects/deep-research/my-research-project
cd projects/deep-research/my-research-project

# Initialize project structure (automated via commands)
claude research-plan --research_query "Your research question here"
```

### 2. Execute the PSVI Workflow
```bash
# Phase 1: Planning
claude research-plan --research_query "How does AI impact knowledge work productivity?"

# Phase 2: Search (parallel execution)
claude parallel-search --search_strategy_file "01-plan/search-strategy.md"

# Phase 3: Validation
claude fact-check --search_results_directory "02-search/search-results"

# Phase 4: Knowledge Building
claude knowledge-expand --validation_results "03-validate/validation-report.md"
```

### 3. Generate Final Synthesis
```bash
# Create comprehensive research summary
claude research-synthesize --knowledge_base_path "04-iterate/knowledge-maps" --synthesis_type "comprehensive"
```

## Specialist Portfolio

The deep research domain employs 6 specialized AI agents working in orchestrated workflows:

| **Specialist** | **Primary Phase** | **Core Capabilities** |
|----------------|-------------------|---------------------|
| **research-planner** | Plan & Iterate | Query decomposition, strategy development, gap analysis |
| **web-searcher** | Search | Parallel searches, source evaluation, citation capture |
| **fact-checker** | Validate | Claim verification, evidence evaluation, reliability assessment |
| **citation-manager** | Cross-phase | Citation formatting, source tracking, academic compliance |
| **knowledge-manager** | Iterate | Hierarchy building, link management, structure maintenance |
| **summary-synthesizer** | Iterate | Synthesis generation, narrative construction, insight development |

## Professional Standards

### Citation Management
- **Academic Compliance**: Supports APA, MLA, Chicago, IEEE, and Nature citation styles
- **Source Tracking**: Comprehensive bibliography with metadata and credibility scores
- **Attribution Verification**: Ensures accurate source attribution throughout research
- **Professional Formatting**: Publication-ready citation and reference formatting

### Quality Assurance
- **Systematic Validation**: Every claim verified against reliable sources with confidence scoring
- **Source Credibility**: Multi-factor reliability assessment including authority, accuracy, and currency
- **Evidence Trails**: Complete documentation of verification processes and evidence sources
- **Human-in-the-Loop**: Validation processes designed for human oversight and verification

### Knowledge Organization
- **Hierarchical Structure**: Organized knowledge with clear relationships and dependencies
- **Bidirectional Linking**: Comprehensive cross-referencing using Obsidian's link system
- **Progressive Expansion**: Systematic knowledge building with gap identification
- **Graph Analytics**: Visual knowledge mapping with centrality and cluster analysis

## Integration with claude-projects Framework

### Directory Structure
The deep research domain follows the universal claude-projects structure:
- **00-pm/**: Project management with agile sprint methodology
- **01-plan/**: PSVI Phase 1 (Planning) deliverables
- **02-search/**: PSVI Phase 2 (Search) deliverables  
- **03-validate/**: PSVI Phase 3 (Validation) deliverables
- **04-iterate/**: PSVI Phase 4 (Iteration) deliverables
- **99-research/**: Continuous research and methodology references

### Quality Gates
Automated hooks ensure methodology compliance:
- **pre-plan-research.sh**: Validates research prerequisites
- **plan-to-search-transition.sh**: Ensures search readiness
- **post-search-quality-gate.sh**: Enforces search quality standards
- **post-validate-iteration-trigger.sh**: Triggers knowledge expansion

### Command Orchestration
Workflow automation through specialized commands:
- **research-plan**: Orchestrates comprehensive research planning
- **parallel-search**: Coordinates multidimensional search execution
- **fact-check**: Manages systematic validation workflows
- **knowledge-expand**: Builds hierarchical knowledge structures

## Common Use Cases

### Academic Research
Perfect for literature reviews, thesis research, and academic paper preparation with professional citation management and systematic validation.

### Business Intelligence
Comprehensive market research, competitive analysis, and strategic planning with credible source evaluation and synthesis.

### Policy Analysis
Government and organizational policy research with fact-checking, source verification, and evidence-based recommendations.

### Technical Investigation
Deep technical research with specialized search strategies, source credibility assessment, and systematic knowledge building.

### Due Diligence
Investment research, partnership evaluation, and risk assessment with comprehensive validation and professional reporting.

## Advanced Features

### Obsidian Integration
- **Visual Knowledge Graphs**: Dynamic network visualization of research relationships
- **Smart Templates**: Automated note creation with research-specific templates
- **Progressive Summarization**: Bold/highlight patterns for knowledge distillation
- **Canvas Mapping**: Visual concept flows and research timeline documentation

### Parallel Execution
- **Multidimensional Search**: Simultaneous searches across specialized dimensions
- **Resource Optimization**: Efficient parallel processing within 60-second constraints
- **Quality Coordination**: Synchronized validation across multiple search streams
- **Results Aggregation**: Systematic compilation and analysis of parallel outcomes

### Continuous Improvement
- **Gap Analysis**: Systematic identification of knowledge gaps requiring additional research
- **Iteration Planning**: Strategic planning for research expansion and refinement
- **Methodology Evolution**: Framework supports PSVI methodology enhancements
- **Quality Enhancement**: Continuous improvement of validation and synthesis processes

## Getting Help

### Documentation
- **[ARCHITECTURE.md](ARCHITECTURE.md)**: Technical architecture and system design
- **[METHODOLOGY.md](METHODOLOGY.md)**: Detailed PSVI methodology explanation
- **[OBSIDIAN-SETUP.md](OBSIDIAN-SETUP.md)**: Complete Obsidian configuration guide
- **[EXAMPLES.md](EXAMPLES.md)**: Usage examples and common patterns

### Framework Resources
- **Framework Documentation**: [claude-projects framework](https://github.com/claude-projects/framework)
- **Community Support**: Connect with other researchers and framework users
- **Development Updates**: Follow framework development and methodology improvements

### Professional Support
- **Methodology Consultation**: Expert guidance on research strategy and validation
- **Custom Implementation**: Specialized configurations for unique research domains
- **Training and Onboarding**: Team training on PSVI methodology and tools

---

**Transform your research capabilities with systematic AI-powered methodology. Start with the PSVI approach and build comprehensive, credible knowledge that meets professional standards.**