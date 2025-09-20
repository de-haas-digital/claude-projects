# Asset Distribution Worksheet

## Instructions
- **Target Repo**: My recommendation for where each file should go
- **Your Decision**: Leave blank to accept my recommendation, or write your override
- **Your Comments**: Add any notes, questions, or concerns

---

## ROOT FRAMEWORK ASSETS (.claude/)

### Agents
| File Path | Target Repo | Your Decision | Your Comments |
|-----------|-------------|---------------|---------------|
| .claude/agents/installation-terminal-configurator.md | **FRAMEWORK** | | |

### Hooks
| File Path                                               | Target Repo   | Your Decision | Your Comments                                        |
| ------------------------------------------------------- | ------------- | ------------- | ---------------------------------------------------- |
| .claude/hooks/post-framework-design-approval-gate.sh    | **FRAMEWORK** |               |                                                      |
| .claude/hooks/post-framework-sprint-closedown.sh        | **FRAMEWORK** |               |                                                      |
| .claude/hooks/post-framework-sync-docs.sh               | **FRAMEWORK** |               |                                                      |
| .claude/hooks/post-framework-trigger-docs.sh            | **FRAMEWORK** |               |                                                      |
| .claude/hooks/post-framework-trigger-validation.sh      | **FRAMEWORK** |               |                                                      |
| .claude/hooks/post-installation-system-gap-detector.sh  | **FRAMEWORK** |               | installation domain not root                         |
| .claude/hooks/post-installation-system-verify.sh        | **FRAMEWORK** |               | installation domain not root                         |
| .claude/hooks/pre-framework-approval-enforcement.sh     | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-check-boundary.sh           | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-enforce-initialization.sh   | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-enforce-sprint-structure.sh | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-install-validate.sh         | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-validate-sprint-naming.sh   | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-framework-validate-structure.sh       | **FRAMEWORK** |               |                                                      |
| .claude/hooks/pre-installation-system-gap-detector.sh   | **FRAMEWORK** |               | installation domain not root                         |
| .claude/hooks/prompt-framework-trigger-switch.sh        | **FRAMEWORK** |               |                                                      |
| .claude/hooks/stop-framework-check-quality.sh           | **FRAMEWORK** |               |                                                      |
| .claude/hooks/universal-auto-distribute.sh              | **BUILDER**   |               | does not follow domain naming logic, is it orphaned? |
| .claude/hooks/MANIFEST.md                               | **FRAMEWORK** |               |                                                      |

### Output Styles
| File Path | Target Repo | Your Decision | Your Comments |
|-----------|-------------|---------------|---------------|
| .claude/output-styles/framework.md | **FRAMEWORK** | | |

### Commands
| File Path                                              | Target Repo   | Your Decision                | Your Comments |
| ------------------------------------------------------ | ------------- | ---------------------------- | ------------- |
| .claude/commands/push-to-remotes.md                    | **FRAMEWORK** |                              |               |
| .claude/commands/framework/create-presentation.md      | **FRAMEWORK** |                              |               |
| .claude/commands/installation/install-framework.md     | **FRAMEWORK** | installation domain not root |               |
| .claude/commands/installation/install-headless.md      | **FRAMEWORK** | installation domain not root |               |
| .claude/commands/installation/validate-installation.md | **FRAMEWORK** | installation domain not root |               |

### Scripts
| File Path                                        | Target Repo   | Your Decision | Your Comments                                                             |
| ------------------------------------------------ | ------------- | ------------- | ------------------------------------------------------------------------- |
| .claude/scripts/asset-validator.sh               | **FRAMEWORK** |               | we need to have a naming convention that shows to which domain it belongs |
| .claude/scripts/claude-install                   | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/collect-secrets.sh               | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/commit-to-remotes.sh             | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/create-domain-symlinks.sh        | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/create-domain-symlinks-direct.sh | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/create-public-domain-symlinks.sh | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/detect-screen-size.sh            | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/distribute-framework-agents.sh   | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/distribution-engine.sh           | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/distribution-registry.sh         | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/git-check-remotes.sh             | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/manifest-processor.sh            | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/push-to-all-remotes.sh           | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/setup-remotes.sh                 | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/setup-repos.sh                   | **FRAMEWORK** |               | see above                                                                 |
| .claude/scripts/sync-to-hub.sh                   | **BUILDER**   |               | see above                                                                 |
| .claude/scripts/update-all-repos.sh              | **FRAMEWORK** |               | see above                                                                 |

