# Commands Design: Installation-Testing Domain

## Design Overview

Three specialized commands provide comprehensive installation testing capabilities, from interactive testing workflows to headless automation for CI/CD integration.

## 1. Install-Test Command

**File**: `.claude/commands/installation/install-test.md`

### Core Purpose
Interactive installation testing command that activates the installation-tester output-style and provides guided testing workflows.

### YAML Frontmatter Design
```yaml
---
name: "install-test"
description: "Interactive installation testing with new user methodology"
category: "installation"
domain: "installation-testing"
output_style: "installation-tester"
requires_approval: false
---
```

### Command Implementation Design
```markdown
## Command: /install-test

**Purpose**: Execute comprehensive installation testing using "new user" methodology

**Syntax**:
- `/install-test` - Full interactive testing
- `/install-test --repo framework` - Framework repository only
- `/install-test --repo builder` - Builder tools testing
- `/install-test --repo projects` - Projects examples testing
- `/install-test --scenario obsidian` - Focus on Obsidian Terminal integration

**Process**:
1. Activates installation-tester output-style automatically
2. Initiates environment-checker for system validation
3. Guides through systematic installation testing
4. Uses repository-coordinator for multi-repo scenarios
5. Employs gap-detector for documentation analysis
6. Concludes with installation-validator for comprehensive verification

**Output**: Comprehensive test report with actionable recommendations
```

### Interactive Workflow Design
```markdown
**Phase-by-Phase User Interaction**:

**Phase 0 - Environment Analysis**:
- Prompt user for testing scope (which repositories)
- Execute environment-checker automatically
- Display system readiness assessment
- Guide user through any prerequisite setup needed

**Phase 1 - Installation Planning**:
- Present testing scenarios based on user selection
- Guide selection of validation checkpoints
- Establish success criteria with user input
- Plan "new user" approach with minimal assumptions

**Phase 2 - Testing Execution**:
- Provide step-by-step guidance for installation
- Prompt user to document confusion points
- Guide through all repository combinations as selected
- Focus special attention on Obsidian Terminal integration

**Phase 3 - Gap Detection**:
- Automatically invoke gap-detector for issues encountered
- Guide user through documentation gap analysis
- Generate improvement recommendations collaboratively
- Link to existing comprehensive documentation

**Phase 4 - Validation & Reporting**:
- Execute installation-validator for comprehensive verification
- Generate detailed test report with user
- Provide actionable recommendations for improvements
- Create framework improvement suggestions as needed
```

## 2. Validate-Setup Command

**File**: `.claude/commands/installation/validate-setup.md`

### Core Purpose
Quick post-installation validation command for health checking and integration verification.

### YAML Frontmatter Design
```yaml
---
name: "validate-setup"
description: "Quick post-installation validation and health check"
category: "installation"
domain: "installation-testing"
requires_approval: false
---
```

### Command Implementation Design
```markdown
## Command: /validate-setup

**Purpose**: Quick validation of existing installation health and functionality

**Syntax**:
- `/validate-setup` - Full validation of current setup
- `/validate-setup --quick` - Essential validations only
- `/validate-setup --obsidian` - Focus on Obsidian Terminal integration
- `/validate-setup --mcp` - Focus on MCP server functionality
- `/validate-setup --report` - Generate detailed validation report

**Process**:
1. Executes installation-validator for systematic verification
2. Tests critical integration points (MCP, Obsidian Terminal)
3. Validates framework component accessibility
4. Checks performance baselines
5. Generates health status report

**Output**: Health status with pass/fail indicators and remediation guidance
```

### Validation Categories Design
```markdown
**Core Validation Areas**:

**Framework Structure**:
- ✅ Directory structure completeness
- ✅ Component deployment verification
- ✅ Configuration file validation
- ✅ Permission and accessibility

**Integration Health**:
- ✅ MCP server functionality
- ✅ Obsidian Terminal plugin operation
- ✅ Claude Code framework access
- ✅ Cross-component communication

**Performance Baselines**:
- ✅ Framework startup time
- ✅ Command response time
- ✅ Resource utilization levels
- ✅ Integration response times

**Quick Mode Validations** (essential only):
- ✅ Claude Code access to framework
- ✅ MCP servers loading
- ✅ Basic command functionality
```

## 3. Headless-Install-Test Command

**File**: `.claude/commands/installation/headless-install-test.md`

