# Subagents Design: Installation-Testing Domain

## Design Overview

Four specialized subagents create a comprehensive installation testing ecosystem, each with distinct responsibilities but seamless integration for complete validation coverage.

## 1. Installation-Validator Agent

**File**: `.claude/agents/installation-validator.md`

### Core Purpose
End-to-end installation validation specialist that executes systematic testing workflows across all repository combinations.

### YAML Frontmatter Design
```yaml
---
name: "installation-validator"
description: "Comprehensive end-to-end installation validation specialist"
version: "1.0"
domain: "installation-testing"
classification: "framework"
registry: "framework"
manifest_targets: ["framework", "builder"]
---
```

### Key Capabilities
- **Multi-Repository Testing**: Framework + builder + projects in all combinations
- **Integration Validation**: Especial focus on Obsidian Terminal plugin setup
- **Success/Failure Reporting**: Detailed test reports with actionable recommendations
- **Performance Baselines**: Establish installation performance metrics
- **End-to-End Verification**: Complete user journey validation

### Tool Requirements
- Read, Write, Bash, Glob, Grep (for file system operations)
- TodoWrite (for progress tracking)
- Task (for coordination with other agents)

### Integration Pattern
```markdown
**MANDATORY Usage Pattern**:
- Use AFTER installation testing completion
- MUST validate all installation components
- Send validation results to validation-specialist
- Generate comprehensive test reports
```

## 2. Environment-Checker Agent

**File**: `.claude/agents/environment-checker.md`

### Core Purpose
System prerequisite and environment readiness validation specialist.

### YAML Frontmatter Design
```yaml
---
name: "environment-checker"
description: "System prerequisite and environment readiness validation"
version: "1.0"
domain: "installation-testing"
classification: "framework"
registry: "framework"
manifest_targets: ["framework"]
---
```

### Key Capabilities
- **System Detection**: OS, architecture, software versions
- **Dependency Verification**: Required tools, permissions, configurations
- **Environment Assessment**: PATH validation, directory permissions
- **Prerequisite Checking**: Pre-installation readiness assessment
- **Conflict Detection**: Existing installation conflicts

### Validation Focus Areas
```markdown
**Core Validations**:
- Claude Code installation and version
- Git configuration and access
- Node.js for MCP servers (via npx)
- Obsidian installation detection
- Python availability (optional components)
- Directory permissions and PATH configuration
```

### Integration Pattern
```markdown
**MANDATORY Usage Pattern**:
- Use BEFORE any installation testing
- MUST validate system prerequisites
- Document environment baseline
- Flag potential issues early
```

## 3. Gap-Detector Agent

**File**: `.claude/agents/gap-detector.md`

### Core Purpose
Installation documentation analysis specialist that identifies missing steps and improvement opportunities.

### YAML Frontmatter Design
```yaml
---
name: "gap-detector"
description: "Installation documentation gap analysis and improvement specialist"
version: "1.0"
domain: "installation-testing"
classification: "framework"
registry: "framework"
manifest_targets: ["framework", "builder"]
---
```

### Key Capabilities
- **Documentation Analysis**: Compare actual vs documented installation processes
- **Gap Identification**: Missing steps, unclear instructions, broken links
- **Improvement Recommendations**: Actionable suggestions for documentation enhancement
- **Link Validation**: Verify references to existing comprehensive guides
- **Issue Creation**: Generate framework improvement issues

### Analysis Framework
```markdown
**Gap Analysis Methodology**:
- Step-by-step documentation review
- User experience pain point identification
- Cross-reference validation with existing comprehensive guides
- Improvement prioritization based on impact and effort
- Integration with issue tracking systems
```

### Integration Pattern
```markdown
**MANDATORY Usage Pattern**:
- Use DURING installation testing when encountering issues
- MUST analyze documentation gaps systematically
- Generate actionable improvement recommendations
- Link to existing comprehensive documentation
```

## 4. Repository-Coordinator Agent

**File**: `.claude/agents/repository-coordinator.md`

### Core Purpose
Multi-repository installation orchestration specialist managing complex installation scenarios.

### YAML Frontmatter Design
```yaml
---
name: "repository-coordinator"
description: "Multi-repository installation orchestration and coordination"
version: "1.0"
domain: "installation-testing"
classification: "framework"
registry: "framework"
manifest_targets: ["framework", "builder"]
---
```

### Key Capabilities
- **Installation Orchestration**: Coordinate framework + builder + projects combinations
- **Dependency Resolution**: Manage installation order and dependencies
- **Conflict Handling**: Resolve installation conflicts and overlaps
- **Integration Coordination**: Ensure seamless component integration
- **Rollback Management**: Handle failed installations and cleanup

### Coordination Scenarios
```markdown
**Primary Scenarios**:
- Framework-only installation
- Framework + builder combination
- Framework + projects combination
- Complete full-stack installation (framework + builder + projects)
- Obsidian Terminal integration across all scenarios
```

### Integration Pattern
```markdown
**CRITICAL Usage Pattern**:
- Use PROACTIVELY for any multi-repository installation testing
- MUST coordinate installation ordering and dependencies
- Handle complex installation scenarios
- Integrate with deployment-coordinator for advanced scenarios
```

## Subagent Integration Matrix

### Cross-Agent Coordination
```markdown
**Typical Workflow Integration**:

1. **environment-checker** → Validates system prerequisites
2. **repository-coordinator** → Plans multi-repository installation approach
3. **installation-validator** → Executes systematic installation testing
4. **gap-detector** → Analyzes issues and generates improvements

**Parallel Execution Scenarios**:
- Multiple repository testing (send all coordination tasks in ONE message)
- Comprehensive validation (send all validation tasks in ONE message)
- Gap analysis across multiple documentation sources (parallel analysis)
```

### Validation Requirements
```markdown
**MANDATORY Validation Chain**:
- After environment-checker → validate environment assessment
- After repository-coordinator → validate coordination plan
- After installation-validator → validate test results
- After gap-detector → validate improvement recommendations

**All validation tasks sent to validation-specialist in parallel for efficiency**
```

## Design Principles

### 1. Specialization with Integration
Each agent has clear, distinct responsibilities while maintaining seamless integration capabilities.

### 2. "New User" Perspective
All agents approach validation from the perspective of someone with no prior knowledge of the framework.

### 3. Comprehensive Coverage
Together, the four agents provide complete coverage of the installation testing domain.

### 4. Framework Consistency
All agents follow established framework patterns for subagent design, validation, and integration.

### 5. Actionable Outputs
Every agent produces actionable results that contribute to systematic installation improvement.

The subagent design creates a robust, comprehensive installation testing ecosystem that transforms the "Better Initial Prompt for Installation Testers" into systematic, reusable validation infrastructure.