---

## CLAUDE-PROJECTS-DEVELOPMENT DOMAIN

### Agents
| File Path                                                                                      | Target Repo            | Your Decision | Your Comments |
| ---------------------------------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/claude-projects-development/.claude/agents/claude-projects-builder.md                 | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-deployment-coordinator.md  | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-documentation-generator.md | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-hook-manager.md            | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-subagent-builder.md        | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-test-runner.md             | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/claude-projects-validation-specialist.md   | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/agents/framework-excel-consultant.md              | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/agents/framework-slide-consultant.md              | **DELETE** (duplicate) |               |               |

### Hooks
| File Path                                                                                              | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------------------------------------ | ---------------------- | ------------- | ------------- |
| projects/claude-projects-development/.claude/hooks/post-claude-projects-development-auto-distribute.sh | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/hooks/universal-trigger-validation.sh                     | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/hooks/post-framework-design-approval-gate.sh              | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/post-framework-sprint-closedown.sh                  | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/post-framework-sync-docs.sh                         | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/post-framework-trigger-docs.sh                      | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-approval-enforcement.sh               | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-check-boundary.sh                     | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-enforce-initialization.sh             | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-enforce-sprint-structure.sh           | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-validate-sprint-naming.sh             | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/pre-framework-validate-structure.sh                 | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/prompt-framework-trigger-switch.sh                  | **DELETE** (duplicate) |               |               |
| projects/claude-projects-development/.claude/hooks/stop-framework-check-quality.sh                     | **DELETE** (duplicate) |               |               |

### Output Styles
| File Path                                                                             | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/claude-projects-development/.claude/output-styles/claude-projects-builder.md | **BUILDER**            |               |               |
| projects/claude-projects-development/.claude/output-styles/documentation-writer.md    | **DELETE** (duplicate) |               |               |

### Commands
| File Path                                                                  | Target Repo   | Your Decision | Your Comments |
| -------------------------------------------------------------------------- | ------------- | ------------- | ------------- |
| projects/claude-projects-development/.claude/commands/auto-switch.md       | **BUILDER**   |               |               |
| projects/claude-projects-development/.claude/commands/docs-bridge.md       | **BUILDER**   |               |               |
| projects/claude-projects-development/.claude/commands/docs-development.md  | **BUILDER**   |               |               |
| projects/claude-projects-development/.claude/commands/docs-framework.md    | **FRAMEWORK** | delete        |               |
| projects/claude-projects-development/.claude/commands/guardian-validate.md | **BUILDER**   |               |               |
| projects/claude-projects-development/.claude/commands/new-sprint.md        | **FRAMEWORK** | delete        |               |
| projects/claude-projects-development/.claude/commands/smart-switch.md      | **BUILDER**   |               | what is that? |
| projects/claude-projects-development/.claude/commands/workspace-init.md    | **FRAMEWORK** | delete        |               |

### Scripts
| File Path                                                                 | Target Repo | Your Decision | Your Comments |
| ------------------------------------------------------------------------- | ----------- | ------------- | ------------- |
| projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh | **BUILDER** |               |               |

---

## DEEP-RESEARCH DOMAIN

