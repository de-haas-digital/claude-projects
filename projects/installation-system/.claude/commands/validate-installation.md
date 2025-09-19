---
name: "validate-installation"
description: "Quick post-installation validation and health check with comprehensive system verification"
category: "installation"
domain: "installation-system"
requires_approval: false
---

# Command: /validate-installation

## Purpose
Execute quick post-installation validation and comprehensive health checking for existing claude-projects framework installations. This command provides immediate verification of installation completeness, integration health, and performance baselines without requiring full reinstallation.

## Syntax Options

```bash
# Full validation of current installation setup
/validate-installation

# Quick validation (essential checks only)
/validate-installation --quick

# Integration-focused validation
/validate-installation --obsidian      # Focus on Obsidian Terminal integration
/validate-installation --mcp           # Focus on MCP server functionality
/validate-installation --agents        # Focus on framework agents accessibility

# Detailed reporting and analysis
/validate-installation --report        # Generate detailed validation report
/validate-installation --performance   # Include performance baseline analysis
/validate-installation --gaps          # Focus on gap detection and improvements

# Recovery and improvement modes
/validate-installation --repair        # Attempt automatic repair of detected issues
/validate-installation --improve       # Generate improvement recommendations

# Issue reporting (NEW)
/validate-installation --create-issues # Automatically create GitHub issues for problems
/validate-installation --dry-run       # Preview issues without creating them
```

## Validation Process

### Automatic Execution Flow
1. **MANDATORY: Validates Obsidian Terminal installation (blocks if missing)**
2. **Activates installation-terminal-configurator for Terminal setup**
3. **Runs font-sync-manager for screen-adaptive font configuration**
4. **Activates installation-validator agent for systematic verification**
5. **Tests critical integration points (MCP, Obsidian Terminal, framework access)**
3. **Validates framework component accessibility and performance**
4. **Checks performance baselines and resource utilization**
5. **Generates comprehensive health status report with remediation guidance**

### Validation Categories

#### Framework Structure Validation
```markdown
**Core Structure Checks**:
✅ Directory structure completeness (.claude/, projects/, ops/)
✅ Component deployment verification (agents, hooks, output-styles, commands)
✅ Configuration file validation (settings.json, .mcp.json, CLAUDE.md)
✅ Permission and accessibility verification
✅ Git repository configuration and remote connectivity
```

#### Integration Health Assessment
```markdown
**Critical Integration Points**:
❗ MANDATORY: Obsidian Terminal plugin installation and configuration
✅ Terminal font synchronization with screen-adaptive sizing
✅ MCP server functionality and connectivity
✅ Claude Code framework access and component visibility
✅ Cross-component communication and data flow
✅ Subagent accessibility and operational status
```

#### Performance Baseline Verification
```markdown
**Performance Metrics**:
✅ Framework startup time and responsiveness
✅ Command response time and execution efficiency
✅ Resource utilization levels and optimization
✅ Integration response times and latency analysis
✅ System resource availability and capacity
```

### Quick Mode Validations (--quick)
```markdown
**Essential Validations Only**:
✅ Claude Code access to framework components
✅ MCP servers loading and basic functionality
✅ Framework commands accessibility and execution
✅ Critical configuration files integrity
✅ Basic system resource availability

**Execution Time**: < 30 seconds
**Use Case**: Rapid health check during development
```

## Expected Output Formats

### Standard Validation Report
```markdown
📋 **INSTALLATION VALIDATION REPORT**

**System**: macOS 14.6 with claude-projects framework v4.0
**Validation Time**: 2025-09-18 15:42:33 UTC
**Validation Duration**: 1 minute 23 seconds

## Framework Structure ✅
✓ Directory structure: Complete (.claude/, projects/, ops/)
✓ Component deployment: 47 agents, 23 hooks, 8 output-styles, 12 commands
✓ Configuration files: All present and valid
✓ Permissions: Proper access levels confirmed

## Obsidian Terminal (MANDATORY) ✅
✓ Plugin Installation: Verified and enabled
✓ Configuration: Auto-generated and validated
✓ Font Synchronization: 14px (adapted from 16px for 14" screen)
✓ Font Family: SF Mono (synced with Obsidian)
✓ Launcher: Executable and functional

## Integration Health ✅
✓ MCP Servers: 3/3 responding (web-search, claude-api, filesystem)
✓ Claude Code Access: Framework components accessible
✓ Cross-Component: All integrations operational

## Performance Baselines ✅
✓ Framework Startup: 2.3 seconds (optimal)
✓ Command Response: 0.8 seconds average (excellent)
✓ Resource Usage: 12% CPU, 145MB RAM (efficient)
✓ Integration Latency: 0.2 seconds average (fast)

**OVERALL STATUS**: ✅ HEALTHY
**Installation Quality Score**: A+ (98.7% optimal)
**Recommendations**: No critical issues detected
```

### Quick Mode Report
```markdown
⚡ **QUICK VALIDATION COMPLETE**

✅ Framework Access: Operational
✅ MCP Servers: 3/3 Active
✅ Commands: All functional
✅ Configuration: Valid

**Status**: HEALTHY
**Duration**: 18 seconds
**Next**: Run full validation for comprehensive analysis
```

