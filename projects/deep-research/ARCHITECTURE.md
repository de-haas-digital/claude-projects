# Deep Research Domain Architecture
**Technical architecture and system design for PSVI methodology implementation**

## System Overview

The deep research domain implements a sophisticated 4-phase workflow (Plan-Search-Validate-Iterate) using specialized AI agents, automated quality gates, and comprehensive knowledge management. The architecture ensures systematic research methodology while maintaining flexibility and scalability.

## Architectural Principles

### 1. Methodological Rigor
- **PSVI Compliance**: All workflows implement Plan-Search-Validate-Iterate phases
- **Quality Gates**: Automated validation at each phase transition
- **Professional Standards**: Academic and industry-standard research practices
- **Systematic Validation**: Every claim verified with evidence trails

### 2. Specialized Agent Portfolio
- **Isolation**: Each agent operates independently without direct coordination
- **Specialization**: Focused expertise areas with clear capability boundaries
- **Orchestration**: MAIN Claude Code session coordinates all agent interactions
- **Parallel Execution**: Multiple agents work simultaneously within workflow phases

### 3. Knowledge Persistence
- **Obsidian Integration**: Visual knowledge graphs and bidirectional linking
- **Hierarchical Organization**: Structured knowledge with clear relationships
- **Progressive Expansion**: Iterative knowledge building with gap identification
- **Professional Documentation**: Publication-ready research outputs

## Component Architecture

### Core Workflow Engine

```mermaid
graph TD
    Start[Research Query] --> Plan[Phase 1: PLAN]
    Plan --> PlanGate{Planning Quality Gate}
    PlanGate -->|Pass| Search[Phase 2: SEARCH]
    PlanGate -->|Fail| Plan
    
    Search --> SearchGate{Search Quality Gate}  
    SearchGate -->|Pass| Validate[Phase 3: VALIDATE]
    SearchGate -->|Fail| Search
    
    Validate --> ValidateGate{Validation Quality Gate}
    ValidateGate -->|Pass| Iterate[Phase 4: ITERATE]
    ValidateGate -->|Fail| Validate
    
    Iterate --> Complete[Research Complete]
    Iterate --> NextIteration[Next Research Iteration]
    NextIteration --> Plan
```

### Agent Interaction Patterns

```mermaid
graph LR
    subgraph "MAIN Claude Code Session"
        Orchestrator[Workflow Orchestrator]
    end
    
    subgraph "Planning Chain"
        RP[research-planner]
        WS1[web-searcher]
        CM1[citation-manager]
    end
    
    subgraph "Validation Chain"
        FC[fact-checker]
        CM2[citation-manager] 
        WS2[web-searcher]
    end
    
    subgraph "Knowledge Chain"
        KM[knowledge-manager]
        SS[summary-synthesizer]
        RP2[research-planner]
    end
    
    Orchestrator --> RP
    Orchestrator --> FC
    Orchestrator --> KM
    
    RP --> WS1
    WS1 --> CM1
    FC --> CM2
    CM2 --> WS2
    KM --> SS
    SS --> RP2
```

## Agent Specifications

### 1. Research Planner (research-planner)
**Location**: `.claude/agents/deep-research-research-planner.md`

**Core Capabilities:**
- Complex question decomposition into searchable dimensions
- Search strategy development with parallel execution optimization
- Research scope definition and boundary establishment  
- Gap analysis and iteration planning
- Success criteria development and validation metrics

**Integration Points:**
- **Phase 1 (Plan)**: Primary orchestrator for research planning
- **Phase 4 (Iterate)**: Secondary role in gap analysis and next iteration planning
- **Cross-Phase**: Methodology consistency and strategic guidance

**Input/Output Interface:**
- **Inputs**: Research queries, scope constraints, success metrics
- **Outputs**: Structured research plans, search strategies, dimensional breakdowns
- **Context Requirements**: Research domain knowledge, methodology frameworks

### 2. Web Searcher (web-searcher)
**Location**: `.claude/agents/deep-research-web-searcher.md`

**Core Capabilities:**
- Advanced search techniques with query optimization
- Parallel search execution across multiple dimensions
- Source credibility evaluation and reliability scoring
- Professional citation capture and attribution
- Search result organization and preliminary analysis

**Integration Points:**
- **Phase 2 (Search)**: Primary executor for search operations
- **Phase 3 (Validate)**: Secondary role in source verification
- **Cross-Phase**: Source evaluation and credibility assessment

**Performance Optimizations:**
- Parallel search execution within 60-second constraints
- Query optimization for search efficiency
- Result ranking and relevance scoring
- Source diversity optimization

### 3. Fact Checker (fact-checker)
**Location**: `.claude/agents/deep-research-fact-checker.md`

**Core Capabilities:**
- Systematic claim identification and extraction
- Evidence evaluation with confidence scoring  
- Cross-verification against multiple independent sources
- Reliability assessment and uncertainty quantification
- Validation reporting with evidence trails

