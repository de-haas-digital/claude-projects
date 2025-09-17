---
name: cite-manage
description: "Professional citation management with academic standard compliance and comprehensive bibliography maintenance"
category: deep-research
---

# Citation Management Command

Professional citation management system with academic standard compliance, comprehensive bibliography maintenance, and cross-platform integration.

## Parameters

- **citation_style** (optional, default: apa): Academic citation style (apa, mla, chicago, ieee, nature, harvard, vancouver)
- **source_directory** (required): Directory containing sources to manage and format
- **bibliography_scope** (optional, default: project): Scope of bibliography management (project, domain, global)
- **validation_level** (optional, default: comprehensive): Citation validation rigor (basic, standard, comprehensive, academic)

## Orchestration Workflow

### Workflow: Cross-Phase Citation Management
**Integration**: Continuous citation management throughout research lifecycle

### Citation Processing Steps

**1. Source Discovery and Inventory** - citation-manager agent
- **Task**: Discover and inventory all sources across research project
- **Input**: Specified source directory and subdirectories
- **Output**: `bibliography/source-inventory.md`
- **Process**: Comprehensive source identification, categorization, and initial metadata extraction

**2. Citation Formatting and Standardization** - citation-manager agent
- **Task**: Format all citations according to specified academic style with professional standards
- **Input**: Source inventory and raw citation data
- **Output**: `bibliography/formatted-citations.md`
- **Standards**: 
  - Complete bibliographic information for all source types
  - Consistent formatting according to style guide specifications
  - Special handling for digital sources, interviews, and grey literature
  - DOI, ISBN, and URL validation and formatting

**3. Master Bibliography Generation** - citation-manager agent
- **Task**: Generate comprehensive master bibliography with organization and indexing
- **Input**: Formatted citations and source categorization
- **Output**: `bibliography/master-bibliography.md`
- **Features**:
  - Alphabetical organization by author/title
  - Source type categorization (books, journals, websites, etc.)
  - Date-based organization for temporal research
  - Topic-based indexing for thematic access
  - Cross-references to research usage

**4. Citation Accuracy and Completeness Validation** - citation-manager agent
- **Task**: Validate citation accuracy, completeness, and accessibility
- **Input**: Complete bibliography and original sources
- **Output**: `bibliography/citation-audit.md`
- **Validation**:
  - URL accessibility and persistence checking
  - Publication date and author verification
  - Cross-reference accuracy validation
  - Style guide compliance verification
  - Missing information identification and flagging

## Academic Style Standards

### Supported Citation Styles

**APA (American Psychological Association)**
- In-text: (Author, Year) or Author (Year)
- Reference format: Author, A. A. (Year). Title of work. Publisher.
- Special handling: DOIs, electronic sources, multiple authors

**MLA (Modern Language Association)**  
- In-text: (Author Page) or Author states
- Works Cited format: Author. "Title." Publication, Date, Location.
- Special handling: Containers, multiple authors, web sources

**Chicago Manual of Style**
- Notes-Bibliography: Footnotes with bibliography
- Author-Date: (Author Year) with reference list
- Comprehensive handling of archival and historical sources

**IEEE (Institute of Electrical and Electronics Engineers)**
- In-text: [Number] sequential numbering
- Reference format: [Number] Author, "Title," Publication, details.
- Technical document and conference paper specialization

### Citation Quality Standards

**Completeness Requirements**
- Author information (complete names, institutional affiliations)
- Publication details (title, journal/publisher, date, location)
- Access information (DOI, ISBN, URL with access date)
- Page numbers and volume/issue information where applicable

**Accuracy Standards**
- Author name spelling and formatting verification
- Publication date and version accuracy
- URL accessibility and persistence validation
- Cross-reference consistency throughout research

## Bibliography Organization Features

### Multi-Dimensional Organization
- **Alphabetical**: Standard author/title alphabetical sorting
- **Chronological**: Date-based organization for historical research
- **Thematic**: Subject-based categorization for topical access
- **Source Type**: Organization by publication type and medium
- **Usage Frequency**: Priority based on research utilization

### Integration Capabilities  
- **Obsidian Integration**: Bidirectional links to research notes
- **Research Phase Mapping**: Citations organized by PSVI phase usage
- **Evidence Traceability**: Direct links from claims to supporting sources
- **Knowledge Network**: Integration with hierarchical knowledge structures

## Validation and Quality Assurance

### Automated Validation Checks
- **URL Accessibility**: Automated checking of web-based sources
- **Format Compliance**: Style guide adherence verification
- **Completeness Scoring**: Assessment of bibliographic information completeness
- **Duplication Detection**: Identification and resolution of duplicate entries

### Manual Review Integration
- **Expert Validation**: Flagging of complex or ambiguous citations
- **Style Consistency**: Human review of challenging formatting decisions
- **Special Source Handling**: Personal communications, unpublished works, etc.
- **Quality Assurance**: Final review and approval workflow

## Advanced Features

### Citation Analytics
- **Source Usage Tracking**: Frequency and context of source utilization
- **Impact Assessment**: Evaluation of source influence on research conclusions
- **Gap Analysis**: Identification of citation coverage gaps
- **Bias Detection**: Analysis of source diversity and potential bias patterns

### Collaborative Features
- **Shared Bibliography**: Multi-researcher citation database management
- **Version Control**: Change tracking and collaboration support
- **Access Control**: Permissions and sharing configuration
- **Synchronization**: Cross-platform and cross-project citation sharing

## Integration Standards

### Research Workflow Integration
- **Planning Phase**: Citation planning and source identification
- **Search Phase**: Real-time citation capture during research
- **Validation Phase**: Citation accuracy verification and validation
- **Knowledge Building**: Integration with knowledge network and synthesis

### Quality Gates
- **Citation Completeness**: All sources properly documented
- **Format Compliance**: Style guide adherence validated
- **Accessibility Verification**: All web sources tested and confirmed
- **Cross-Reference Accuracy**: Internal citation consistency validated

## Performance Metrics

- **Citation Completeness**: 100% of sources properly documented with required information
- **Format Compliance**: 100% adherence to specified academic style standards
- **Accessibility Rate**: >95% of web-based sources accessible and validated
- **Quality Score**: Comprehensive bibliography quality assessment
- **Integration Efficiency**: Seamless integration with research workflow and knowledge base
- **Collaboration Support**: Multi-user access and version control capabilities