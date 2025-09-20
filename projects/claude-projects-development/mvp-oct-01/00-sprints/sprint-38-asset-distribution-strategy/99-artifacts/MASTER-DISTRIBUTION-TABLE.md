# MASTER DISTRIBUTION TABLE
**Version**: 1.0
**Last Updated**: 2025-09-19
**Status**: ACTIVE - Use this as single source of truth

## Repository Targets
- **FRAMEWORK** (PUBLIC) - Core framework and capabilities
- **BUILDER** (PRIVATE) - Meta-system and development tools
- **PROJECTS** (PRIVATE) - Client work and implementations
- **DELETE** - Duplicates to remove
- **GITIGNORE** - Never track

---

## COMPLETE ASSET DISTRIBUTION

### 🏠 ROOT LEVEL

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| `.obsidian/` | IDE Config | **FRAMEWORK** | Obsidian configuration |
| `.obsidian/workspace.json` | User File | **GITIGNORE** | User-specific layout |
| `.obsidian/plugins/terminal/` | Plugin | **FRAMEWORK** | Terminal integration |
| `.obsidian/plugins/terminal/data.json` | Config | **FRAMEWORK** | As data.json.template |
| `.message-bus/` | System | **FRAMEWORK** | Inter-domain communication |
| `.message-bus/queues/` | Runtime | **GITIGNORE** | Runtime data |
| `.message-bus/logs/` | Runtime | **GITIGNORE** | Runtime logs |
| `.mcp.json` | Config | **FRAMEWORK** | MCP server config |
| `.gitignore` | Config | **FRAMEWORK** | Git ignore rules |
| `.claude-backup-*` | Backup | **GITIGNORE** | User backups |
| `CLAUDE.md` | Doc | **FRAMEWORK** | Main configuration |
| `README.md` | Doc | **FRAMEWORK** | Public documentation |
| `MANIFEST.md` | Doc | **FRAMEWORK** | Distribution rules |
| `MCP-SETUP.md` | Doc | **FRAMEWORK** | MCP setup guide |
| `OBSIDIAN-SETUP.md` | Doc | **FRAMEWORK** | Obsidian setup |
| `FRAMEWORK-AGENT-DISTRIBUTION.md` | Doc | **BUILDER** | Internal docs |
| `citations.md` | Template | **FRAMEWORK** | Research template |
| `setup-claude-api-mcp.sh` | Script | **FRAMEWORK** | Installation script |
| `docs/` | Directory | **FRAMEWORK** | Documentation |
| `ops/` | Directory | **FRAMEWORK** | Operational tools |
| `tmp/` | Directory | **GITIGNORE** | Temporary files |
| `.DS_Store` | OS File | **GITIGNORE** | macOS metadata |

### 🎯 .claude/ (ROOT)

#### Agents
| Asset | Target | Notes |
|-------|--------|-------|
| `.claude/agents/installation-terminal-configurator.md` | **FRAMEWORK** | |

#### Hooks
| Asset | Target | Notes |
|-------|--------|-------|
| `.claude/hooks/post-framework-*.sh` (7 files) | **FRAMEWORK** | Framework lifecycle |
| `.claude/hooks/pre-framework-*.sh` (8 files) | **FRAMEWORK** | Framework validation |
| `.claude/hooks/prompt-framework-*.sh` | **FRAMEWORK** | Framework prompts |
| `.claude/hooks/stop-framework-*.sh` | **FRAMEWORK** | Framework stops |
| `.claude/hooks/post-installation-system-*.sh` | **FRAMEWORK** | Move to installation domain |
| `.claude/hooks/pre-installation-system-*.sh` | **FRAMEWORK** | Move to installation domain |
| `.claude/hooks/universal-auto-distribute.sh` | **BUILDER** | Rename to builder-auto-distribute.sh |
| `.claude/hooks/MANIFEST.md` | **FRAMEWORK** | Distribution rules |

#### Output Styles
| Asset | Target | Notes |
|-------|--------|-------|
| `.claude/output-styles/framework.md` | **FRAMEWORK** | |

