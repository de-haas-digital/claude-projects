# Asset Distribution Matrix

## Overview
This document provides a comprehensive inventory of all Claude Projects Framework assets and their target repository distribution.

## Repository Structure

| Repository | Type | Purpose | GitHub URL |
|------------|------|---------|------------|
| **framework** | PUBLIC | Core framework infrastructure and universal components | claude-projects/framework |
| **builder** | PRIVATE | Development tools, builder components, and meta-system | claude-projects/builder |
| **projects** | PUBLIC | Domain implementations and examples | claude-projects/projects |

## Level 1 & 2 Asset Inventory with Distribution Mapping

### 🎯 ROOT FRAMEWORK ASSETS (.claude/)

#### Agents (L1)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| installation-terminal-configurator.md | Agent | .claude/agents/ | **framework** | [ ] | Installation support |

#### Hooks (L1)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-framework-design-approval-gate.sh | Hook | .claude/hooks/ | **framework** | [ ] | Sprint gates |
| post-framework-sprint-closedown.sh | Hook | .claude/hooks/ | **framework** | [ ] | Sprint management |
| post-framework-sync-docs.sh | Hook | .claude/hooks/ | **framework** | [ ] | Documentation sync |
| post-framework-trigger-docs.sh | Hook | .claude/hooks/ | **framework** | [ ] | Doc generation |
| post-framework-trigger-validation.sh | Hook | .claude/hooks/ | **framework** | [ ] | Validation trigger |
| post-installation-system-gap-detector.sh | Hook | .claude/hooks/ | **framework** | [ ] | Installation gaps |
| post-installation-system-verify.sh | Hook | .claude/hooks/ | **framework** | [ ] | Installation verify |
| pre-framework-approval-enforcement.sh | Hook | .claude/hooks/ | **framework** | [ ] | Approval gates |
| pre-framework-check-boundary.sh | Hook | .claude/hooks/ | **framework** | [ ] | Boundary checks |
| pre-framework-enforce-initialization.sh | Hook | .claude/hooks/ | **framework** | [ ] | Sprint init |
| pre-framework-enforce-sprint-structure.sh | Hook | .claude/hooks/ | **framework** | [ ] | Structure enforce |
| pre-framework-install-validate.sh | Hook | .claude/hooks/ | **framework** | [ ] | Install validation |
| pre-framework-validate-sprint-naming.sh | Hook | .claude/hooks/ | **framework** | [ ] | Naming validation |
| pre-framework-validate-structure.sh | Hook | .claude/hooks/ | **framework** | [ ] | Structure validate |
| pre-installation-system-gap-detector.sh | Hook | .claude/hooks/ | **framework** | [ ] | Install gap detect |
| prompt-framework-trigger-switch.sh | Hook | .claude/hooks/ | **framework** | [ ] | Switch trigger |
| stop-framework-check-quality.sh | Hook | .claude/hooks/ | **framework** | [ ] | Quality gates |
| universal-auto-distribute.sh | Hook | .claude/hooks/ | **builder** | [ ] | Distribution engine |

#### Output Styles (L1)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| framework.md | Style | .claude/output-styles/ | **framework** | [ ] | Core framework style |

#### Commands (L1)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| push-to-remotes.md | Command | .claude/commands/ | **framework** | [ ] | Git push automation |

---

### 📦 DOMAIN: claude-projects-development

#### Agents (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| claude-projects-builder.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Meta-builder |
| claude-projects-deployment-coordinator.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Deploy coord |
| claude-projects-documentation-generator.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Doc generator |
| claude-projects-hook-manager.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Hook manager |
| claude-projects-subagent-builder.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Agent builder |
| claude-projects-test-runner.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Test runner |
| claude-projects-validation-specialist.md | Agent | projects/claude-projects-development/.claude/agents/ | **builder** | [ ] | Validator |
| framework-excel-consultant.md | Agent | projects/claude-projects-development/.claude/agents/ | **framework** | [ ] | Excel support |
| framework-slide-consultant.md | Agent | projects/claude-projects-development/.claude/agents/ | **framework** | [ ] | PPT support |

#### Hooks (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-claude-projects-development-auto-distribute.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **builder** | [ ] | Auto-dist |
| post-framework-design-approval-gate.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| post-framework-sprint-closedown.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| post-framework-sync-docs.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| post-framework-trigger-docs.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-approval-enforcement.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-check-boundary.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-enforce-initialization.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-enforce-sprint-structure.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-validate-sprint-naming.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| pre-framework-validate-structure.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| prompt-framework-trigger-switch.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| stop-framework-check-quality.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **framework** | [ ] | Duplicate |
| universal-trigger-validation.sh | Hook | projects/claude-projects-development/.claude/hooks/ | **builder** | [ ] | Validation |

#### Output Styles (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| claude-projects-builder.md | Style | projects/claude-projects-development/.claude/output-styles/ | **builder** | [ ] | Builder style |
| documentation-writer.md | Style | projects/claude-projects-development/.claude/output-styles/ | **framework** | [ ] | Doc style |

