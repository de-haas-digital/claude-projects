# Master .claude Directory

## Version 4.0 Architecture

This directory contains the **minimal master configuration** for the Claude Projects Framework.

### New Architecture (Version 4.0)
With the optimized CLAUDE.md architecture, the master `.claude/` directory serves as a **registry and reference point**, not a component repository.

### Directory Structure
```
.claude/
├── README.md                   # This file - master registry
├── hooks/
│   └── MANIFEST.md            # Hook distribution rules
├── agents/
│   └── MANIFEST.md            # Agent distribution rules (future)
├── output-styles/
│   └── MANIFEST.md            # Style distribution rules (future)
└── commands/
    └── MANIFEST.md            # Command distribution rules (future)
```

### Component Locations
Components are now **distributed to domain-specific** `.claude/` directories:

#### Development Domain
```
projects/claude-projects-development/.claude/
├── hooks/              # Framework + builder hooks
├── agents/             # Builder agents (5 files)
├── output-styles/      # claude-projects-builder.md
└── commands/           # Builder commands
```

#### Deep Research Domain
```
projects/deep-research/.claude/
├── hooks/              # Framework + research hooks
├── agents/             # Deep-research agents (9 files)
├── output-styles/      # deep-research.md
└── commands/           # Research commands
```

### Distribution Model
1. **Master**: Registry and distribution rules
2. **Domains**: Actual component implementations
3. **MANIFEST files**: Define what goes where

### Migration from Version 3.x
- **Before**: All components in master `.claude/`
- **After**: Components distributed to domains, master contains registry
- **Benefit**: Clear separation, better performance, domain isolation

### Working with Components
- **Development**: Work in domain `.claude/` directories
- **Distribution**: Use MANIFEST files to control sync
- **Registry**: Master directory tracks what exists

---

*Version 4.0 - Optimized Distribution Architecture*
*Updated during Sprint 11: CLAUDE.md Optimization*