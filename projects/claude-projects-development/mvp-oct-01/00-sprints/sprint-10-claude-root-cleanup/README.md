# Sprint 10: Claude Root Cleanup

## Sprint Goals

Clean up the root `.claude` directory after Sprint 08 changes to ensure proper organization and distribution model compliance.

## Context

Sprint 08 introduced significant changes to the framework structure. This sprint focuses on cleaning up the master `.claude` directory to:
- Remove obsolete components
- Organize files by domain
- Update distribution manifests
- Ensure consistency with new architecture

## Deliverables

1. **Cleaned Settings Files**
   - Remove backup files
   - Consolidate settings configurations
   - Document settings structure

2. **Organized Component Directories**
   - Audit agents/ for obsolete or duplicate files
   - Organize hooks/ by domain and purpose
   - Clean output-styles/ directory

3. **Updated MANIFEST Files**
   - Update component MANIFESTs for proper distribution
   - Ensure public/private separation
   - Document distribution rules

4. **Validation Report**
   - Component validation results
   - Distribution test results
   - Issues resolved

## Methodology

### Phase 1: Analysis
- Inventory all components
- Identify obsolete/duplicate files
- Map domain ownership

### Phase 2: Cleanup
- Remove obsolete files
- Reorganize by domain
- Update configurations

### Phase 3: Validation
- Test all components
- Verify distribution
- Document changes

## Success Criteria

- [ ] All obsolete files removed
- [ ] Components properly organized by domain
- [ ] MANIFEST files accurately reflect distribution
- [ ] All components validate successfully
- [ ] Documentation updated

## Timeline

- **Start**: Sprint 10
- **Duration**: 1 sprint cycle
- **Priority**: High (framework maintenance)