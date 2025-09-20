# Sprint 05: Deep Research Universal Compliance

## 🎯 Sprint Goal
Update the deep-research domain to fully comply with the universal project structure while maintaining its 4-phase research methodology.

## 🔴 Problem Statement

The deep-research output-style creates a non-compliant project structure that:
1. Omits the required `00-sprints/` directory
2. Places methodology phases at project root instead of within sprints
3. Doesn't create `.ceremony-state.json` files for workflow tracking
4. Bypasses framework enforcement hooks
5. Represents a legacy pattern from before universal standardization

## 📊 Root Cause Analysis

### Primary Cause
The deep-research output-style was created before the universal project structure was standardized in CLAUDE.md. It implements its own structural pattern that conflicts with framework requirements.

### Contributing Factors
- **Historical Legacy**: Created when domains had more structural autonomy
- **Misaligned Mental Model**: Treats methodology phases as project-level rather than sprint-level
- **Missing Validation**: No validation-specialist check during original creation
- **Documentation Gap**: Universal structure requirements not clearly communicated

## 🛠️ Corrective Actions

### 1. Structure Transformation
**Current (Non-Compliant)**:
```
projects/deep-research/{PROJECT}/
├── 00-pm/
├── 01-plan/        # Wrong: phase at project level
├── 02-search/      # Wrong: phase at project level
├── 03-validate/    # Wrong: phase at project level
├── 04-iterate/     # Wrong: phase at project level
└── 99-research/
```

**Target (Compliant)**:
```
projects/deep-research/{PROJECT}/
├── 00-pm/
├── 00-sprints/     # REQUIRED: Sprint container
│   └── sprint-{N}-{topic}/
│       ├── README.md
│       ├── .ceremony-state.json  # REQUIRED: Workflow tracking
│       ├── 01-plan/               # Correct: phase within sprint
│       ├── 02-search/             # Correct: phase within sprint
│       ├── 03-validate/           # Correct: phase within sprint
│       ├── 04-iterate/            # Correct: phase within sprint
│       └── 99-artifacts/
└── 99-research/    # Accumulates across sprints
```

### 2. Output-Style Updates
- Modify deep-research.md to create compliant structure
- Add sprint initialization with .ceremony-state.json
- Update all Task prompts to reference sprint paths
- Ensure compatibility with framework hooks

### 3. Migration Strategy
- Create migration script for existing projects
- Update all deep-research subagents
- Add validation gates at each phase
- Document the new workflow

## 📋 Deliverables

1. **Updated Output-Style**: `.claude/output-styles/deep-research.md` v2.0.0
2. **Migration Script**: For existing deep-research projects
3. **Updated Subagents**: All deep-research-* agents
4. **Validation Tests**: Ensure hook compatibility
5. **Documentation**: Updated workflow guide

## ⏱️ Timeline
- Phase 1 (Architecture): Define new structure - 2h
- Phase 2 (Implementation): Update components - 4h
- Phase 3 (Validation): Test and verify - 2h
- Phase 4 (Migration): Convert existing projects - 2h

## ✅ Success Criteria
- [ ] Deep-research creates 00-sprints/ directory
- [ ] All phases execute within sprints
- [ ] .ceremony-state.json created for each sprint
- [ ] Framework hooks execute successfully
- [ ] Existing projects can be migrated
- [ ] Validation-specialist passes all checks

## 🚀 Impact
This correction ensures:
- Consistent structure across all domains
- Framework hooks work universally
- Better project organization and tracking
- Compliance with architectural standards
- Future-proof research workflows