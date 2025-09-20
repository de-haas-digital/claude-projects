# FINAL DISTRIBUTION AUDIT
**Date**: 2025-09-20
**Purpose**: Verify all assets are correctly mapped before merging PRs

## 1. SCRIPTS AUDIT

### Current Local Scripts (.claude/scripts/)
```
BUILDER Scripts (5):
✅ builder-collect-secrets.sh → BUILDER
✅ builder-distribute-agents.sh → BUILDER
✅ builder-distribution-engine.sh → BUILDER
✅ builder-distribution-registry.sh → BUILDER
✅ builder-manifest-processor.sh → BUILDER

FRAMEWORK Scripts (7):
✅ framework-asset-validator.sh → FRAMEWORK
✅ framework-commit-remotes.sh → FRAMEWORK
✅ framework-create-domain-symlinks-direct.sh → FRAMEWORK
✅ framework-create-domain-symlinks.sh → FRAMEWORK
✅ framework-create-public-domain-symlinks.sh → FRAMEWORK
✅ framework-detect-screen-size.sh → FRAMEWORK

UNCATEGORIZED Scripts (4):
❓ font-sync-manager.sh → FRAMEWORK (terminal integration)
❓ init-domain-style.sh → BUILDER (domain initialization)
❓ mcp-claude-api-wrapper.sh → FRAMEWORK (MCP integration)
❓ preflight-check.sh → FRAMEWORK (installation)

DOMAIN Scripts (1):
✅ projects/claude-projects-development/.claude/scripts/distribute-to-hub.sh → PROJECTS
```

### Scripts Missing from Cleanup
The following scripts need to be addressed:
- `font-sync-manager.sh` - Should be renamed to `framework-font-sync.sh`
- `init-domain-style.sh` - Should be renamed to `builder-init-domain.sh`
- `mcp-claude-api-wrapper.sh` - Should be renamed to `framework-mcp-wrapper.sh`
- `preflight-check.sh` - Should be renamed to `framework-preflight-check.sh`

## 2. HOOKS AUDIT

### Current Root Hooks (.claude/hooks/)
```
FRAMEWORK Hooks (14):
✅ post-framework-*.sh (5 files) → FRAMEWORK
✅ pre-framework-*.sh (7 files) → FRAMEWORK
✅ prompt-framework-*.sh (1 file) → FRAMEWORK
✅ stop-framework-*.sh (1 file) → FRAMEWORK

BUILDER Hooks (1):
✅ builder-auto-distribute.sh → BUILDER

MISSING from categorization:
❓ post-installation-system-*.sh (in settings.json) → Move to installation domain
❓ pre-installation-system-*.sh (in settings.json) → Move to installation domain
❓ pre-communication-*.sh (in settings.json) → Move to communication domain
❓ post-communication-*.sh (in settings.json) → Move to communication domain
```

## 3. AGENTS AUDIT

### Current Root Agents (.claude/agents/)
```
✅ installation-terminal-configurator.md → FRAMEWORK (terminal setup)

MISSING Builder Agents:
❌ claude-projects-builder.md → Should be in BUILDER
❌ claude-projects-subagent-builder.md → Should be in BUILDER
❌ claude-projects-hook-manager.md → Should be in BUILDER
❌ claude-projects-validation-specialist.md → Should be in BUILDER
❌ claude-projects-test-runner.md → Should be in BUILDER
❌ claude-projects-documentation-generator.md → Should be in BUILDER
❌ claude-projects-deployment-coordinator.md → Should be in BUILDER
```

## 4. OUTPUT STYLES AUDIT

### Current Root Output Styles (.claude/output-styles/)
```
❓ claude-projects-builder.md → Should be in BUILDER
❓ framework.md → Should stay in FRAMEWORK
```

## 5. COMMANDS AUDIT

### Current Root Commands (.claude/commands/)
```
❓ push-to-remotes.md → FRAMEWORK (git operations)
❓ framework/create-presentation.md → Move to office-tools domain
```

## 6. ROOT FILES AUDIT

### Files to Keep in FRAMEWORK:
```
✅ .obsidian/ (except workspace.json)
✅ .message-bus/
✅ .mcp.json
✅ .gitignore
✅ CLAUDE.md
✅ README.md
✅ MANIFEST.md
✅ MCP-SETUP.md
✅ OBSIDIAN-SETUP.md
✅ citations.md
✅ setup-claude-api-mcp.sh
✅ docs/
✅ ops/ → Should this be in FRAMEWORK?
```

### Files to Move to BUILDER:
```
✅ FRAMEWORK-AGENT-DISTRIBUTION.md → BUILDER
```

### Files to Never Track:
```
✅ tmp/
✅ .DS_Store
✅ workspace.json
✅ .claude-backup-*
```

## 7. CRITICAL ISSUES FOUND

### A. Missing Builder Assets
The BUILDER repository in our cleanup is TOO minimal. It should contain:
- `.claude/agents/` with all claude-projects-* agents
- `.claude/hooks/` with builder-auto-distribute.sh
- `.claude/output-styles/` with claude-projects-builder.md
- `.claude/scripts/` with all builder-* scripts

### B. Uncategorized Scripts
4 scripts lack proper prefixes and need renaming:
- font-sync-manager.sh
- init-domain-style.sh
- mcp-claude-api-wrapper.sh
- preflight-check.sh

### C. Domain Hooks in Root Settings
Installation and communication hooks are referenced in root settings.json but should be in their domains.

### D. ops/ Directory
The ops/ directory placement needs clarification - framework or separate?

## 8. RECOMMENDATIONS

1. **Before merging PRs**, we should:
   - Rename the 4 uncategorized scripts with proper prefixes
   - Create proper .claude structure in BUILDER repo
   - Move domain-specific hooks to their domains
   - Decide on ops/ directory placement

2. **BUILDER repo should have**:
   ```
   builder/
   ├── FRAMEWORK-AGENT-DISTRIBUTION.md
   ├── README.md
   └── .claude/
       ├── agents/
       │   ├── claude-projects-builder.md
       │   ├── claude-projects-subagent-builder.md
       │   ├── claude-projects-hook-manager.md
       │   ├── claude-projects-validation-specialist.md
       │   ├── claude-projects-test-runner.md
       │   ├── claude-projects-documentation-generator.md
       │   └── claude-projects-deployment-coordinator.md
       ├── hooks/
       │   └── builder-auto-distribute.sh
       ├── output-styles/
       │   └── claude-projects-builder.md
       └── scripts/
           ├── builder-collect-secrets.sh
           ├── builder-distribute-agents.sh
           ├── builder-distribution-engine.sh
           ├── builder-distribution-registry.sh
           ├── builder-init-domain.sh (renamed)
           └── builder-manifest-processor.sh
   ```

3. **FRAMEWORK repo should have**:
   - All framework-* prefixed scripts
   - All framework-* prefixed hooks
   - Renamed uncategorized scripts with framework- prefix
   - Core infrastructure files

## 9. ACTION ITEMS

### Immediate (before merging):
1. [ ] Rename 4 uncategorized scripts
2. [ ] Create proper .claude structure in BUILDER cleanup branch
3. [ ] Move builder assets to BUILDER repo
4. [ ] Verify all domain hooks are in their domains

### Post-merge:
1. [ ] Update local workspace
2. [ ] Test framework functionality
3. [ ] Document new workflow