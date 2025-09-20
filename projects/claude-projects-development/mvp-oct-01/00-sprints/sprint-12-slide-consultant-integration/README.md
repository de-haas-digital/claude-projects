# Sprint 12: Slide Consultant Integration

## Overview
Integrate framework-slide-consultant agent into the research workflow to enable automatic generation of management presentations using McKinsey pyramid principles.

## Goals
1. **Template Discovery**: Automatically detect and use PPTX templates from 00-pm/ folders
2. **Research Integration**: Connect slide generation to research sprint outputs
3. **Workflow Automation**: Create hooks and commands for seamless presentation creation
4. **Quality Assurance**: Ensure presentations follow McKinsey standards

## Deliverables

### Phase 1: Architecture
- [ ] Template detection mechanism design
- [ ] Research-to-presentation workflow mapping
- [ ] Integration points specification

### Phase 2: Operations
- [ ] Hook implementation for presentation triggers
- [ ] Command creation for manual invocation
- [ ] Template handling logic

### Phase 3: Testing
- [ ] End-to-end workflow validation
- [ ] Template detection testing
- [ ] Quality gate verification

## Success Criteria
- Automatic template detection from 00-pm/ folders
- Seamless research-to-presentation pipeline
- McKinsey pyramid structure compliance
- 60-second execution time limit

## Technical Requirements
- Must check for .pptx templates in project 00-pm/ directories
- Fall back to default template if none found
- Preserve research citations and sources
- Generate executive-ready content

## Integration Points
1. **Deep Research Output**: Connect to synthesis phase
2. **Template Library**: 00-pm/ folder scanning
3. **Claude API**: PowerPoint generation via MCP
4. **Quality Gates**: Pyramid principle validation