**Validation Framework:**
- **Authority**: Source expertise and institutional credibility
- **Accuracy**: Cross-verification and evidence quality
- **Currency**: Information timeliness and relevance
- **Coverage**: Comprehensive verification scope

**Human-in-the-Loop Integration:**
- Confidence scoring for human review prioritization
- Uncertainty flagging for manual verification
- Evidence trail documentation for audit support
- Quality threshold configuration for automation limits

### 4. Citation Manager (citation-manager)
**Location**: `.claude/agents/deep-research-citation-manager.md`

**Core Capabilities:**
- Multi-format citation generation (APA, MLA, Chicago, IEEE, Nature)
- Source tracking and metadata management
- Attribution verification and accuracy checking
- Bibliography compilation and organization
- Academic compliance validation

**Citation Standards:**
- **Format Compliance**: Professional academic standards
- **Attribution Accuracy**: Correct source-claim relationships
- **Metadata Completeness**: Comprehensive source information
- **Consistency**: Uniform formatting across research

**Cross-Phase Integration:**
- **Phase 2**: Citation capture during search execution
- **Phase 3**: Citation accuracy validation
- **Phase 4**: Bibliography integration into synthesis

### 5. Knowledge Manager (knowledge-manager)
**Location**: `.claude/agents/deep-research-knowledge-manager.md`

**Core Capabilities:**
- Hierarchical knowledge structure construction
- Bidirectional link management and optimization
- Visual knowledge mapping with graph analysis
- Progressive knowledge expansion and refinement
- Structure integrity maintenance and health checking

**Obsidian Integration Features:**
- **Knowledge Graph**: Visual network analysis and cluster identification
- **Dataview Queries**: Dynamic content aggregation and live indexes
- **Canvas Integration**: Visual concept mapping and research flows
- **Template Automation**: Consistent note structure and content generation
- **Link Intelligence**: Relationship suggestion and optimization

**Knowledge Architecture Patterns:**
- **Hierarchical Organization**: Multi-level categorization with clear relationships
- **Semantic Linking**: Typed relationships with contextual meaning
- **Progressive Summarization**: Layered detail with importance highlighting
- **Cluster Analysis**: Related concept grouping and navigation

### 6. Summary Synthesizer (summary-synthesizer)
**Location**: `.claude/agents/deep-research-summary-synthesizer.md`

**Core Capabilities:**
- Information synthesis across validated research sources
- Narrative construction with logical flow and coherence
- Insight generation through pattern recognition and analysis
- Professional report creation with multiple format options
- Knowledge integration leveraging hierarchical structures

**Synthesis Methodologies:**
- **Thematic Organization**: Content grouping by research themes
- **Evidence Integration**: Claim synthesis with supporting evidence
- **Gap Identification**: Knowledge void recognition and documentation
- **Insight Development**: Pattern analysis and implication generation

## Quality Assurance System

### Hook-Driven Quality Gates

```mermaid
graph TD
    FileChange[File Modification] --> DetectionHook[Detection Hook]
    DetectionHook --> ValidationTrigger[Validation Trigger]
    ValidationTrigger --> CommandBridge[Command Bridge]
    CommandBridge --> AgentValidation[Agent Validation]
    AgentValidation --> NextPhase[Next Phase Trigger]
```

#### Phase Transition Hooks

**1. pre-plan-research.sh**
- **Trigger**: Before Phase 1 execution
- **Validation**: Project structure, prerequisites, scope definition
- **Exit Codes**: 0=proceed, 1=warning, 2=block

**2. plan-to-search-transition.sh**  
- **Trigger**: Phase 1 → Phase 2 transition
- **Validation**: Research plan completeness, search strategy validation
- **Initialization**: Search execution environment setup

**3. post-search-quality-gate.sh**
- **Trigger**: After Phase 2 completion
- **Validation**: Search result completeness, citation quality, source evaluation
- **Quality Metrics**: Citation count thresholds, source credibility scores

**4. post-validate-iteration-trigger.sh**
- **Trigger**: After Phase 3 completion  
- **Validation**: Fact-check completion, validation report quality
- **Automation**: Knowledge expansion trigger creation

#### Guardian Hooks

**search-citation-guardian.sh**
- **Monitoring**: Citation standards during search result creation
- **Validation**: Source attribution requirements, citation formatting
- **Feedback**: Real-time citation quality guidance

**knowledge-base-integrity.sh**
- **Monitoring**: Knowledge base structure and link integrity
- **Validation**: Bidirectional linking, hierarchical organization
- **Maintenance**: Link health checking and suggestion generation

### Command Orchestration System

Commands serve as bridges between hooks and agent coordination, implementing the orchestration layer for complex workflows.

#### Core Workflow Commands

