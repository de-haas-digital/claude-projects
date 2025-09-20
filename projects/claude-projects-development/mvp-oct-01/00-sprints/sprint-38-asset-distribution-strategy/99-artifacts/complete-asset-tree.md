# Complete Asset Directory Tree

## Root Framework Structure
```
claude-projects/
└── .claude/
    ├── agents/
    │   ├── installation-terminal-configurator.md
    │   └── archive-sprint21-testing/              [ARCHIVE - IGNORE]
    │       ├── README.md
    │       ├── framework-slide-consultant-v2.md
    │       ├── pyramid-pptx-generator.md
    │       ├── simple-pptx-generator.md
    │       └── test-pptx-consultant.md
    │
    ├── hooks/
    │   ├── MANIFEST.md                            [DISTRIBUTION RULES]
    │   ├── post-framework-design-approval-gate.sh
    │   ├── post-framework-sprint-closedown.sh
    │   ├── post-framework-sync-docs.sh
    │   ├── post-framework-trigger-docs.sh
    │   ├── post-framework-trigger-validation.sh
    │   ├── post-installation-system-gap-detector.sh
    │   ├── post-installation-system-verify.sh
    │   ├── pre-framework-approval-enforcement.sh
    │   ├── pre-framework-check-boundary.sh
    │   ├── pre-framework-enforce-initialization.sh
    │   ├── pre-framework-enforce-sprint-structure.sh
    │   ├── pre-framework-install-validate.sh
    │   ├── pre-framework-validate-sprint-naming.sh
    │   ├── pre-framework-validate-structure.sh
    │   ├── pre-installation-system-gap-detector.sh
    │   ├── prompt-framework-trigger-switch.sh
    │   ├── stop-framework-check-quality.sh
    │   ├── universal-auto-distribute.sh           [BUILDER ASSET]
    │   └── [system files: .validation-state.json, registry.json, *.log]
    │
    ├── output-styles/
    │   └── framework.md
    │
    ├── commands/
    │   ├── push-to-remotes.md
    │   ├── framework/
    │   │   └── create-presentation.md
    │   └── installation/
    │       ├── install-framework.md
    │       ├── install-headless.md
    │       └── validate-installation.md
    │
    ├── scripts/                                    [OPERATIONAL TOOLS]
    │   ├── asset-validator.sh
    │   ├── claude-install
    │   ├── collect-secrets.sh
    │   ├── commit-to-remotes.sh
    │   ├── create-domain-symlinks.sh
    │   ├── create-domain-symlinks-direct.sh
    │   ├── create-public-domain-symlinks.sh
    │   ├── detect-screen-size.sh
    │   ├── distribute-framework-agents.sh
    │   ├── distribution-engine.sh
    │   ├── distribution-registry.sh
    │   ├── git-check-remotes.sh
    │   ├── manifest-processor.sh
    │   ├── push-to-all-remotes.sh
    │   ├── setup-remotes.sh
    │   ├── setup-repos.sh
    │   ├── sync-to-hub.sh
    │   └── update-all-repos.sh
    │
    └── logs/                                       [SYSTEM LOGS]
        ├── asset-validator.log
        └── distribution-engine.log
```

## Project Domains Structure

