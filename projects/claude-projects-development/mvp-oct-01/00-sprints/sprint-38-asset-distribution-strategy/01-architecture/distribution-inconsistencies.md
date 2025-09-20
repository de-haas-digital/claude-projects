# Distribution Inconsistencies Analysis

## Critical Issues Found

After analyzing CLAUDE.md files and output-styles against our distribution plan, here are the **MUST FIX** items:

---

## 🔴 CRITICAL: Path & Location Inconsistencies

### 1. Root CLAUDE.md Structure
**Current** (line 10-19):
```
claude-projects/
├── .claude/                    # Framework components
├── projects/                   # Your domain projects
├── ops/                       # Operational tools
└── CLAUDE.md                  # This file
```

**NEEDS UPDATE** for each repository:

#### FRAMEWORK Repository CLAUDE.md:
```
framework/
├── .claude/                    # Core framework components
├── .obsidian/                 # IDE configuration
├── .message-bus/              # Inter-domain communication
├── domains/                   # Framework capabilities [NEW]
│   ├── installation-system/
│   ├── deep-research/
│   ├── lean-canvas/
│   ├── communication/
│   └── office-tools/
├── ops/                       # Operational tools
├── docs/                      # Documentation
└── CLAUDE.md                  # This file
```

#### BUILDER Repository CLAUDE.md:
```
builder/
├── .claude/                    # Builder meta-tools
│   ├── agents/                # claude-projects-* builders
│   ├── hooks/                 # builder-* distribution
│   ├── scripts/               # builder-* engines
│   └── output-styles/         # claude-projects-builder
└── CLAUDE.md                  # This file
```

#### PROJECTS Repository CLAUDE.md:
```
projects/
├── claude-projects-development/
│   ├── mvp-oct-01/           # Active sprints
│   └── mvp (deprecated)/     # Historical
├── deep-research/
│   └── kuka-sustainable-innovations/
└── [client-projects]/
```

---

## 🔴 CRITICAL: Output Style Location References

### 2. claude-projects-builder.md (lines 22-30)
**Current**:
```
| Output Styles | Root/.claude/output-styles/                | Domain workflows
|               | projects/{{DOMAIN}}/.claude/output-styles/ |
| Subagents     | Root/.claude/agents/                       | Task specialization
|               | projects/{{DOMAIN}}/.claude/agents/
```

**NEEDS UPDATE**:
```
| Output Styles | framework/.claude/output-styles/           | Core styles
|               | framework/domains/{{DOMAIN}}/.claude/output-styles/ | Domain styles
| Subagents     | framework/domains/{{DOMAIN}}/.claude/agents/ | Domain agents
|               | builder/.claude/agents/                    | Builder agents only
```

---

## 🔴 CRITICAL: GitHub Repository References

### 3. README.md & Documentation
**Current** (multiple references):
- `https://github.com/claude-projects/framework`
- `https://github.com/claude-projects/builder`
- `https://github.com/claude-projects/projects`

**CORRECT** - These are fine! They match our distribution plan.

**BUT** - Need to add visibility notes:
```markdown
- Framework: PUBLIC - https://github.com/claude-projects/framework
- Builder: PRIVATE - https://github.com/claude-projects/builder (invite only)
- Projects: PRIVATE - https://github.com/claude-projects/projects (client access)
```

---

## 🟡 IMPORTANT: Sprint Structure References

### 4. Sprint Location Assumptions
**Current** in CLAUDE.md (lines 25-31):
```
my-project/
├── 00-sprints/               # Sprint execution
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

**NEEDS CLARIFICATION**:
- In FRAMEWORK: No sprints (just domains)
- In BUILDER: No sprints (just tools)
- In PROJECTS: THIS is where sprints live

Should be:
```
# For FRAMEWORK/BUILDER:
No sprint structure - operational only

# For PROJECTS:
client-project/
├── 00-sprints/               # Sprint execution
├── 00-pm/                    # Project management
└── 99-research/              # Research assets
```

---

## 🟡 IMPORTANT: Domain Registry Metadata

### 5. Domain CLAUDE.md Headers
**Current** (claude-projects-development):
```
**Domain**: claude-projects-development
**Registry**: private
```

**NEEDS UPDATE** based on new location:
```
# For domains moving to FRAMEWORK:
**Domain**: deep-research
**Registry**: public
**Repository**: framework

# For builder domain:
**Domain**: claude-projects-development
**Registry**: private
**Repository**: builder
```

---

## 🟡 IMPORTANT: Script Path References

### 6. Hardcoded Script Paths
Many scripts will reference old paths:
- `.claude/scripts/distribute-framework-agents.sh`
- Should become: `builder-distribute-agents.sh`

All scripts need:
1. Renamed with prefixes
2. Path updates for cross-repo access
3. Detection logic for which repo they're in

---

## 🔵 MINOR: Template Variables

### 7. Output Style Templates
Current uses `{{DOMAIN}}` assuming single repo.

Need to add:
- `{{REPOSITORY}}` - Which repo (framework/builder/projects)
- `{{VISIBILITY}}` - public/private
- `{{DOMAIN_PATH}}` - Full path to domain

---

## Action Items

### Must Fix Before Distribution:

1. **Create 3 different CLAUDE.md files**:
   - `CLAUDE.framework.md` - For framework repo
   - `CLAUDE.builder.md` - For builder repo
   - `CLAUDE.projects.md` - For projects repo

2. **Update claude-projects-builder.md**:
   - Fix path references
   - Add repository awareness
   - Update domain locations

3. **Add Repository Detection**:
   ```bash
   detect_repository() {
       if [[ -d "domains/" ]]; then
           echo "framework"
       elif [[ -d ".claude/agents/claude-projects-builder.md" ]]; then
           echo "builder"
       elif [[ -d "*/00-sprints" ]]; then
           echo "projects"
       fi
   }
   ```

4. **Update all domain CLAUDE.md files**:
   - Add **Repository** field
   - Update **Registry** based on target

5. **Create Migration Script**:
   - Updates all paths
   - Renames all scripts
   - Fixes all references

---

## Summary

The distribution plan is solid, but we have **significant inconsistencies** in:
1. **Path references** (assuming single repo structure)
2. **Location mappings** (Root/.claude vs framework/.claude)
3. **Sprint assumptions** (not all repos have sprints)
4. **Script naming** (missing domain prefixes)
5. **Domain metadata** (missing repository field)

These MUST be fixed before executing the distribution to avoid breaking the framework!