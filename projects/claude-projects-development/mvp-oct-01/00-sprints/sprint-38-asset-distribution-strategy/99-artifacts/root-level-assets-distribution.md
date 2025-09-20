# Root Level Assets Distribution

## Critical Missing Assets!

You're absolutely right - we forgot all the root-level configuration and system directories. Here's their distribution:

---

## 🔴 CRITICAL ROOT DIRECTORIES

### .obsidian/
| Path | Content | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `.obsidian/` | Obsidian configuration | **FRAMEWORK** | Core IDE integration |
| `.obsidian/workspace.json` | Workspace layout | **GITIGNORE** | User-specific |
| `.obsidian/app.json` | App settings | **FRAMEWORK** | Shared settings |
| `.obsidian/appearance.json` | Theme settings | **FRAMEWORK** | Consistent look |
| `.obsidian/plugins/` | Plugin directory | **FRAMEWORK** | Required plugins |
| `.obsidian/plugins/terminal/` | Terminal integration | **FRAMEWORK** | Critical integration |
| `.obsidian/plugins/terminal/claude-terminal` | Terminal launcher | **FRAMEWORK** | Required component |
| `.obsidian/plugins/terminal/data.json` | Terminal config | **FRAMEWORK** (template) | User customizable |

**Special Handling**:
- Provide `data.json.template` in FRAMEWORK
- Users copy to `data.json` locally
- Gitignore actual `data.json`

### .message-bus/
| Path | Content | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `.message-bus/` | Message bus system | **FRAMEWORK** | Inter-domain communication |
| `.message-bus/registry/` | Service registry | **FRAMEWORK** | Service discovery |
| `.message-bus/queues/` | Message queues | **GITIGNORE** | Runtime data |
| `.message-bus/handlers/` | Message handlers | **FRAMEWORK** | Core handlers |
| `.message-bus/logs/` | Message logs | **GITIGNORE** | Runtime logs |

### .mcp.json
| Path | Content | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `.mcp.json` | MCP server config | **FRAMEWORK** | Required for Claude integration |

---

## 📁 BACKUP DIRECTORIES

| Path | Content | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `.claude-backup-*` | Historical backups | **GITIGNORE** | User backups |
| `.claude-backup-latest` | Symlink to latest | **GITIGNORE** | User convenience |

---

## 📄 ROOT DOCUMENTATION FILES

| File | Purpose | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `CLAUDE.md` | Main configuration | **FRAMEWORK** | Core setup |
| `README.md` | Project overview | **FRAMEWORK** | Public documentation |
| `MANIFEST.md` | Distribution rules | **FRAMEWORK** | Distribution control |
| `MCP-SETUP.md` | MCP installation | **FRAMEWORK** | Setup guide |
| `OBSIDIAN-SETUP.md` | Obsidian setup | **FRAMEWORK** | IDE setup |
| `FRAMEWORK-AGENT-DISTRIBUTION.md` | Agent distribution | **BUILDER** | Internal docs |
| `citations.md` | Citations template | **FRAMEWORK** | Research template |
| `setup-claude-api-mcp.sh` | Setup script | **FRAMEWORK** | Installation |

---

## 📂 OTHER ROOT DIRECTORIES

| Directory | Purpose | Target Repo | Reasoning |
|-----------|---------|-------------|-----------|
| `docs/` | Documentation | **FRAMEWORK** | Public docs |
| `ops/` | Operational tools | **BUILDER** | Internal operations |
| `tmp/` | Temporary files | **GITIGNORE** | User workspace |

---

## 🔧 CONFIGURATION FILES

| File | Purpose | Target Repo | Reasoning |
|------|---------|-------------|-----------|
| `.gitignore` | Git ignore rules | **FRAMEWORK** | Standard ignores |
| `.DS_Store` | macOS metadata | **GITIGNORE** | OS-specific |

---

## COMPLETE ROOT STRUCTURE AFTER DISTRIBUTION

### FRAMEWORK Repository
```
framework/
├── .obsidian/                    # Obsidian IDE configuration
│   ├── app.json
│   ├── appearance.json
│   └── plugins/
│       └── terminal/
│           ├── claude-terminal
│           └── data.json.template
├── .message-bus/                 # Message bus system
│   ├── registry/
│   └── handlers/
├── .claude/                      # Framework components
├── .mcp.json                     # MCP configuration
├── .gitignore                    # Git ignore rules
├── CLAUDE.md                     # Main configuration
├── README.md                     # Public documentation
├── MANIFEST.md                   # Distribution rules
├── MCP-SETUP.md                  # MCP setup guide
├── OBSIDIAN-SETUP.md            # Obsidian setup guide
├── citations.md                  # Citations template
├── setup-claude-api-mcp.sh      # Setup script
├── docs/                         # Documentation
├── domains/                      # Domain implementations
└── projects/                     # EMPTY - for user projects
```

### BUILDER Repository
```
builder/
├── .claude/                      # Builder tools
├── ops/                          # Operational tools
├── FRAMEWORK-AGENT-DISTRIBUTION.md  # Internal docs
└── tools/                        # Development tools
```

### PROJECTS Repository
```
projects/
├── claude-projects-development/
│   ├── mvp-oct-01/              # Sprint work
│   └── mvp (deprecated)/        # Historical
├── deep-research/
│   └── kuka-sustainable-innovations/
└── [other client projects]/
```

---

## GITIGNORE STRATEGY

### Framework .gitignore
```gitignore
# User-specific
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/plugins/terminal/data.json
.message-bus/queues/
.message-bus/logs/
tmp/
.DS_Store

# Backups
.claude-backup-*

# Local overrides
*.local
*.override
MANIFEST.local.md
```

---

## MIGRATION CHECKLIST FOR ROOT ASSETS

- [ ] Copy .obsidian/ to FRAMEWORK (except workspace.json)
- [ ] Create data.json.template from data.json
- [ ] Copy .message-bus/ to FRAMEWORK (except queues/logs)
- [ ] Copy .mcp.json to FRAMEWORK
- [ ] Copy all root .md files to appropriate repos
- [ ] Copy setup scripts to FRAMEWORK
- [ ] Move ops/ to BUILDER
- [ ] Move docs/ to FRAMEWORK
- [ ] Update .gitignore in each repo
- [ ] Test Obsidian integration after split
- [ ] Test message-bus functionality
- [ ] Verify MCP server still works

---

## SPECIAL CONSIDERATIONS

### Obsidian Terminal Integration
**Critical**: The terminal integration is tightly coupled with the file structure. Need to:
1. Update paths in claude-terminal script
2. Test terminal can find claude across repos
3. Update data.json.template with correct paths

### Message Bus
**Important**: Message bus needs to work across repositories:
1. Registry must be accessible from all repos
2. Consider making .message-bus a symlink
3. Or implement cross-repo message passing

### MCP Server
**Configuration**: .mcp.json needs to reference correct paths:
1. Update script paths if they move
2. Test MCP can access all repos
3. Consider multi-repo MCP setup

---

## SUMMARY

We forgot approximately **15-20 critical root-level components**:
- Obsidian configuration (essential for IDE)
- Message-bus system (inter-domain communication)
- MCP configuration (Claude integration)
- Documentation files
- Setup scripts
- Operational tools

These are **FRAMEWORK-CRITICAL** and must be carefully migrated to maintain functionality!