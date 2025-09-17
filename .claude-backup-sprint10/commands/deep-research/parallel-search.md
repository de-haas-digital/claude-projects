---
name: parallel-search
description: "Execute parallel specialized searches with professional citation capture across multiple dimensions"
category: deep-research
---

# Parallel Search Execution Command

Coordinates parallel search execution across multiple specialized dimensions with professional citation management.

## Parameters

- **search_strategy_file** (required): Path to search strategy document from planning phase
- **parallel_dimensions** (optional, default: 4): Number of parallel search dimensions to execute
- **search_depth** (optional, default: comprehensive): Search depth level (basic, comprehensive, exhaustive)
- **source_types** (optional): Specific source types to prioritize (academic, industry, news, primary)

## Orchestration Workflow  

### Phase: Search (02-search/)
**Workflow**: Parallel execution with aggregation and quality validation

### Parallel Search Chains

**Chain 1-N: Dimensional Search Execution**
- **Agent**: web-searcher
- **Task**: Execute specialized search for each dimension from strategy
- **Input**: Dimension-specific queries from search strategy
- **Output**: `02-search/search-results/dimension-{N}-results.md`
- **Execution**: Simultaneous parallel execution across all dimensions

**Chain N+1: Citation Management**  
- **Agent**: citation-manager
- **Task**: Track and format citations across all search dimensions
- **Input**: All search results with source data
- **Output**: `02-search/source-evaluation/citations-master.md`
- **Integration**: Real-time citation capture and professional formatting

### Result Aggregation

**Search Quality Assessment** - web-searcher agent
- **Task**: Aggregate and evaluate all search results for completeness and quality
- **Input**: All dimensional search results
- **Output**: `02-search/source-evaluation/credibility-assessment.md`
- **Metrics**: Source reliability scoring, coverage analysis, gap identification

## Validation Gates

- **Search Coverage**: Verify all dimensions executed with adequate results
- **Citation Quality**: Ensure professional citation standards maintained
- **Source Credibility**: Validate source reliability and authenticity  
- **Result Organization**: Confirm structured documentation and accessibility

## Quality Standards

- Minimum 10 high-quality sources per search dimension
- Professional citation formatting with complete source attribution
- Source credibility assessment with reliability scoring (1-10 scale)
- Cross-dimensional result validation and gap identification
- Comprehensive search execution documentation for reproducibility

## Performance Optimization

- **Parallel Execution**: All search dimensions run simultaneously for efficiency
- **Resource Management**: Automatic load balancing across search requests
- **Quality vs Speed**: Prioritizes search quality while optimizing execution time
- **Result Caching**: Efficient handling of overlapping source discovery

## Integration

**Previous Phase**: Requires completed research planning with search strategy
**Quality Gate**: Validated by `post-search-quality-gate.sh` hook
**Next Phase**: Results feed into validation and fact-checking workflow
**Command Completion**: Enables `fact-check` command execution