#### Commands
| Asset | Target | Notes |
|-------|--------|-------|
| `.claude/commands/push-to-remotes.md` | **FRAMEWORK** | |
| `.claude/commands/framework/create-presentation.md` | **FRAMEWORK** | Move to office-tools |
| `.claude/commands/installation/*.md` (3 files) | **FRAMEWORK** | Move to installation domain |

#### Scripts (NEED RENAMING)
| Asset | Target | New Name | Notes |
|-------|--------|----------|-------|
| `.claude/scripts/asset-validator.sh` | **FRAMEWORK** | `framework-asset-validator.sh` | |
| `.claude/scripts/claude-install` | **FRAMEWORK** | `framework-install.sh` | |
| `.claude/scripts/collect-secrets.sh` | **BUILDER** | `builder-collect-secrets.sh` | Security tool |
| `.claude/scripts/commit-to-remotes.sh` | **FRAMEWORK** | `framework-commit-remotes.sh` | |
| `.claude/scripts/create-domain-symlinks*.sh` | **FRAMEWORK** | `framework-domain-symlinks*.sh` | |
| `.claude/scripts/detect-screen-size.sh` | **FRAMEWORK** | `framework-detect-screen.sh` | |
| `.claude/scripts/distribute-framework-agents.sh` | **BUILDER** | `builder-distribute-agents.sh` | |
| `.claude/scripts/distribution-engine.sh` | **BUILDER** | `builder-distribution-engine.sh` | |
| `.claude/scripts/distribution-registry.sh` | **BUILDER** | `builder-distribution-registry.sh` | |
| `.claude/scripts/git-check-remotes.sh` | **FRAMEWORK** | `framework-git-check.sh` | |
| `.claude/scripts/manifest-processor.sh` | **BUILDER** | `builder-manifest-processor.sh` | |
| `.claude/scripts/push-to-all-remotes.sh` | **FRAMEWORK** | `framework-push-all.sh` | |
| `.claude/scripts/setup-remotes.sh` | **FRAMEWORK** | `framework-setup-remotes.sh` | |
| `.claude/scripts/setup-repos.sh` | **FRAMEWORK** | `framework-setup-repos.sh` | |
| `.claude/scripts/sync-to-hub.sh` | **BUILDER** | `builder-sync-hub.sh` | |
| `.claude/scripts/update-all-repos.sh` | **FRAMEWORK** | `framework-update-repos.sh` | |

### 📦 DOMAIN: claude-projects-development

