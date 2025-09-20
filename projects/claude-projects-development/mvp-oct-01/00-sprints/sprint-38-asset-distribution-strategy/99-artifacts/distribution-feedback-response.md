# Distribution Feedback Response & Missing Projects

## Your Key Feedback Points

### 1. ✅ AGREED: Installation assets should stay in installation domain
- `post-installation-system-*` hooks → Keep in installation domain, not root
- `pre-installation-system-*` hooks → Keep in installation domain, not root
- Installation commands → Keep in installation domain subfolder
- **Action**: Move entire installation-system domain to FRAMEWORK repo as-is

### 2. ✅ AGREED: Universal-auto-distribute.sh needs clarification
- You noted: "does not follow domain naming logic, is it orphaned?"
- **Answer**: It's the main distribution engine, should be `builder-auto-distribute.sh`
- **Action**: Rename to follow naming convention

### 3. ✅ CRITICAL: Scripts need domain naming convention
- You noted: "we need to have a naming convention that shows to which domain it belongs"
- **Proposed convention**:
  - `framework-*.sh` → Core framework scripts
  - `builder-*.sh` → Builder/distribution scripts
  - `{domain}-*.sh` → Domain-specific scripts
- **Action**: Rename all scripts to follow convention

### 4. ✅ SMART: Office tools should be separate domain
- You noted: "we need to create a new domain office-tools"
- Move `framework-excel-consultant.md` → `office-tools` domain
- Move `framework-slide-consultant.md` → `office-tools` domain
- **Action**: Create new office-tools domain in FRAMEWORK repo

### 5. ✅ IMPORTANT: Deep-research & lean-canvas to FRAMEWORK
- You marked all their assets as "FRAMEWORK" not "PROJECTS"
- This makes sense - they're reusable framework capabilities
- **Action**: Move these domains to FRAMEWORK repo

### 6. ❓ CLARIFICATION: Smart-switch command
- You asked: "what is that?"
- **Answer**: It's an intelligent context switcher for switching between domains/projects automatically
- Part of the builder toolset for development productivity

---

## MISSING: Individual Projects Structure

You're absolutely right - we need to show WHERE these projects will live after distribution!

### After Distribution - Repository Structure

#### 📦 FRAMEWORK Repository (PUBLIC)
```
framework/
├── .claude/
│   ├── agents/
│   │   └── (none at root - all in domains)
│   ├── hooks/
│   │   ├── framework-design-approval-gate.sh
│   │   ├── framework-sprint-closedown.sh
│   │   ├── framework-sync-docs.sh
│   │   ├── framework-trigger-docs.sh
│   │   ├── framework-trigger-validation.sh
│   │   ├── framework-approval-enforcement.sh
│   │   ├── framework-check-boundary.sh
│   │   ├── framework-enforce-initialization.sh
│   │   ├── framework-enforce-sprint-structure.sh
│   │   ├── framework-install-validate.sh
│   │   ├── framework-validate-sprint-naming.sh
│   │   ├── framework-validate-structure.sh
│   │   ├── framework-trigger-switch.sh
│   │   └── framework-check-quality.sh
│   ├── output-styles/
│   │   ├── framework.md
│   │   └── documentation-writer.md
│   ├── commands/
│   │   ├── push-to-remotes.md
│   │   ├── new-sprint.md
│   │   └── workspace-init.md
│   └── scripts/
│       ├── framework-asset-validator.sh
│       ├── framework-install.sh
│       ├── framework-commit-remotes.sh
│       ├── framework-domain-symlinks.sh
│       ├── framework-git-remotes.sh
│       ├── framework-setup-repos.sh
│       └── framework-update-repos.sh
│
└── domains/
    ├── installation-system/
    │   └── .claude/
    │       ├── agents/
    │       │   ├── installation-issue-reporter.md
    │       │   ├── installation-system-environment-checker.md
    │       │   ├── installation-system-gap-detector.md
    │       │   ├── installation-system-orchestrator.md
    │       │   └── installation-system-validator.md
    │       ├── hooks/
    │       │   ├── installation-system-gap-detector.sh
    │       │   ├── installation-system-verify.sh
    │       │   ├── installation-terminal-config-validate.sh
    │       │   └── installation-terminal-check.sh
    │       ├── output-styles/
    │       │   └── installation-system.md
    │       └── commands/
    │           ├── install-framework.md
    │           ├── install-headless.md
    │           └── validate-installation.md
    │
    ├── deep-research/
    │   └── .claude/
    │       ├── agents/
    │       │   ├── deep-research-citation-manager.md
    │       │   ├── deep-research-executor.md
    │       │   ├── deep-research-fact-checker.md
    │       │   ├── deep-research-knowledge-builder.md
    │       │   ├── deep-research-parallel-validator.md
    │       │   ├── deep-research-planner.md
    │       │   ├── deep-research-question-refiner.md
    │       │   ├── deep-research-sprint-planner.md
    │       │   ├── deep-research-synthesizer.md
    │       │   └── service-handler.md
    │       ├── hooks/
    │       │   ├── research-check-quality.sh
    │       │   ├── research-check-transition.sh
    │       │   ├── research-validate-iteration.sh
    │       │   ├── research-validate-knowledge.sh
    │       │   ├── research-guard-citations.sh
    │       │   └── research-validate-plan.sh
    │       ├── output-styles/
    │       │   └── deep-research.md
    │       └── commands/
    │           ├── create-presentation.md
    │           └── deep-research/
    │               ├── cite-manage.md
    │               ├── fact-check.md
    │               ├── knowledge-expand.md
    │               ├── parallel-search.md
    │               ├── research-plan.md
    │               └── research-synthesize.md
    │
    ├── lean-canvas/
    │   └── .claude/
    │       ├── agents/
    │       │   ├── lean-canvas-creator.md
    │       │   ├── lean-canvas-iterator.md
    │       │   ├── lean-canvas-researcher.md
    │       │   ├── lean-canvas-synthesizer.md
    │       │   ├── lean-canvas-validator.md
    │       │   └── service-requester.md
    │       ├── hooks/
    │       │   ├── canvas-check-iteration.sh
    │       │   ├── canvas-request-research.sh
    │       │   ├── canvas-trigger-validation.sh
    │       │   ├── service-request-monitor.sh
    │       │   ├── canvas-check-research-response.sh
    │       │   ├── canvas-validate-structure.sh
    │       │   └── canvas-quality-check.sh
    │       ├── output-styles/
    │       │   └── lean-canvas.md
    │       └── commands/
    │           ├── canvas-compare.md
    │           ├── canvas-create.md
    │           ├── canvas-iterate.md
    │           ├── canvas-pivot.md
    │           ├── canvas-research.md
    │           ├── canvas-validate.md
    │           ├── check-research.md
    │           └── request-research.md
    │
    ├── communication/
    │   └── .claude/
    │       ├── agents/
    │       │   ├── communication-editorial-validator.md
    │       │   ├── communication-message-optimizer.md
    │       │   ├── communication-readme-architect.md
    │       │   ├── communication-research-integrator.md
    │       │   └── communication-segment-analyzer.md
    │       ├── hooks/
    │       │   ├── communication-message-bus-relay.sh
    │       │   ├── communication-quality-gate.sh
    │       │   ├── communication-segment-check.sh
    │       │   └── communication-template-selector.sh
    │       ├── output-styles/
    │       │   └── communication.md
    │       └── commands/
    │           ├── generate-messaging.md
    │           ├── message-test.md
    │           ├── optimize-content.md
    │           └── segment-analyzer.md
    │
    └── office-tools/  [NEW DOMAIN]
        └── .claude/
            ├── agents/
            │   ├── office-excel-consultant.md
            │   └── office-slide-consultant.md
            └── commands/
                ├── create-excel.md
                └── create-presentation.md
```

