---
name: fact-check
description: "Systematic fact checking with human-in-the-loop validation and professional verification standards"
category: deep-research
---

# Comprehensive Fact Checking Command

Triggers systematic fact checking and validation workflow with professional verification standards and human-in-the-loop processes.

## Parameters

- **search_results_directory** (required): Directory containing search results to validate  
- **validation_rigor** (optional, default: standard): Level of fact-checking rigor (basic, standard, rigorous, academic)
- **confidence_threshold** (optional, default: 0.85): Minimum confidence score for claim acceptance
- **bias_analysis** (optional, default: true): Enable systematic bias detection and mitigation

## Orchestration Workflow

### Phase: Validate (03-validate/)  
**Workflow**: Sequential claim processing with parallel validation chains

### Primary Validation Steps

**1. Claim Identification** - fact-checker agent
- **Task**: Identify and extract verifiable claims from search results
- **Input**: All search results from specified directory
- **Output**: `03-validate/fact-checks/claims-inventory.md`
- **Process**: Systematic claim extraction with categorization and prioritization

**2. Parallel Validation Execution**

**Chain A: Factual Verification** - fact-checker agent
- **Task**: Verify factual claims against reliable sources with confidence scoring
- **Input**: Claims inventory with prioritization
- **Output**: `03-validate/fact-checks/claim-verification.md`
- **Standards**: Cross-reference minimum 3 independent reliable sources per claim

**Chain B: Citation Audit** - citation-manager agent  
- **Task**: Audit citation accuracy and formatting compliance with academic standards
- **Input**: Master citation database from search phase
- **Output**: `03-validate/citation-audit/accuracy-report.md`
- **Validation**: URL accessibility, source authenticity, formatting compliance

**Chain C: Source Authentication** - web-searcher agent
- **Task**: Validate source authenticity, credibility, and bias assessment
- **Input**: Source credibility assessment from search phase
- **Output**: `03-validate/source-verification/authenticity-report.md`
- **Analysis**: Authority verification, bias detection, publication date validation

**3. Comprehensive Validation Synthesis** - fact-checker agent
- **Task**: Generate comprehensive validation report with recommendations
- **Input**: All validation chain results and analysis
- **Output**: `03-validate/validation-report.md`
- **Integration**: Confidence scoring, bias analysis, quality recommendations

## Validation Standards

### Confidence Scoring System
- **0.95-1.0**: Verified by multiple authoritative independent sources
- **0.85-0.94**: Confirmed by reliable sources with minor uncertainty
- **0.70-0.84**: Supported by sources but requires additional verification
- **0.50-0.69**: Mixed evidence, significant uncertainty present
- **0.0-0.49**: Insufficient evidence or contradictory information

### Bias Detection Framework
- **Publication Bias**: Source selection and reporting patterns
- **Confirmation Bias**: Evidence cherry-picking and selective reporting
- **Temporal Bias**: Information currency and historical context
- **Geographic Bias**: Regional perspective and cultural context limitations
- **Commercial Bias**: Financial conflicts of interest and sponsored content

## Quality Gates

- **Claim Coverage**: All significant claims identified and categorized
- **Verification Completeness**: Each claim verified against multiple sources
- **Citation Accuracy**: All citations tested for accessibility and authenticity
- **Confidence Thresholds**: Claims meeting minimum confidence requirements
- **Bias Assessment**: Systematic bias evaluation completed
- **Human Review**: Critical claims flagged for human expert validation

## Human-in-the-Loop Integration

### Expert Review Triggers
- Claims with confidence scores below threshold
- Contradictory evidence from multiple reliable sources  
- Complex technical or domain-specific assertions
- High-impact claims affecting research conclusions
- Sources with identified bias or credibility concerns

### Review Process
- Expert validation requests with context and evidence
- Structured review forms with confidence assessments
- Integration of expert feedback into final validation
- Documentation of expert credentials and review process

## Integration

**Previous Phase**: Requires completed search results with source evaluation
**Hook Validation**: Monitored by `search-citation-guardian.sh` for citation quality
**Next Phase**: Validated results feed into knowledge base construction
**Quality Gate**: Validated by `post-validate-iteration-trigger.sh` hook
**Command Completion**: Enables `knowledge-expand` command execution

## Performance Standards

- **Fact-checking Accuracy**: Minimum 95% accuracy on verifiable claims
- **Source Verification**: 100% citation accessibility and authenticity validation
- **Bias Assessment**: Comprehensive bias evaluation for all major sources
- **Expert Integration**: Human review for critical claims and edge cases
- **Documentation Standards**: Complete audit trail for all validation decisions