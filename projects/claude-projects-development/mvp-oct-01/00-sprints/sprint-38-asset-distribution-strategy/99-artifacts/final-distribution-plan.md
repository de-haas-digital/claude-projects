# Final Distribution Plan - Corrected Repository Visibility

## Repository Structure & Visibility

| Repository | Visibility | Purpose | Content |
|------------|------------|---------|---------|
| **framework** | PUBLIC ✅ | Core framework for everyone | Framework tools & capabilities |
| **builder** | PRIVATE 🔒 | Internal development tools | Meta-system & builder tools |
| **projects** | PRIVATE 🔒 | Confidential client work | Actual implementations & sprints |

---

## What Goes Where

### 🌍 FRAMEWORK Repository (PUBLIC)
**Purpose**: Open-source framework that anyone can use

#### Root Framework
```
.claude/
├── hooks/          # Core framework hooks
├── scripts/        # Framework scripts (renamed with framework-* prefix)
├── commands/       # Basic commands
└── output-styles/  # Core output style
```

#### Framework Domains
```
domains/
├── installation-system/   # Installation capability
├── deep-research/         # Research capability
├── lean-canvas/          # Canvas methodology
├── communication/        # Communication tools
└── office-tools/         # Excel/PPT tools (NEW)
```

**Why Public?**: These are reusable capabilities that benefit the community

---

### 🔧 BUILDER Repository (PRIVATE)
**Purpose**: Internal tools for developing the framework itself

```
.claude/
├── agents/         # claude-projects-* meta builders
├── hooks/          # builder-* distribution hooks
├── scripts/        # builder-* distribution scripts
├── commands/       # Development commands (auto-switch, smart-switch)
└── output-styles/  # claude-projects-builder.md
```

**Why Private?**: Contains proprietary development methodologies and internal tools

---

### 🔒 PROJECTS Repository (PRIVATE)
**Purpose**: Confidential client work and proprietary implementations

```
projects/
├── claude-projects-development/
│   ├── mvp-oct-01/
│   │   ├── 00-sprints/      # 38+ sprints of CONFIDENTIAL development work
│   │   ├── 00-pm/           # Internal project management
│   │   └── 99-research/     # Proprietary research
│   └── mvp (deprecated)/    # Historical confidential work
│
├── deep-research/
│   └── kuka-sustainable-innovations/  # CLIENT PROJECT - CONFIDENTIAL
│       ├── 00-sprints/
│       ├── 00-pm/
│       └── 99-research/
│
└── [other client projects]/
```

**Why Private?**:
- Contains client-specific implementations
- Proprietary research and strategies
- Internal development history
- Competitive advantages
- Client confidential information

---

## Security Implications

### Public Assets (FRAMEWORK)
✅ Can be shared:
- Generic framework capabilities
- Reusable domain tools
- Documentation templates
- General-purpose hooks and scripts

### Private Assets (BUILDER & PROJECTS)
🔒 Must remain private:
- Client project implementations
- Proprietary methodologies
- Internal sprint work
- Research findings
- Strategic development plans
- KUKA project details
- Any client-specific content

---

## Distribution Rules

### When Distributing from PROJECTS → FRAMEWORK

**NEVER move**:
- Anything from `00-sprints/` (confidential work)
- Anything from `00-pm/` (internal planning)
- Anything from `99-research/` (proprietary research)
- Client-specific implementations
- Sprint artifacts
- Internal documentation

**ONLY move**:
- Sanitized, genericized capabilities
- Tools that have no client-specific information
- Framework improvements that are abstracted

### Access Control

| Repository | Who Has Access |
|------------|---------------|
| **framework** | Everyone (open source) |
| **builder** | Core development team only |
| **projects** | Project collaborators only (client-specific) |

---

## Migration Checklist

Before moving ANY asset, verify:

- [ ] Contains NO client names or specifics
- [ ] Contains NO proprietary strategies
- [ ] Contains NO internal metrics or data
- [ ] Has been sanitized of all confidential information
- [ ] Is genuinely useful for public consumption
- [ ] Does not reveal competitive advantages

---

## Summary

The three-repository structure provides clear separation:

1. **PUBLIC GOOD**: Framework (helps everyone)
2. **INTERNAL TOOLS**: Builder (how we build)
3. **CONFIDENTIAL WORK**: Projects (what we built for whom)

This ensures client confidentiality while still contributing to open source.