#### Location: projects/claude-projects-development/.claude/

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `claude-projects-*.md` (7 files) | Agent | **BUILDER** | Meta-system |
| `framework-excel-consultant.md` | Agent | **DELETE** | Move to office-tools |
| `framework-slide-consultant.md` | Agent | **DELETE** | Move to office-tools |
| **Hooks** | | | |
| `post-claude-projects-development-auto-distribute.sh` | Hook | **BUILDER** | |
| `universal-trigger-validation.sh` | Hook | **BUILDER** | Rename to builder-* |
| `post-framework-*.sh` (4 files) | Hook | **DELETE** | Duplicates |
| `pre-framework-*.sh` (6 files) | Hook | **DELETE** | Duplicates |
| `prompt-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `stop-framework-*.sh` | Hook | **DELETE** | Duplicate |
| **Output Styles** | | | |
| `claude-projects-builder.md` | Style | **BUILDER** | |
| `documentation-writer.md` | Style | **DELETE** | Use framework version |
| **Commands** | | | |
| `auto-switch.md` | Command | **BUILDER** | |
| `docs-bridge.md` | Command | **BUILDER** | |
| `docs-development.md` | Command | **BUILDER** | |
| `docs-framework.md` | Command | **DELETE** | Not needed |
| `guardian-validate.md` | Command | **BUILDER** | |
| `new-sprint.md` | Command | **DELETE** | Use framework version |
| `smart-switch.md` | Command | **BUILDER** | |
| `workspace-init.md` | Command | **DELETE** | Use framework version |
| **Scripts** | | | |
| `distribute-to-hub.sh` | Script | **BUILDER** | |
| **User Work** | | | |
| `mvp-oct-01/` | Project | **PROJECTS** | All sprint work |
| `mvp (deprecated)/` | Project | **PROJECTS** | Historical work |

### 📦 DOMAIN: deep-research (TO FRAMEWORK)

#### Location: projects/deep-research/.claude/

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `deep-research-*.md` (9 files) | Agent | **FRAMEWORK** | Domain capability |
| `service-handler.md` | Agent | **FRAMEWORK** | |
| `framework-distribution-test.md` | Agent | **DELETE** | Test file |
| `framework-excel-consultant.md` | Agent | **DELETE** | Duplicate |
| `framework-slide-consultant.md` | Agent | **DELETE** | Duplicate |
| **Hooks** | | | |
| `post-research-*.sh` (4 files) | Hook | **FRAMEWORK** | Domain hooks |
| `pre-research-*.sh` (2 files) | Hook | **FRAMEWORK** | Domain hooks |
| `post-framework-*.sh` (5 files) | Hook | **DELETE** | Duplicates |
| `pre-framework-*.sh` (6 files) | Hook | **DELETE** | Duplicates |
| `prompt-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `stop-framework-*.sh` | Hook | **DELETE** | Duplicate |
| **Output Styles** | | | |
| `deep-research.md` | Style | **FRAMEWORK** | |
| **Commands** | | | |
| `create-presentation.md` | Command | **FRAMEWORK** | Move to office-tools |
| `deep-research/*.md` (6 files) | Command | **FRAMEWORK** | Domain commands |
| **Other** | | | |
| `CLAUDE.md` | Doc | **DELETE** | Not needed |
| **User Work** | | | |
| `kuka-sustainable-innovations/` | Project | **PROJECTS** | Client project |

### 📦 DOMAIN: lean-canvas (TO FRAMEWORK)