### Core Purpose
Automated installation testing command for CI/CD pipelines and batch testing scenarios.

### YAML Frontmatter Design
```yaml
---
name: "headless-install-test"
description: "Automated headless installation testing for CI/CD integration"
category: "installation"
domain: "installation-testing"
requires_approval: false
automation_compatible: true
---
```

### Command Implementation Design
```markdown
## Command: /headless-install-test

**Purpose**: Automated installation testing without user interaction for CI/CD pipelines

**Syntax**:
- `/headless-install-test` - Full automated testing suite
- `/headless-install-test --config path/to/test-config.json` - Custom test configuration
- `/headless-install-test --output-format json` - Machine-readable output
- `/headless-install-test --parallel` - Parallel execution mode
- `/headless-install-test --timeout 300` - Custom timeout (seconds)

**Process**:
1. Loads test configuration (default or custom)
2. Executes environment-checker automatically
3. Runs systematic installation testing without user prompts
4. Uses repository-coordinator for complex scenarios
5. Employs gap-detector for automated analysis
6. Concludes with installation-validator for verification
7. Generates machine-readable test reports

**Output**: JSON/XML test results suitable for CI/CD processing
```

### Automation Configuration Design
```json
{
  "test_configuration": {
    "repositories": ["framework", "builder", "projects"],
    "scenarios": [
      "framework-only",
      "framework-builder",
      "full-stack",
      "obsidian-integration"
    ],
    "validation_levels": ["essential", "comprehensive", "performance"],
    "timeout_seconds": 300,
    "output_format": "json",
    "parallel_execution": true,
    "failure_handling": "continue",
    "report_destination": "/tmp/installation-test-results"
  }
}
```

### CI/CD Integration Design
```markdown
**Pipeline Integration Patterns**:

**GitHub Actions Integration**:
```yaml
- name: Installation Testing
  run: |
    claude /headless-install-test --output-format json --timeout 300
    # Process results for pipeline decisions
```

**Jenkins Integration**:
```groovy
stage('Installation Testing') {
    steps {
        sh 'claude /headless-install-test --config ci-test-config.json'
        publishTestResults testResultsPattern: 'installation-test-results.xml'
    }
}
```

**Performance Monitoring**:
- Integration with monitoring systems
- Test execution metrics collection
- Performance regression detection
- Success rate trending analysis
```

## Command Integration Matrix

### Cross-Command Coordination
```markdown
**Typical Usage Patterns**:

**Development Workflow**:
1. `/install-test` - Interactive testing during development
2. `/validate-setup` - Quick health checks
3. `/headless-install-test` - Automated validation in CI/CD

**Issue Resolution Workflow**:
1. `/validate-setup` - Identify current issues
2. `/install-test --scenario obsidian` - Focus testing on problematic areas
3. `/headless-install-test` - Verify fixes with comprehensive testing

**Release Validation Workflow**:
1. `/headless-install-test --parallel` - Comprehensive automated testing
2. `/validate-setup --report` - Detailed health assessment
3. `/install-test` - Final interactive verification with "new user" perspective
```

### Output-Style Integration
```markdown
**Installation-Tester Activation**:
- `/install-test` automatically activates installation-tester output-style
- Other commands can optionally activate the style for enhanced workflows
- Seamless integration with output-style methodology and subagent coordination
```

## Framework Integration Design

### Existing Command Ecosystem Integration
```markdown
**Command Structure Consistency**:
- Follows established command patterns and conventions
- Integrates with existing command infrastructure
- Maintains consistency with framework command naming
- Respects command categorization and organization
```

### Slash Command Integration
```markdown
**Claude Code Integration**:
- Full slash command functionality
- Integration with Claude Code command parser
- Consistent help documentation and usage patterns
- Error handling and user guidance consistency
```

## Design Principles

### 1. Progressive Complexity
Commands range from quick validation to comprehensive testing, supporting different user needs and scenarios.

### 2. Automation Compatibility
Design enables both interactive and automated usage patterns for comprehensive CI/CD integration.

### 3. Actionable Results
Every command produces actionable results that guide users toward successful installation resolution.

### 4. Framework Consistency
Commands maintain consistency with established framework patterns while adding specialized installation testing capabilities.

### 5. User Experience Focus
Interactive commands guide users through complex testing scenarios while automated commands provide efficient validation for systems.

The command design creates a comprehensive installation testing interface that serves both human users and automated systems while maintaining consistency with framework standards and user experience expectations.