**research-plan.md**
```yaml
workflow: "sequential"
steps:
  - agent: research-planner (question decomposition)
  - agent: research-planner (search strategy)  
  - agent: research-planner (scope definition)
validation:
  - file_exists checks
  - plan completeness validation
  - transition hook execution
```

**parallel-search.md**
```yaml
workflow: "parallel"  
parallel_chains:
  - web-searcher (dimension 1)
  - web-searcher (dimension 2)
  - web-searcher (dimension N)
  - citation-manager (cross-chain)
aggregation:
  - result compilation and analysis
validation:
  - search completeness checks
  - citation quality gates
```

**fact-check.md**
```yaml
workflow: "sequential_with_parallel_validation"
steps:
  - fact-checker (claim identification)
  - parallel_validation (multiple validators)
  - fact-checker (validation report)
validation:
  - claim verification thresholds
  - evidence quality requirements
```

**knowledge-expand.md**
```yaml  
workflow: "collaborative"
steps:
  - knowledge-manager (hierarchy planning)
  - parallel_knowledge_building (structure + synthesis)
  - research-planner (gap analysis)
  - summary-synthesizer (final synthesis)
validation:
  - structure integrity checks
  - synthesis completeness validation
```

## Data Flow Architecture

### Information Persistence Model

```mermaid
graph TB
    Input[Research Query] --> P1[01-plan/]
    P1 --> P2[02-search/]
    P2 --> P3[03-validate/]
    P3 --> P4[04-iterate/]
    
    P1 --> Research[99-research/background]
    P2 --> Research
    P3 --> Research
    P4 --> Research
    
    P4 --> Knowledge[04-iterate/knowledge-maps/]
    Knowledge --> Obsidian[Obsidian Graph]
    Obsidian --> Synthesis[Final Synthesis]
```

### Cross-Phase Data Dependencies

**Planning → Search:**
- Research scope boundaries inform search constraints
- Question decomposition drives search dimension planning
- Success criteria establish search completeness thresholds

**Search → Validation:**
- Search results provide claims for verification
- Source metadata enables credibility assessment
- Citation database supports attribution validation

**Validation → Iteration:**
- Validated claims form knowledge base foundation
- Source credibility scores inform synthesis confidence
- Validation gaps identify expansion requirements

**Iteration → Next Planning:**
- Knowledge gaps drive next iteration scope
- Synthesis insights inform refined research questions
- Methodological learnings improve future planning

## Performance and Scalability

### Execution Constraints

**60-Second Rule**: All operations complete within Claude Code's execution limits
- Agent operations optimized for sub-60-second execution
- Parallel execution maximizes throughput within constraints
- Hook operations designed for minimal latency impact
- Command orchestration balances completeness with speed

### Resource Optimization

**Parallel Execution Patterns:**
- Search operations parallelized across dimensions
- Validation processes run concurrently where possible
- Knowledge building leverages parallel structure creation
- Synthesis operations optimize content processing

**Memory Management:**
- Stateless agent operations minimize memory requirements
- File-based persistence ensures data durability
- Obsidian integration provides efficient knowledge access
- Progressive processing handles large research datasets

### Scalability Characteristics

**Project Scale Adaptation:**
- Small projects consolidate operations for efficiency
- Large projects leverage full parallel execution
- Enterprise projects add governance and compliance layers
- Academic projects emphasize peer review and publication preparation

**Methodology Evolution Support:**
- Architecture supports PSVI methodology enhancements
- Additional phases integrate without breaking existing patterns
- Quality gates expand without structural changes
- Agent capabilities evolve within architectural constraints

## Integration Patterns

### claude-projects Framework Integration

**Directory Structure Compliance:**
- Universal project structure maintained across domains
- Phase directories adapt to PSVI methodology
- Required directories (00-pm/, 99-research/) preserved
- Quality assurance patterns consistent with framework

**Workflow Methodology Integration:**
- Hook system extends framework quality patterns
- Command orchestration follows framework automation patterns
- Agent specialization aligns with framework architecture principles
- Output standards maintain framework consistency

### Obsidian Ecosystem Integration

**Plugin Coordination:**
- Dataview for dynamic content aggregation
- Graph analysis for knowledge network visualization  
- Canvas for visual research flow documentation
- Templates for consistent research note structure

**Knowledge Management Patterns:**
- Bidirectional linking for relationship preservation
- Progressive summarization for knowledge distillation
- Tag hierarchies for multi-dimensional organization
- Property systems for metadata management

### External System Integration

**Research Database Integration:**
- Academic database API connections for source verification
- Citation database integration for format validation
- Fact-checking service integration for automated verification
- Knowledge graph integration for relationship analysis

**Publication System Integration:**
- Academic publication format generation
- Professional report template integration
- Citation export for bibliography management systems
- Knowledge export for external analysis tools

---

This architecture provides a robust foundation for professional-quality research while maintaining the flexibility and extensibility required for diverse research domains and evolving methodological requirements.