### 📦 projects/claude-projects-development/
```
projects/claude-projects-development/
└── .claude/
    ├── agents/
    │   ├── claude-projects-builder.md             → BUILDER
    │   ├── claude-projects-deployment-coordinator.md → BUILDER
    │   ├── claude-projects-documentation-generator.md → BUILDER
    │   ├── claude-projects-hook-manager.md        → BUILDER
    │   ├── claude-projects-subagent-builder.md    → BUILDER
    │   ├── claude-projects-test-runner.md         → BUILDER
    │   ├── claude-projects-validation-specialist.md → BUILDER
    │   ├── framework-excel-consultant.md          → FRAMEWORK [DUPLICATE]
    │   └── framework-slide-consultant.md          → FRAMEWORK [DUPLICATE]
    │
    ├── hooks/
    │   ├── post-claude-projects-development-auto-distribute.sh → BUILDER
    │   ├── post-framework-design-approval-gate.sh → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sprint-closedown.sh     → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sync-docs.sh            → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-docs.sh         → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-approval-enforcement.sh  → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-check-boundary.sh        → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-initialization.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-sprint-structure.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-sprint-naming.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-structure.sh    → FRAMEWORK [DUPLICATE]
    │   ├── prompt-framework-trigger-switch.sh     → FRAMEWORK [DUPLICATE]
    │   ├── stop-framework-check-quality.sh        → FRAMEWORK [DUPLICATE]
    │   └── universal-trigger-validation.sh        → BUILDER
    │
    ├── output-styles/
    │   ├── claude-projects-builder.md             → BUILDER
    │   └── documentation-writer.md                → FRAMEWORK [DUPLICATE]
    │
    ├── commands/
    │   ├── auto-switch.md                         → BUILDER
    │   ├── docs-bridge.md                         → BUILDER
    │   ├── docs-development.md                    → BUILDER
    │   ├── docs-framework.md                      → FRAMEWORK
    │   ├── guardian-validate.md                   → BUILDER
    │   ├── new-sprint.md                          → FRAMEWORK
    │   ├── smart-switch.md                        → BUILDER
    │   └── workspace-init.md                      → FRAMEWORK
    │
    ├── scripts/
    │   └── distribute-to-hub.sh                   → BUILDER
    │
    └── [settings files: settings.json, settings.local.json]
```

### 📦 projects/deep-research/
```
projects/deep-research/
└── .claude/
    ├── agents/
    │   ├── deep-research-citation-manager.md      → PROJECTS
    │   ├── deep-research-executor.md              → PROJECTS
    │   ├── deep-research-fact-checker.md          → PROJECTS
    │   ├── deep-research-knowledge-builder.md     → PROJECTS
    │   ├── deep-research-parallel-validator.md    → PROJECTS
    │   ├── deep-research-planner.md               → PROJECTS
    │   ├── deep-research-question-refiner.md      → PROJECTS
    │   ├── deep-research-sprint-planner.md        → PROJECTS
    │   ├── deep-research-synthesizer.md           → PROJECTS
    │   ├── framework-distribution-test.md         → BUILDER [TEST]
    │   ├── framework-excel-consultant.md          → FRAMEWORK [DUPLICATE]
    │   ├── framework-slide-consultant.md          → FRAMEWORK [DUPLICATE]
    │   └── service-handler.md                     → PROJECTS
    │
    ├── hooks/
    │   ├── post-framework-design-approval-gate.sh → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sprint-closedown.sh     → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sync-docs.sh            → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-docs.sh         → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-validation.sh   → FRAMEWORK [DUPLICATE]
    │   ├── post-research-check-quality.sh         → PROJECTS
    │   ├── post-research-check-transition.sh      → PROJECTS
    │   ├── post-research-validate-iteration.sh    → PROJECTS
    │   ├── post-research-validate-knowledge.sh    → PROJECTS
    │   ├── pre-framework-approval-enforcement.sh  → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-check-boundary.sh        → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-initialization.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-sprint-structure.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-sprint-naming.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-structure.sh    → FRAMEWORK [DUPLICATE]
    │   ├── pre-research-guard-citations.sh        → PROJECTS
    │   ├── pre-research-validate-plan.sh          → PROJECTS
    │   ├── prompt-framework-trigger-switch.sh     → FRAMEWORK [DUPLICATE]
    │   └── stop-framework-check-quality.sh        → FRAMEWORK [DUPLICATE]
    │
    ├── output-styles/
    │   └── deep-research.md                       → PROJECTS
    │
    ├── commands/
    │   ├── create-presentation.md                 → PROJECTS
    │   └── deep-research/
    │       ├── cite-manage.md                     → PROJECTS
    │       ├── fact-check.md                      → PROJECTS
    │       ├── knowledge-expand.md                → PROJECTS
    │       ├── parallel-search.md                 → PROJECTS
    │       ├── research-plan.md                   → PROJECTS
    │       └── research-synthesize.md             → PROJECTS
    │
    └── CLAUDE.md                                   → PROJECTS
```