#### Commands (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| auto-switch.md | Command | projects/claude-projects-development/.claude/commands/ | **builder** | [ ] | Auto switch |
| docs-bridge.md | Command | projects/claude-projects-development/.claude/commands/ | **builder** | [ ] | Doc bridge |
| docs-development.md | Command | projects/claude-projects-development/.claude/commands/ | **builder** | [ ] | Dev docs |
| docs-framework.md | Command | projects/claude-projects-development/.claude/commands/ | **framework** | [ ] | Framework docs |
| guardian-validate.md | Command | projects/claude-projects-development/.claude/commands/ | **builder** | [ ] | Validation |
| new-sprint.md | Command | projects/claude-projects-development/.claude/commands/ | **framework** | [ ] | Sprint creation |
| smart-switch.md | Command | projects/claude-projects-development/.claude/commands/ | **builder** | [ ] | Smart switch |
| workspace-init.md | Command | projects/claude-projects-development/.claude/commands/ | **framework** | [ ] | Init workspace |

#### Scripts (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| distribute-to-hub.sh | Script | projects/claude-projects-development/.claude/scripts/ | **builder** | [ ] | Distribution |

---

### 📦 DOMAIN: deep-research

#### Agents (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| deep-research-citation-manager.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Citations |
| deep-research-executor.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Executor |
| deep-research-fact-checker.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Fact check |
| deep-research-knowledge-builder.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Knowledge |
| deep-research-parallel-validator.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Validator |
| deep-research-planner.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Planner |
| deep-research-question-refiner.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Refiner |
| deep-research-sprint-planner.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Sprint plan |
| deep-research-synthesizer.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Synthesizer |
| framework-distribution-test.md | Agent | projects/deep-research/.claude/agents/ | **builder** | [ ] | Test asset |
| framework-excel-consultant.md | Agent | projects/deep-research/.claude/agents/ | **framework** | [ ] | Excel |
| framework-slide-consultant.md | Agent | projects/deep-research/.claude/agents/ | **framework** | [ ] | PPT |
| service-handler.md | Agent | projects/deep-research/.claude/agents/ | **projects** | [ ] | Service |

#### Hooks (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-research-check-quality.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Quality |
| post-research-check-transition.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Transition |
| post-research-validate-iteration.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Iteration |
| post-research-validate-knowledge.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Knowledge |
| pre-research-guard-citations.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Citations |
| pre-research-validate-plan.sh | Hook | projects/deep-research/.claude/hooks/ | **projects** | [ ] | Plan |
| (framework hooks) | Hook | projects/deep-research/.claude/hooks/ | **framework** | [ ] | Duplicates |

#### Output Styles (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| deep-research.md | Style | projects/deep-research/.claude/output-styles/ | **projects** | [ ] | Research style |

#### Commands (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| create-presentation.md | Command | projects/deep-research/.claude/commands/ | **projects** | [ ] | PPT create |
| cite-manage.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Citations |
| fact-check.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Facts |
| knowledge-expand.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Knowledge |
| parallel-search.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Search |
| research-plan.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Planning |
| research-synthesize.md | Command | projects/deep-research/.claude/commands/deep-research/ | **projects** | [ ] | Synthesis |

---

### 📦 DOMAIN: lean-canvas

#### Agents (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| lean-canvas-creator.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Canvas create |
| lean-canvas-iterator.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Iterator |
| lean-canvas-researcher.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Research |
| lean-canvas-synthesizer.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Synthesize |
| lean-canvas-validator.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Validate |
| service-requester.md | Agent | projects/lean-canvas/.claude/agents/ | **projects** | [ ] | Service |
| framework-distribution-test.md | Agent | projects/lean-canvas/.claude/agents/ | **builder** | [ ] | Test asset |
| framework-excel-consultant.md | Agent | projects/lean-canvas/.claude/agents/ | **framework** | [ ] | Excel |
| framework-slide-consultant.md | Agent | projects/lean-canvas/.claude/agents/ | **framework** | [ ] | PPT |

#### Hooks (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-canvas-check-iteration.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Iteration |
| post-canvas-request-research.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Research |
| post-canvas-trigger-validation.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Validation |
| post-service-request-monitor.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Service |
| pre-canvas-check-research-response.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Research check |
| pre-canvas-validate-structure.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Structure |
| stop-canvas-quality-check.sh | Hook | projects/lean-canvas/.claude/hooks/ | **projects** | [ ] | Quality |
| (framework hooks) | Hook | projects/lean-canvas/.claude/hooks/ | **framework** | [ ] | Duplicates |

#### Output Styles (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| lean-canvas.md | Style | projects/lean-canvas/.claude/output-styles/ | **projects** | [ ] | Canvas style |

#### Commands (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| canvas-compare.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Compare |
| canvas-create.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Create |
| canvas-iterate.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Iterate |
| canvas-pivot.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Pivot |
| canvas-research.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Research |
| canvas-validate.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Validate |
| check-research.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Check |
| request-research.md | Command | projects/lean-canvas/.claude/commands/ | **projects** | [ ] | Request |

---

### 📦 DOMAIN: installation-system

