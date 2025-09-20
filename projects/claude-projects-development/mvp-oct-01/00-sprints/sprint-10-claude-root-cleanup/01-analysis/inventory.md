# .claude Directory Inventory and Analysis

## Current Structure

### Settings Files
- `settings.json` - Main settings file
- `settings.json.backup-sprint56` - OLD BACKUP (should remove)
- `settings.local.json` - Local overrides

**Issues Found:**
- Backup file from Sprint 56 should be removed
- Need to verify settings.json structure matches new format

### Agents Directory (18 files)
- **Claude Projects Domain (5):**
  - claude-projects-documentation-generator.md
  - claude-projects-hook-manager.md
  - claude-projects-subagent-builder.md
  - claude-projects-test-runner.md
  - claude-projects-validation-specialist.md

- **Deep Research Domain (10):**
  - deep-research-citation-manager.md
  - deep-research-executor.md (+ schema.json)
  - deep-research-fact-checker.md
  - deep-research-knowledge-builder.md
  - deep-research-parallel-validator.md
  - deep-research-planner.md
  - deep-research-question-refiner.md
  - deep-research-sprint-planner.md
  - deep-research-synthesizer.md

- **Other Files:**
  - .DS_Store (system file, can be gitignored)

### Hooks Directory (22 files)
- **Framework Hooks (10):**
  - pre-framework-enforce-sprint-structure.sh
  - pre-framework-enforce-initialization.sh
  - pre-framework-approval-enforcement.sh
  - pre-framework-validate-structure.sh
  - pre-framework-validate-sprint-naming.sh
  - pre-framework-check-boundary.sh
  - post-framework-design-approval-gate.sh
  - post-framework-sprint-closedown.sh
  - post-framework-trigger-validation.sh
  - post-framework-sync-docs.sh
  - post-framework-trigger-docs.sh
  - prompt-framework-trigger-switch.sh
  - stop-framework-check-quality.sh

- **Research Domain Hooks (8):**
  - pre-research-guard-citations.sh
  - pre-research-validate-plan.sh
  - post-research-check-quality.sh
  - post-research-check-transition.sh
  - post-research-validate-iteration.sh
  - post-research-validate-knowledge.sh

- **Documentation:**
  - MANIFEST.md

### Output-Styles Directory
Need to check contents...

### Commands Directory
Need to check contents...

### Scripts Directory
Need to check contents...

## Cleanup Actions Needed

1. **Immediate Removals:**
   - settings.json.backup-sprint56
   - .DS_Store files (add to .gitignore)

2. **Verification Needed:**
   - settings.json format compliance
   - settings.local.json purpose and necessity
   - deep-research-executor-schema.json location (should it be elsewhere?)

3. **Organization:**
   - Agents are well organized by domain prefix
   - Hooks are well organized by domain prefix
   - Need to check output-styles organization

4. **MANIFEST Updates:**
   - hooks/MANIFEST.md needs review after Sprint 08
   - May need agents/MANIFEST.md
   - May need output-styles/MANIFEST.md