### 📦 projects/lean-canvas/
```
projects/lean-canvas/
└── .claude/
    ├── agents/
    │   ├── framework-distribution-test.md         → BUILDER [TEST]
    │   ├── framework-excel-consultant.md          → FRAMEWORK [DUPLICATE]
    │   ├── framework-slide-consultant.md          → FRAMEWORK [DUPLICATE]
    │   ├── lean-canvas-creator.md                 → PROJECTS
    │   ├── lean-canvas-iterator.md                → PROJECTS
    │   ├── lean-canvas-researcher.md              → PROJECTS
    │   ├── lean-canvas-synthesizer.md             → PROJECTS
    │   ├── lean-canvas-validator.md               → PROJECTS
    │   └── service-requester.md                   → PROJECTS
    │
    ├── hooks/
    │   ├── MANIFEST.md                            → PROJECTS
    │   ├── post-canvas-check-iteration.sh         → PROJECTS
    │   ├── post-canvas-request-research.sh        → PROJECTS
    │   ├── post-canvas-trigger-validation.sh      → PROJECTS
    │   ├── post-framework-trigger-validation.sh   → FRAMEWORK [DUPLICATE]
    │   ├── post-service-request-monitor.sh        → PROJECTS
    │   ├── pre-canvas-check-research-response.sh  → PROJECTS
    │   ├── pre-canvas-validate-structure.sh       → PROJECTS
    │   ├── pre-framework-check-boundary.sh        → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-structure.sh    → FRAMEWORK [DUPLICATE]
    │   ├── stop-canvas-quality-check.sh           → PROJECTS
    │   └── stop-framework-check-quality.sh        → FRAMEWORK [DUPLICATE]
    │
    ├── output-styles/
    │   └── lean-canvas.md                         → PROJECTS
    │
    └── commands/
        ├── canvas-compare.md                      → PROJECTS
        ├── canvas-create.md                       → PROJECTS
        ├── canvas-iterate.md                      → PROJECTS
        ├── canvas-pivot.md                        → PROJECTS
        ├── canvas-research.md                     → PROJECTS
        ├── canvas-validate.md                     → PROJECTS
        ├── check-research.md                      → PROJECTS
        └── request-research.md                    → PROJECTS
```

### 📦 projects/installation-system/
```
projects/installation-system/
└── .claude/
    ├── agents/
    │   ├── installation-issue-reporter.md         → FRAMEWORK
    │   ├── installation-system-environment-checker.md → FRAMEWORK
    │   ├── installation-system-gap-detector.md    → FRAMEWORK
    │   ├── installation-system-orchestrator.md    → FRAMEWORK
    │   └── installation-system-validator.md       → FRAMEWORK
    │
    ├── hooks/
    │   ├── MANIFEST.md                            → FRAMEWORK
    │   ├── post-framework-design-approval-gate.sh → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sprint-closedown.sh     → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sync-docs.sh            → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-terminal-config-validate.sh → FRAMEWORK
    │   ├── post-framework-trigger-docs.sh         → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-validation.sh   → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-approval-enforcement.sh  → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-check-boundary.sh        → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-initialization.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-sprint-structure.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-install-validate.sh      → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-terminal-check.sh        → FRAMEWORK
    │   ├── pre-framework-validate-sprint-naming.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-structure.sh    → FRAMEWORK [DUPLICATE]
    │   ├── prompt-framework-trigger-switch.sh     → FRAMEWORK [DUPLICATE]
    │   └── stop-framework-check-quality.sh        → FRAMEWORK [DUPLICATE]
    │
    ├── output-styles/
    │   └── installation-system.md                 → FRAMEWORK
    │
    └── commands/
        └── push-to-remotes.md                     → FRAMEWORK [DUPLICATE]
```