### Agents
| File Path                                                                 | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/deep-research/.claude/agents/deep-research-citation-manager.md   | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-executor.md           | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-fact-checker.md       | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-knowledge-builder.md  | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-parallel-validator.md | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-planner.md            | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-question-refiner.md   | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-sprint-planner.md     | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/deep-research-synthesizer.md        | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/service-handler.md                  | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/agents/framework-distribution-test.md      | **DELETE** (test file) |               |               |
| projects/deep-research/.claude/agents/framework-excel-consultant.md       | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/agents/framework-slide-consultant.md       | **DELETE** (duplicate) |               |               |

### Hooks
| File Path                                                                      | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------------ | ---------------------- | ------------- | ------------- |
| projects/deep-research/.claude/hooks/post-research-check-quality.sh            | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/post-research-check-transition.sh         | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/post-research-validate-iteration.sh       | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/post-research-validate-knowledge.sh       | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/pre-research-guard-citations.sh           | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/pre-research-validate-plan.sh             | **PROJECTS**           | FRAMEWORK     |               |
| projects/deep-research/.claude/hooks/post-framework-design-approval-gate.sh    | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/post-framework-sprint-closedown.sh        | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/post-framework-sync-docs.sh               | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/post-framework-trigger-docs.sh            | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/post-framework-trigger-validation.sh      | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-approval-enforcement.sh     | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-check-boundary.sh           | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-enforce-initialization.sh   | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-enforce-sprint-structure.sh | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-validate-sprint-naming.sh   | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/pre-framework-validate-structure.sh       | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/prompt-framework-trigger-switch.sh        | **DELETE** (duplicate) |               |               |
| projects/deep-research/.claude/hooks/stop-framework-check-quality.sh           | **DELETE** (duplicate) |               |               |

### Output Styles
| File Path                                                     | Target Repo  | Your Decision | Your Comments |
| ------------------------------------------------------------- | ------------ | ------------- | ------------- |
| projects/deep-research/.claude/output-styles/deep-research.md | **PROJECTS** | FRAMEWORK     |               |

### Commands
| File Path                                                                    | Target Repo  | Your Decision | Your Comments |
| ---------------------------------------------------------------------------- | ------------ | ------------- | ------------- |
| projects/deep-research/.claude/commands/create-presentation.md               | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/cite-manage.md         | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/fact-check.md          | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/knowledge-expand.md    | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/parallel-search.md     | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/research-plan.md       | **PROJECTS** | FRAMEWORK     |               |
| projects/deep-research/.claude/commands/deep-research/research-synthesize.md | **PROJECTS** | FRAMEWORK     |               |

### Other
| File Path                                | Target Repo  | Your Decision | Your Comments |
| ---------------------------------------- | ------------ | ------------- | ------------- |
| projects/deep-research/.claude/CLAUDE.md | **PROJECTS** | delete        |               |

---

## LEAN-CANVAS DOMAIN

### Agents
| File Path                                                          | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------ | ---------------------- | ------------- | ------------- |
| projects/lean-canvas/.claude/agents/lean-canvas-creator.md         | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/lean-canvas-iterator.md        | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/lean-canvas-researcher.md      | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/lean-canvas-synthesizer.md     | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/lean-canvas-validator.md       | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/service-requester.md           | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/agents/framework-distribution-test.md | **DELETE** (test file) |               |               |
| projects/lean-canvas/.claude/agents/framework-excel-consultant.md  | **DELETE** (duplicate) |               |               |
| projects/lean-canvas/.claude/agents/framework-slide-consultant.md  | **DELETE** (duplicate) |               |               |