#### Location: projects/lean-canvas/.claude/

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `lean-canvas-*.md` (5 files) | Agent | **FRAMEWORK** | Domain capability |
| `service-requester.md` | Agent | **FRAMEWORK** | |
| `framework-distribution-test.md` | Agent | **DELETE** | Test file |
| `framework-excel-consultant.md` | Agent | **DELETE** | Duplicate |
| `framework-slide-consultant.md` | Agent | **DELETE** | Duplicate |
| **Hooks** | | | |
| `post-canvas-*.sh` (3 files) | Hook | **FRAMEWORK** | Domain hooks |
| `pre-canvas-*.sh` (2 files) | Hook | **FRAMEWORK** | Domain hooks |
| `stop-canvas-*.sh` | Hook | **FRAMEWORK** | Domain hook |
| `post-service-request-monitor.sh` | Hook | **FRAMEWORK** | |
| `post-framework-trigger-validation.sh` | Hook | **DELETE** | Duplicate |
| `pre-framework-*.sh` (2 files) | Hook | **DELETE** | Duplicates |
| `stop-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `MANIFEST.md` | Doc | **FRAMEWORK** | Domain manifest |
| **Output Styles** | | | |
| `lean-canvas.md` | Style | **FRAMEWORK** | |
| **Commands** | | | |
| `canvas-*.md` (6 files) | Command | **FRAMEWORK** | Domain commands |
| `check-research.md` | Command | **FRAMEWORK** | |
| `request-research.md` | Command | **FRAMEWORK** | |

### 📦 DOMAIN: installation-system (TO FRAMEWORK)

#### Location: projects/installation-system/.claude/

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `installation-*.md` (5 files) | Agent | **FRAMEWORK** | Domain capability |
| **Hooks** | | | |
| `post-framework-terminal-*.sh` (1 file) | Hook | **FRAMEWORK** | |
| `pre-framework-terminal-*.sh` (1 file) | Hook | **FRAMEWORK** | |
| `post-framework-*.sh` (5 files) | Hook | **DELETE** | Duplicates |
| `pre-framework-*.sh` (7 files) | Hook | **DELETE** | Duplicates |
| `prompt-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `stop-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `MANIFEST.md` | Doc | **FRAMEWORK** | Domain manifest |
| **Output Styles** | | | |
| `installation-system.md` | Style | **FRAMEWORK** | |
| **Commands** | | | |
| `push-to-remotes.md` | Command | **DELETE** | Duplicate |
| **User Work** | | | |
| `00-pm/` | Project | **PROJECTS** | PM docs |

### 📦 DOMAIN: communication (TO FRAMEWORK)

#### Location: projects/communication/.claude/

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `communication-*.md` (5 files) | Agent | **FRAMEWORK** | Domain capability |
| **Hooks** | | | |
| `post-communication-*.sh` (2 files) | Hook | **FRAMEWORK** | Domain hooks |
| `pre-communication-*.sh` (1 file) | Hook | **FRAMEWORK** | Domain hook |
| `pre-framework-communication-*.sh` (1 file) | Hook | **FRAMEWORK** | Domain hook |
| `post-framework-*.sh` (6 files) | Hook | **DELETE** | Duplicates |
| `pre-framework-*.sh` (7 files) | Hook | **DELETE** | Duplicates |
| `prompt-framework-*.sh` | Hook | **DELETE** | Duplicate |
| `stop-framework-*.sh` | Hook | **DELETE** | Duplicate |
| **Output Styles** | | | |
| `communication.md` | Style | **FRAMEWORK** | |
| `documentation-writer.md` | Style | **DELETE** | Duplicate |
| **Commands** | | | |
| `generate-messaging.md` | Command | **FRAMEWORK** | |
| `message-test.md` | Command | **FRAMEWORK** | |
| `optimize-content.md` | Command | **FRAMEWORK** | |
| `push-to-remotes.md` | Command | **DELETE** | Duplicate |
| `segment-analyzer.md` | Command | **FRAMEWORK** | |

### 📦 NEW DOMAIN: office-tools (CREATE IN FRAMEWORK)

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| **Agents** | | | |
| `office-excel-consultant.md` | Agent | **FRAMEWORK** | From framework-excel-consultant |
| `office-slide-consultant.md` | Agent | **FRAMEWORK** | From framework-slide-consultant |
| **Commands** | | | |
| `create-excel.md` | Command | **FRAMEWORK** | New |
| `create-presentation.md` | Command | **FRAMEWORK** | Moved from other domains |

### 📦 DOMAIN: templates

| Asset | Type | Target | Notes |
|-------|------|--------|-------|
| `framework-distribution-test.md` | Agent | **DELETE** | Test file |
| `framework-excel-consultant.md` | Agent | **DELETE** | Duplicate |
| `framework-slide-consultant.md` | Agent | **DELETE** | Duplicate |

---

## SUMMARY STATISTICS

| Action | Count | Details |
|--------|-------|---------|
| **To FRAMEWORK** | ~165 | Core + 5 domains + ops |
| **To BUILDER** | ~22 | Meta-system tools |
| **To PROJECTS** | ~10 | User work directories |
| **To DELETE** | ~75 | Duplicates |
| **To GITIGNORE** | ~8 | Runtime/user files |
| **TOTAL MANAGED** | ~280 | All tracked assets |

---

## CRITICAL NOTES

1. **Rename all scripts** with domain prefixes (framework-*, builder-*)
2. **Move installation assets** from root to installation domain
3. **Create office-tools domain** for Excel/PPT consultants
4. **ops/ goes to FRAMEWORK** (not builder)
5. **All user work** (mvp-oct-01, kuka, etc.) goes to PROJECTS
6. **.obsidian and .message-bus** are critical for FRAMEWORK
7. **data.json** becomes template in FRAMEWORK, actual in GITIGNORE

---

## USE THIS TABLE FOR ALL FUTURE DISCUSSIONS

This is the master reference. Update here when changes are made.