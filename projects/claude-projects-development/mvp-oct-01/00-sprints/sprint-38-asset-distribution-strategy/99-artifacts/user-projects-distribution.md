# User Projects Distribution - THE ACTUAL WORK

## THIS is What Goes to PROJECTS Repository!

You're absolutely right - I was focusing on the framework components and completely missed the actual user project work. Here's what really needs to go to the PROJECTS repository:

---

## USER PROJECT CONTENT → PROJECTS REPOSITORY

### claude-projects-development User Projects
| Directory | Type | Target Repo | Description |
|-----------|------|-------------|-------------|
| `projects/claude-projects-development/mvp (deprecated)/` | Sprint work | **PROJECTS** | Historical sprint work |
| `projects/claude-projects-development/mvp-oct-01/` | Active sprints | **PROJECTS** | Current sprint work |
| `projects/claude-projects-development/mvp-oct-01/00-sprints/` | All sprints | **PROJECTS** | Sprint 1-38+ implementations |
| `projects/claude-projects-development/mvp-oct-01/00-pm/` | Project mgmt | **PROJECTS** | PM documentation |
| `projects/claude-projects-development/mvp-oct-01/99-research/` | Research | **PROJECTS** | Research artifacts |

#### Detailed Sprint Content (mvp-oct-01)
```
projects/claude-projects-development/mvp-oct-01/
├── 00-sprints/
│   ├── sprint-01-initial-setup/
│   ├── sprint-02-framework-foundation/
│   ├── ...
│   ├── sprint-33-installation-guided-experience/
│   ├── sprint-34-headless-installation-design/
│   ├── sprint-35-obsidian-terminal-integration/
│   ├── sprint-36-installation-headless-enhancement/
│   ├── sprint-37-builder-output-style-optimization/
│   └── sprint-38-asset-distribution-strategy/  [CURRENT]
├── 00-pm/
│   ├── roadmap.md
│   ├── backlog.md
│   └── retrospectives/
└── 99-research/
    └── various research documents
```

### deep-research User Projects
| Directory | Type | Target Repo | Description |
|-----------|------|-------------|-------------|
| `projects/deep-research/kuka-sustainable-innovations/` | Research project | **PROJECTS** | KUKA sustainability research |
| `projects/deep-research/kuka-sustainable-innovations/00-sprints/` | Sprint work | **PROJECTS** | Research sprints |
| `projects/deep-research/kuka-sustainable-innovations/99-research/` | Research | **PROJECTS** | Research artifacts |

### installation-system User Projects
| Directory | Type | Target Repo | Description |
|-----------|------|-------------|-------------|
| `projects/installation-system/00-pm/` | Project mgmt | **PROJECTS** | Installation PM docs |
| Any sprint directories | Sprint work | **PROJECTS** | Installation sprints |

### lean-canvas User Projects
| Directory | Type | Target Repo | Description |
|-----------|------|-------------|-------------|
| Any canvas implementations | User work | **PROJECTS** | Actual canvas projects |
| Sprint directories | Sprint work | **PROJECTS** | Canvas development |

### communication User Projects
| Directory | Type | Target Repo | Description |
|-----------|------|-------------|-------------|
| Any communication projects | User work | **PROJECTS** | Communication implementations |
| Sprint directories | Sprint work | **PROJECTS** | Communication development |

---

## CORRECTED DISTRIBUTION PLAN

### What REALLY Goes Where:

#### 🏗️ FRAMEWORK Repository (PUBLIC)
- `.claude/` root framework components
- `domains/` with framework capabilities:
  - `installation-system/` (framework capability)
  - `deep-research/` (framework capability)
  - `lean-canvas/` (framework capability)
  - `communication/` (framework capability)
  - `office-tools/` (new - framework capability)
- **NO USER PROJECTS**

#### 🔧 BUILDER Repository (PRIVATE)
- `.claude/` builder tools only
- `claude-projects-development` tools and meta-system
- **NO USER PROJECTS**

#### 📚 PROJECTS Repository (PUBLIC)
- **ALL USER PROJECT WORK**:
  ```
  projects/
  ├── claude-projects-development/
  │   ├── mvp (deprecated)/     [ALL CONTENT]
  │   └── mvp-oct-01/          [ALL CONTENT]
  │       ├── 00-sprints/      [38+ sprints of actual work]
  │       ├── 00-pm/           [Project management]
  │       └── 99-research/     [Research documents]
  │
  ├── deep-research/
  │   └── kuka-sustainable-innovations/  [ALL CONTENT]
  │       ├── 00-sprints/
  │       ├── 00-pm/
  │       └── 99-research/
  │
  ├── installation-system/
  │   └── 00-pm/               [Project management docs]
  │
  ├── lean-canvas/
  │   └── [Any user canvas projects]
  │
  └── communication/
      └── [Any user communication projects]
  ```

---

## The Key Distinction

### Framework Components vs User Work

| Type | Description | Goes To |
|------|-------------|---------|
| **.claude/** directories | Framework tooling, capabilities | FRAMEWORK or BUILDER |
| **00-sprints/** directories | Actual sprint work, implementations | **PROJECTS** |
| **00-pm/** directories | Project management, planning | **PROJECTS** |
| **99-research/** directories | Research, documentation | **PROJECTS** |
| **mvp*/** directories | All MVP work and iterations | **PROJECTS** |
| **User implementations** | Any actual project work | **PROJECTS** |

---

## Summary

You were absolutely right - I was missing the most important part:

1. **Framework/Builder repos**: Get the TOOLS (.claude/ components)
2. **Projects repo**: Gets the ACTUAL WORK (sprints, pm, research, implementations)

The projects repository should contain all the real project work that users have created using the framework - all those sprints, research documents, and implementations. This is the actual valuable content that demonstrates how to use the framework.

**Total for PROJECTS repo**:
- 38+ sprints from claude-projects-development
- KUKA research project
- All PM documentation
- All research artifacts
- Any user implementations

This is the real meat of the distribution!