### Hooks
| File Path                                                                | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------ | ---------------------- | ------------- | ------------- |
| projects/lean-canvas/.claude/hooks/post-canvas-check-iteration.sh        | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/post-canvas-request-research.sh       | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/post-canvas-trigger-validation.sh     | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/post-service-request-monitor.sh       | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/pre-canvas-check-research-response.sh | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/pre-canvas-validate-structure.sh      | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/stop-canvas-quality-check.sh          | **PROJECTS**           | FRAMEWORK     |               |
| projects/lean-canvas/.claude/hooks/post-framework-trigger-validation.sh  | **DELETE** (duplicate) |               |               |
| projects/lean-canvas/.claude/hooks/pre-framework-check-boundary.sh       | **DELETE** (duplicate) |               |               |
| projects/lean-canvas/.claude/hooks/pre-framework-validate-structure.sh   | **DELETE** (duplicate) |               |               |
| projects/lean-canvas/.claude/hooks/stop-framework-check-quality.sh       | **DELETE** (duplicate) |               |               |
| projects/lean-canvas/.claude/hooks/MANIFEST.md                           | **PROJECTS**           | FRAMEWORK     |               |

### Output Styles
| File Path                                                 | Target Repo  | Your Decision | Your Comments |
| --------------------------------------------------------- | ------------ | ------------- | ------------- |
| projects/lean-canvas/.claude/output-styles/lean-canvas.md | **PROJECTS** | FRAMEWORK     |               |

### Commands
| File Path                                                 | Target Repo  | Your Decision | Your Comments |
| --------------------------------------------------------- | ------------ | ------------- | ------------- |
| projects/lean-canvas/.claude/commands/canvas-compare.md   | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/canvas-create.md    | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/canvas-iterate.md   | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/canvas-pivot.md     | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/canvas-research.md  | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/canvas-validate.md  | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/check-research.md   | **PROJECTS** | FRAMEWORK     |               |
| projects/lean-canvas/.claude/commands/request-research.md | **PROJECTS** | FRAMEWORK     |               |

---

## INSTALLATION-SYSTEM DOMAIN

### Agents
| File Path                                                                              | Target Repo   | Your Decision | Your Comments |
| -------------------------------------------------------------------------------------- | ------------- | ------------- | ------------- |
| projects/installation-system/.claude/agents/installation-issue-reporter.md             | **FRAMEWORK** |               |               |
| projects/installation-system/.claude/agents/installation-system-environment-checker.md | **FRAMEWORK** |               |               |
| projects/installation-system/.claude/agents/installation-system-gap-detector.md        | **FRAMEWORK** |               |               |
| projects/installation-system/.claude/agents/installation-system-orchestrator.md        | **FRAMEWORK** |               |               |
| projects/installation-system/.claude/agents/installation-system-validator.md           | **FRAMEWORK** |               |               |

### Hooks
| File Path                                                                             | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/installation-system/.claude/hooks/post-framework-terminal-config-validate.sh | **FRAMEWORK**          |               |               |
| projects/installation-system/.claude/hooks/pre-framework-terminal-check.sh            | **FRAMEWORK**          |               |               |
| projects/installation-system/.claude/hooks/post-framework-design-approval-gate.sh     | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/post-framework-sprint-closedown.sh         | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/post-framework-sync-docs.sh                | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/post-framework-trigger-docs.sh             | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/post-framework-trigger-validation.sh       | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-approval-enforcement.sh      | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-check-boundary.sh            | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-enforce-initialization.sh    | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-enforce-sprint-structure.sh  | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-install-validate.sh          | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-validate-sprint-naming.sh    | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/pre-framework-validate-structure.sh        | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/prompt-framework-trigger-switch.sh         | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/stop-framework-check-quality.sh            | **DELETE** (duplicate) |               |               |
| projects/installation-system/.claude/hooks/MANIFEST.md                                | **FRAMEWORK**          |               |               |

### Output Styles
| File Path | Target Repo | Your Decision | Your Comments |
|-----------|-------------|---------------|---------------|
| projects/installation-system/.claude/output-styles/installation-system.md | **FRAMEWORK** | | |

### Commands
| File Path | Target Repo | Your Decision | Your Comments |
|-----------|-------------|---------------|---------------|
| projects/installation-system/.claude/commands/push-to-remotes.md | **DELETE** (duplicate) | | |

---

## COMMUNICATION DOMAIN

