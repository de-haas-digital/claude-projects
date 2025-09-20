# Distribution Action Plan

## Editable Distribution Decisions

### Phase 1: Immediate Actions (Sprint 38)

| Action | Asset | From | To | Approved | Notes |
|--------|-------|------|-----|----------|-------|
| Remove Duplicates | framework hooks (18 files) | projects/*/hooks/ | DELETE | [ ] | Keep only in root |
| Remove Duplicates | framework-excel-consultant.md | projects/*/agents/ | DELETE | [ ] | Keep only in root |
| Remove Duplicates | framework-slide-consultant.md | projects/*/agents/ | DELETE | [ ] | Keep only in root |
| Consolidate | push-to-remotes.md | Multiple | root/.claude/commands/ | [ ] | Single source |
| Consolidate | documentation-writer.md | Multiple | root/.claude/output-styles/ | [ ] | Single source |

### Phase 2: Repository Separation (Sprint 39)

| Action | Asset Group | Count | Target Repo | Approved | Notes |
|--------|-------------|-------|-------------|----------|-------|
| Move | claude-projects-* agents | 7 | builder | [ ] | Meta-system |
| Move | claude-projects-builder style | 1 | builder | [ ] | Builder workflow |
| Move | Builder commands | 6 | builder | [ ] | Dev tools |
| Move | universal-auto-distribute.sh | 1 | builder | [ ] | Distribution |
| Move | distribute-to-hub.sh | 1 | builder | [ ] | Distribution |
| Move | Installation system | 6 | framework | [ ] | Core install |
| Move | Deep-research domain | 25 | projects | [ ] | Example |
| Move | Lean-canvas domain | 23 | projects | [ ] | Example |
| Move | Communication domain | 15 | projects | [ ] | Example |

### Phase 3: MANIFEST Configuration

| MANIFEST Rule | Source | Target | Pattern | Approved | Notes |
|---------------|--------|--------|---------|----------|-------|
| Framework Distribution | framework/.claude/hooks/* | projects/*/hooks/ | framework-* | [ ] | Auto-sync |
| Excel Consultant | framework/.claude/agents/framework-excel-consultant.md | projects/*/agents/ | All domains | [ ] | Shared |
| Slide Consultant | framework/.claude/agents/framework-slide-consultant.md | projects/*/agents/ | All domains | [ ] | Shared |
| Documentation Writer | framework/.claude/output-styles/documentation-writer.md | projects/*/output-styles/ | Select domains | [ ] | As needed |
| Push to Remotes | framework/.claude/commands/push-to-remotes.md | projects/*/commands/ | All domains | [ ] | Git ops |

## Custom Overrides Section

### Your Manual Adjustments

Add any custom distribution decisions here:

| Asset | Original Target | New Target | Reason |
|-------|-----------------|------------|---------|
| _(edit me)_ | _(original)_ | _(new)_ | _(why)_ |
| | | | |
| | | | |
| | | | |
| | | | |

### Domain-Specific Exceptions

Specify any domain that should NOT receive certain framework assets:

| Domain | Exclude Asset | Reason |
|--------|---------------|---------|
| _(edit me)_ | _(asset)_ | _(why)_ |
| | | |
| | | |
| | | |

## Validation Checklist

Before executing distribution:

- [ ] Review all duplicates marked for deletion
- [ ] Confirm builder/framework separation
- [ ] Validate MANIFEST rules
- [ ] Check domain dependencies
- [ ] Test with framework-distribution-test
- [ ] Backup current structure
- [ ] Create migration scripts
- [ ] Document rollback procedure

## Notes Section

_Add your notes, concerns, or questions here:_

---

---

---