### Issue Detection Report
```markdown
⚠️ **VALIDATION ISSUES DETECTED**

## Critical Issues (Require Immediate Attention)
❌ **BLOCKING: Obsidian Terminal Not Installed**
   - **Impact**: Framework cannot function without Terminal integration
   - **Resolution**: Install Terminal from Obsidian Community Plugins
   - **Command**: Open Settings → Community Plugins → Browse → Search "Terminal"
   - **Auto-Fix**: Run `/validate-installation --repair` after plugin installation

❌ **Terminal Font Configuration**: Not optimized for screen size
   - **Impact**: Font too large on 14" screen (16px instead of 14px)
   - **Resolution**: Run font synchronization
   - **Command**: `bash .claude/scripts/font-sync-manager.sh`
   - **Auto-Fix**: Included in repair mode

❌ **MCP Server Connectivity**: claude-api server not responding
   - **Impact**: Excel/PowerPoint generation unavailable
   - **Resolution**: Check API key configuration in .mcp.json
   - **Command**: `claude /mcp-setup --configure-api`

## Warnings (Recommended Fixes)
⚠️ **Obsidian Terminal Performance**: Slower than optimal response times
   - **Impact**: Terminal commands taking 3-5 seconds
   - **Resolution**: Restart Obsidian or check system resources
   - **Command**: Restart Obsidian application

## Performance Recommendations
📈 **System Optimization**: 23% CPU usage detected
   - **Recommendation**: Consider closing unused applications
   - **Benefit**: Improved framework response times

**Repair Mode**: Run `/validate-installation --repair` for automatic fixes
```

## Automated Issue Creation (NEW)

### Issue Detection and Reporting
```markdown
**Automated GitHub Issue Creation**:
- **Detection**: Automatically identifies installation problems during validation
- **Severity Classification**: BLOCKING, CRITICAL, IMPORTANT, MINOR, INFO
- **Context Collection**: Gathers diagnostic data while protecting privacy
- **User Consent**: Always requests permission before creating issues
- **Duplicate Prevention**: Checks for existing issues before creation
```

### Usage Examples
```bash
# Create issues for any detected problems
/validate-installation --create-issues

# Preview what issues would be created
/validate-installation --dry-run

# Quick validation with issue creation
/validate-installation --quick --create-issues
```

### Privacy Protection
```markdown
**Data Sanitization**:
✅ API keys and tokens automatically redacted
✅ Home directory paths replaced with ~
✅ Sensitive environment variables removed
✅ User can review issues before submission
✅ Opt-out available at any time
```

## Integration with Installation System

### Installation-Validator Agent Coordination
```markdown
**Comprehensive Agent Integration**:
- **Systematic Verification**: Uses installation-validator for thorough checking
- **Multi-Repository Testing**: Validates framework, builder, projects components
- **Integration Testing**: Comprehensive MCP, Obsidian, Claude Code verification
- **Performance Analysis**: Establishes and compares performance baselines
- **Detailed Reporting**: Generates actionable recommendations and issue resolution
```

### Gap Detection Integration
```markdown
**Continuous Improvement**:
- **Gap Identification**: Automatically detects installation gaps during validation
- **Improvement Recommendations**: Suggests enhancements based on validation results
- **System Enhancement**: Feeds validation findings back into installation system
- **Knowledge Base**: Updates installation knowledge for future users
```

## Use Case Scenarios

### Development Workflow
```bash
# Quick health check during development
/validate-installation --quick

# Comprehensive validation before important work
/validate-installation --report

# Focus on specific integration point
/validate-installation --obsidian
```

### Troubleshooting Workflow
```bash
# Detect issues with comprehensive analysis
/validate-installation --gaps

# Attempt automatic repairs
/validate-installation --repair

# Generate detailed report for support
/validate-installation --report --performance
```

### Maintenance Workflow
```bash
# Regular system health monitoring
/validate-installation

# System optimization analysis
/validate-installation --performance --improve

# Preventive maintenance checking
/validate-installation --report
```

## Success Criteria

### Validation Completeness
- [ ] All framework structure components validated
- [ ] Critical integration points verified and functional
- [ ] Performance baselines established and within optimal ranges
- [ ] System resource utilization assessed and acceptable
- [ ] Configuration integrity confirmed across all components

### Issue Resolution
- [ ] All detected issues clearly identified with severity levels
- [ ] Actionable resolution steps provided for each issue
- [ ] Repair options available for automatically fixable problems
- [ ] Improvement recommendations generated for optimization opportunities
- [ ] Comprehensive reporting suitable for troubleshooting and support

### Integration Excellence
- [ ] MCP servers validated and responding correctly
- [ ] Obsidian Terminal integration verified and operational
- [ ] Claude Code framework access confirmed and performant
- [ ] Cross-component communication validated and efficient
- [ ] Subagent ecosystem accessibility and functionality confirmed

## Framework Impact

This command provides essential validation capabilities that ensure ongoing installation health and optimal framework performance. It complements the Installation-as-Testing paradigm by providing continuous validation and improvement opportunities for existing installations.

**Key Benefits**:
- **Immediate Health Assessment**: Quick verification of installation status
- **Proactive Issue Detection**: Identifies problems before they impact productivity
- **Performance Optimization**: Ensures optimal framework operation
- **Troubleshooting Support**: Comprehensive diagnostics for issue resolution
- **Continuous Improvement**: Feeds validation insights back into installation system