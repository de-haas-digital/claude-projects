# Office Tools Domain Design

## Domain Overview

**Domain**: office-tools
**Purpose**: Provide office document generation capabilities (Excel, PowerPoint)
**Target Repository**: FRAMEWORK (public capability)

## Architecture

### Domain Structure
```
projects/office-tools/  (or domains/office-tools/ in framework repo)
└── .claude/
    ├── agents/
    │   ├── office-excel-consultant.md
    │   ├── office-slide-consultant.md
    │   └── office-document-validator.md (future)
    ├── hooks/
    │   ├── pre-office-validate-template.sh
    │   └── post-office-generate-document.sh
    ├── output-styles/
    │   └── office-tools.md
    └── commands/
        ├── create-excel.md
        ├── create-presentation.md
        └── validate-document.md

```

## Migration Plan

### Phase 1: Consolidate Existing Assets
1. Take the best version of framework-excel-consultant.md
2. Take the best version of framework-slide-consultant.md
3. Rename with office- prefix
4. Merge any unique features from different versions

### Phase 2: Create Domain Structure
1. Create domain directory structure
2. Move consolidated agents
3. Create office-tools output style
4. Create unified commands

### Phase 3: Remove Duplicates
1. Delete from claude-projects-development
2. Delete from deep-research
3. Delete from lean-canvas
4. Delete from templates

### Phase 4: Update References
1. Update any scripts that reference old names
2. Update documentation
3. Update MANIFEST rules

## Agent Specifications

### office-excel-consultant.md
- **Purpose**: Generate Excel files with data, formulas, charts
- **Tools**: mcp__claude-api__send-message, Write, Bash
- **Capabilities**:
  - Create .xlsx files via Python openpyxl
  - Generate charts and pivot tables
  - Apply formatting and formulas

### office-slide-consultant.md
- **Purpose**: Generate PowerPoint presentations
- **Tools**: mcp__claude-api__send-message, Write, Bash
- **Capabilities**:
  - Create .pptx files via Python python-pptx
  - Apply McKinsey pyramid principle
  - Generate structured presentations

## Command Specifications

### create-excel.md
```yaml
name: create-excel
description: Generate Excel spreadsheet with data and analysis
implementation: |
  1. Gather requirements
  2. Launch office-excel-consultant agent
  3. Generate and validate output
```

### create-presentation.md
```yaml
name: create-presentation
description: Generate PowerPoint presentation
implementation: |
  1. Define structure and content
  2. Launch office-slide-consultant agent
  3. Apply formatting and export
```

## Distribution Rules

### MANIFEST Entry
```yaml
domain: office-tools
visibility: public
distribution:
  push:
    - pattern: "office-*"
      targets: ["all-domains"]
      mode: "reference"
```

## Success Criteria

1. Single source of truth for office tools
2. No duplicates across domains
3. Clear naming with office- prefix
4. Works in both consolidated and distributed setups
5. Accessible from all domains that need it