#### Agents (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| installation-issue-reporter.md | Agent | projects/installation-system/.claude/agents/ | **framework** | [ ] | Issue report |
| installation-system-environment-checker.md | Agent | projects/installation-system/.claude/agents/ | **framework** | [ ] | Env check |
| installation-system-gap-detector.md | Agent | projects/installation-system/.claude/agents/ | **framework** | [ ] | Gap detect |
| installation-system-orchestrator.md | Agent | projects/installation-system/.claude/agents/ | **framework** | [ ] | Orchestrator |
| installation-system-validator.md | Agent | projects/installation-system/.claude/agents/ | **framework** | [ ] | Validator |

#### Hooks (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-framework-terminal-config-validate.sh | Hook | projects/installation-system/.claude/hooks/ | **framework** | [ ] | Terminal |
| pre-framework-terminal-check.sh | Hook | projects/installation-system/.claude/hooks/ | **framework** | [ ] | Terminal |
| pre-framework-install-validate.sh | Hook | projects/installation-system/.claude/hooks/ | **framework** | [ ] | Install |
| (framework hooks) | Hook | projects/installation-system/.claude/hooks/ | **framework** | [ ] | Duplicates |

#### Output Styles (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| installation-system.md | Style | projects/installation-system/.claude/output-styles/ | **framework** | [ ] | Install style |

#### Commands (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| push-to-remotes.md | Command | projects/installation-system/.claude/commands/ | **framework** | [ ] | Git push |

---

### 📦 DOMAIN: communication

#### Agents (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| communication-editorial-validator.md | Agent | projects/communication/.claude/agents/ | **projects** | [ ] | Editorial |
| communication-message-optimizer.md | Agent | projects/communication/.claude/agents/ | **projects** | [ ] | Optimizer |
| communication-readme-architect.md | Agent | projects/communication/.claude/agents/ | **projects** | [ ] | README |
| communication-research-integrator.md | Agent | projects/communication/.claude/agents/ | **projects** | [ ] | Research |
| communication-segment-analyzer.md | Agent | projects/communication/.claude/agents/ | **projects** | [ ] | Segments |

#### Hooks (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| post-communication-message-bus-relay.sh | Hook | projects/communication/.claude/hooks/ | **projects** | [ ] | Message bus |
| post-framework-communication-quality-gate.sh | Hook | projects/communication/.claude/hooks/ | **projects** | [ ] | Quality |
| pre-communication-segment-check.sh | Hook | projects/communication/.claude/hooks/ | **projects** | [ ] | Segments |
| pre-framework-communication-template-selector.sh | Hook | projects/communication/.claude/hooks/ | **projects** | [ ] | Templates |
| (framework hooks) | Hook | projects/communication/.claude/hooks/ | **framework** | [ ] | Duplicates |

#### Output Styles (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| communication.md | Style | projects/communication/.claude/output-styles/ | **projects** | [ ] | Comm style |
| documentation-writer.md | Style | projects/communication/.claude/output-styles/ | **framework** | [ ] | Doc style |

#### Commands (L2)
| Asset Name | Type | Current Location | Target Repo | Override | Notes |
|------------|------|------------------|-------------|----------|-------|
| generate-messaging.md | Command | projects/communication/.claude/commands/ | **projects** | [ ] | Messaging |
| message-test.md | Command | projects/communication/.claude/commands/ | **projects** | [ ] | Testing |
| optimize-content.md | Command | projects/communication/.claude/commands/ | **projects** | [ ] | Optimize |
| push-to-remotes.md | Command | projects/communication/.claude/commands/ | **framework** | [ ] | Git push |
| segment-analyzer.md | Command | projects/communication/.claude/commands/ | **projects** | [ ] | Analyze |

---

## Distribution Rules

### Classification Logic

1. **Framework Assets** (PUBLIC):
   - Core framework functionality (framework-*)
   - Universal hooks (pre-framework-*, post-framework-*)
   - Installation system components
   - Common utilities (push-to-remotes, documentation-writer)

2. **Builder Assets** (PRIVATE):
   - Meta-system components (claude-projects-*)
   - Distribution tools (universal-auto-distribute, distribute-to-hub)
   - Development tools (auto-switch, smart-switch, guardian-validate)
   - Test assets (framework-distribution-test)

3. **Projects Assets** (PUBLIC):
   - Domain-specific components ({domain}-*)
   - Domain hooks (pre-{domain}-*, post-{domain}-*)
   - Domain commands and styles
   - Service integration components

### Duplication Handling

Framework hooks appearing in multiple domains should be:
1. Maintained in root `.claude/hooks/` only
2. Distributed to domains via MANIFEST rules
3. Never duplicated in repository storage

### Override Column Usage

The "Override" column allows manual adjustment of distribution targets:
- [ ] Unchecked = Use default mapping
- [x] Checked = Manual override applied (update Target Repo column)

## Next Steps

1. Review and adjust mappings using Override column
2. Validate distribution rules with validation-specialist
3. Create migration scripts for repository separation
4. Test distribution with framework-distribution-test assets