### 📦 projects/communication/
```
projects/communication/
└── .claude/
    ├── agents/
    │   ├── communication-editorial-validator.md   → PROJECTS
    │   ├── communication-message-optimizer.md     → PROJECTS
    │   ├── communication-readme-architect.md      → PROJECTS
    │   ├── communication-research-integrator.md   → PROJECTS
    │   └── communication-segment-analyzer.md      → PROJECTS
    │
    ├── hooks/
    │   ├── post-communication-message-bus-relay.sh → PROJECTS
    │   ├── post-framework-communication-quality-gate.sh → PROJECTS
    │   ├── post-framework-design-approval-gate.sh → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sprint-closedown.sh     → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-sync-docs.sh            → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-docs.sh         → FRAMEWORK [DUPLICATE]
    │   ├── post-framework-trigger-validation.sh   → FRAMEWORK [DUPLICATE]
    │   ├── pre-communication-segment-check.sh     → PROJECTS
    │   ├── pre-framework-approval-enforcement.sh  → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-check-boundary.sh        → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-communication-template-selector.sh → PROJECTS
    │   ├── pre-framework-enforce-initialization.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-enforce-sprint-structure.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-install-validate.sh      → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-sprint-naming.sh → FRAMEWORK [DUPLICATE]
    │   ├── pre-framework-validate-structure.sh    → FRAMEWORK [DUPLICATE]
    │   ├── prompt-framework-trigger-switch.sh     → FRAMEWORK [DUPLICATE]
    │   └── stop-framework-check-quality.sh        → FRAMEWORK [DUPLICATE]
    │
    ├── output-styles/
    │   ├── communication.md                       → PROJECTS
    │   └── documentation-writer.md                → FRAMEWORK [DUPLICATE]
    │
    └── commands/
        ├── generate-messaging.md                  → PROJECTS
        ├── message-test.md                        → PROJECTS
        ├── optimize-content.md                    → PROJECTS
        ├── push-to-remotes.md                     → FRAMEWORK [DUPLICATE]
        └── segment-analyzer.md                    → PROJECTS
```

### 📦 projects/templates/
```
projects/templates/
└── .claude/
    └── agents/
        ├── framework-distribution-test.md         → BUILDER [TEST]
        ├── framework-excel-consultant.md          → FRAMEWORK [DUPLICATE]
        └── framework-slide-consultant.md          → FRAMEWORK [DUPLICATE]
```

## Summary Statistics

### Distribution Targets
| Target Repository | Unique Assets | Duplicates to Remove | Total After Cleanup |
|-------------------|---------------|---------------------|-------------------|
| **FRAMEWORK**     | 74            | 0                   | 74                |
| **BUILDER**       | 25            | 3 (test assets)     | 22                |
| **PROJECTS**      | 79            | 0                   | 79                |
| **TO DELETE**     | 0             | 65                  | 0                 |

### Duplication Analysis
- **Framework hooks**: 61 duplicate copies across domains
- **framework-excel-consultant.md**: 4 copies (keep 1)
- **framework-slide-consultant.md**: 4 copies (keep 1)
- **documentation-writer.md**: 2 copies (keep 1)
- **push-to-remotes.md**: 3 copies (keep 1)
- **framework-distribution-test.md**: 3 copies (builder test asset)

### Action Items
1. **Eliminate 65 duplicate files** from domain directories
2. **Move 25 builder assets** to private builder repository
3. **Move 79 project assets** to public projects repository
4. **Keep 74 framework assets** in public framework repository
5. **Configure MANIFEST rules** for automatic distribution