#### 📦 BUILDER Repository (PRIVATE)
```
builder/
├── .claude/
│   ├── agents/
│   │   ├── claude-projects-builder.md
│   │   ├── claude-projects-deployment-coordinator.md
│   │   ├── claude-projects-documentation-generator.md
│   │   ├── claude-projects-hook-manager.md
│   │   ├── claude-projects-subagent-builder.md
│   │   ├── claude-projects-test-runner.md
│   │   └── claude-projects-validation-specialist.md
│   ├── hooks/
│   │   ├── builder-auto-distribute.sh (renamed from universal-auto-distribute.sh)
│   │   ├── claude-projects-development-auto-distribute.sh
│   │   └── builder-trigger-validation.sh (renamed from universal-trigger-validation.sh)
│   ├── output-styles/
│   │   └── claude-projects-builder.md
│   ├── commands/
│   │   ├── auto-switch.md
│   │   ├── docs-bridge.md
│   │   ├── docs-development.md
│   │   ├── guardian-validate.md
│   │   └── smart-switch.md
│   └── scripts/
│       ├── builder-distribute-hub.sh
│       ├── builder-distribution-engine.sh
│       ├── builder-distribution-registry.sh
│       ├── builder-manifest-processor.sh
│       ├── builder-sync-hub.sh
│       ├── builder-collect-secrets.sh
│       └── builder-distribute-agents.sh
```

#### 📦 PROJECTS Repository (PUBLIC)
```
projects/
├── README.md
└── examples/
    ├── e-commerce-platform/
    │   └── .claude/
    │       └── (user's custom implementation)
    ├── saas-dashboard/
    │   └── .claude/
    │       └── (user's custom implementation)
    └── mobile-app/
        └── .claude/
            └── (user's custom implementation)
```

---

## Revised Distribution Summary

Based on your feedback:

| Repository | Domains/Components | Total Assets |
|------------|-------------------|--------------|
| **FRAMEWORK** | Core hooks, scripts, commands + installation-system, deep-research, lean-canvas, communication, office-tools domains | ~140 |
| **BUILDER** | claude-projects-development assets only | ~22 |
| **PROJECTS** | Example user projects (empty templates) | ~0 (users create) |

## Key Changes from Your Feedback

1. ✅ Installation assets stay in installation-system domain
2. ✅ Deep-research & lean-canvas moved to FRAMEWORK (per your decision)
3. ✅ Communication moved to FRAMEWORK (per your decision)
4. ✅ New office-tools domain created for Excel/PPT consultants
5. ✅ All scripts renamed with domain prefixes
6. ✅ Deleted duplicate framework commands from domains
7. ✅ Removed CLAUDE.md files from domains (as you marked for deletion)

## Action Items

1. **Rename all scripts** with domain prefixes
2. **Create office-tools domain** for Excel/PPT assets
3. **Move domains to FRAMEWORK** as complete units
4. **Delete 68 duplicate files**
5. **Rename universal-* to builder-***