### Agents
| File Path                                                                  | Target Repo  | Your Decision | Your Comments |
| -------------------------------------------------------------------------- | ------------ | ------------- | ------------- |
| projects/communication/.claude/agents/communication-editorial-validator.md | **PROJECTS** | FRAMEWORK     |               |
| projects/communication/.claude/agents/communication-message-optimizer.md   | **PROJECTS** | FRAMEWORK     |               |
| projects/communication/.claude/agents/communication-readme-architect.md    | **PROJECTS** | FRAMEWORK     |               |
| projects/communication/.claude/agents/communication-research-integrator.md | **PROJECTS** | FRAMEWORK     |               |
| projects/communication/.claude/agents/communication-segment-analyzer.md    | **PROJECTS** | FRAMEWORK     |               |

### Hooks
| File Path                                                                             | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/communication/.claude/hooks/post-communication-message-bus-relay.sh          | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/hooks/post-framework-communication-quality-gate.sh     | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/hooks/pre-communication-segment-check.sh               | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/hooks/pre-framework-communication-template-selector.sh | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/hooks/post-framework-design-approval-gate.sh           | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/post-framework-sprint-closedown.sh               | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/post-framework-sync-docs.sh                      | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/post-framework-trigger-docs.sh                   | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/post-framework-trigger-validation.sh             | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-approval-enforcement.sh            | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-check-boundary.sh                  | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-enforce-initialization.sh          | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-enforce-sprint-structure.sh        | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-install-validate.sh                | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-validate-sprint-naming.sh          | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/pre-framework-validate-structure.sh              | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/prompt-framework-trigger-switch.sh               | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/hooks/stop-framework-check-quality.sh                  | **DELETE** (duplicate) |               |               |

### Output Styles
| File Path                                                            | Target Repo            | Your Decision | Your Comments |
| -------------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/communication/.claude/output-styles/communication.md        | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/output-styles/documentation-writer.md | **DELETE** (duplicate) |               |               |

### Commands
| File Path                                                     | Target Repo            | Your Decision | Your Comments |
| ------------------------------------------------------------- | ---------------------- | ------------- | ------------- |
| projects/communication/.claude/commands/generate-messaging.md | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/commands/message-test.md       | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/commands/optimize-content.md   | **PROJECTS**           | FRAMEWORK     |               |
| projects/communication/.claude/commands/push-to-remotes.md    | **DELETE** (duplicate) |               |               |
| projects/communication/.claude/commands/segment-analyzer.md   | **PROJECTS**           | FRAMEWORK     |               |

---

## TEMPLATES DOMAIN

### Agents
| File Path                                                        | Target Repo            | Your Decision                                                  | Your Comments |
| ---------------------------------------------------------------- | ---------------------- | -------------------------------------------------------------- | ------------- |
| projects/templates/.claude/agents/framework-distribution-test.md | **DELETE** (test file) |                                                                |               |
| projects/templates/.claude/agents/framework-excel-consultant.md  | **DELETE** (duplicate) | we need to create a new domain oofice-tools and put them there |               |
| projects/templates/.claude/agents/framework-slide-consultant.md  | **DELETE** (duplicate) | we need to create a new domain oofice-tools and put them there |               |

---

## SUMMARY TOTALS

### Distribution Summary
| Action                  | File Count | Notes                           |
| ----------------------- | ---------- | ------------------------------- |
| **Move to FRAMEWORK**   | 74         | Core infrastructure             |
| **Move to BUILDER**     | 22         | Meta-system & dev tools         |
| **Move to PROJECTS**    | 79         | Domain examples                 |
| **DELETE (duplicates)** | 68         | Framework hooks & shared assets |
| **TOTAL FILES**         | 243        | Current state                   |
| **AFTER CLEANUP**       | 175        | Final state                     |

### Your Global Notes
_Use this space for overall comments, concerns, or strategic decisions:_

---

---

---

---