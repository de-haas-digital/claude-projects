# Commands API Reference: Installation System

## Overview

The Installation System provides three primary commands that implement the Installation-as-Testing paradigm, enabling both interactive and automated installation experiences while maintaining comprehensive validation and continuous improvement capabilities.

## Command Architecture

All installation system commands follow the framework pattern:

```yaml
---
name: "command-name"
description: "Command functionality description"
category: "installation"
domain: "installation-testing"
output_style: "installation-system"  # Optional
requires_approval: false
automation_compatible: true         # For headless commands
---
```

## Command Reference

### /install-framework

**Purpose**: Interactive installation command that activates the installation-system output-style and provides guided installation experience with real-time validation.

#### Syntax

```bash
/install-framework [options]

Options:
  --repo <repository>       Target repository: framework, builder, projects, all
  --path <directory>        Installation target directory
  --config <file>          Custom configuration file
  --scenario <type>        Focus scenario: obsidian, mcp, development
  --skip-validation        Skip environment validation (not recommended)
  --verbose                Detailed output during installation
  --dry-run                Validate setup without installing
```

#### Usage Examples

**Basic Interactive Installation**:
```bash
# Full guided installation experience
/install-framework

# Framework only with guided experience
/install-framework --repo framework

# Complete installation with builder tools and examples
/install-framework --repo all --verbose
```

**Scenario-Focused Installation**:
```bash
# Focus on Obsidian Terminal integration
/install-framework --scenario obsidian

# Development environment setup
/install-framework --scenario development --repo all

# MCP servers focus installation
/install-framework --scenario mcp --repo framework
```

**Custom Configuration**:
```bash
# Use custom installation configuration
/install-framework --config my-custom-config.json

# Install to specific directory with custom config
/install-framework --path ~/my-claude-projects --config enterprise.json
```

**Validation and Testing**:
```bash
# Dry run to test installation plan
/install-framework --dry-run --verbose

# Skip initial environment validation (advanced users)
/install-framework --skip-validation --repo framework
```

#### Process Flow

1. **Automatic Output-Style Activation**: Activates installation-system output-style
2. **Environment Analysis**: Uses environment-checker for system validation
3. **Interactive Planning**: Guides user through installation scope selection
4. **Guided Installation**: Step-by-step installation with real-time validation
5. **Gap Detection**: Uses gap-detector for issue identification and resolution
6. **Comprehensive Validation**: Uses installation-validator for final verification

#### Output Format

**Interactive Progress Display**:
```
🔄 Installing claude-projects Framework...

Step 1/8: Environment Validation
   ✅ Operating System: macOS 14.6.0 compatible
   ✅ Claude Code: v2.0.1 accessible
   ✅ Git: v2.39.0 configured
   ✅ Node.js: Available via npx
   ✅ Prerequisites: All requirements met

Step 2/8: Repository Setup
   Creating directory structure...
   ✅ /Users/user/claude-projects created
   ✅ .claude/ subdirectories created
   ✅ Directory permissions validated

...

✅ Installation Complete!
   Type: Framework + Builder Tools
   Location: /Users/user/claude-projects
   Duration: 4 minutes 23 seconds
   Next steps: Run /help to see available commands
```

#### Error Handling

**Environment Issues**:
```
⚠️  Environment Issue Detected: Git Not Configured

Problem: Git user.name and user.email not set
Impact: Repository operations will fail
Solution: Configure Git with your details

Would you like me to guide you through Git setup? (y/n): y

Please enter your name: John Developer
Please enter your email: john@example.com

✅ Git configured successfully! Continuing installation...
```

**Gap Detection**:
```
🤔 Installation Gap Detected

Issue: Obsidian Terminal plugin setup unclear
Analysis: Instructions need improvement for macOS users
Resolution: Providing enhanced guidance and automation

🔧 Applying automatic resolution...
   ✅ Plugin files downloaded and installed
   ✅ Configuration generated for your system
   ✅ Integration tested and verified

Gap resolved! This improvement will benefit future users.
```

### /validate-installation

**Purpose**: Post-installation validation command for health checking, integration verification, and performance assessment.

#### Syntax

```bash
/validate-installation [options]

Options:
  --level <type>           Validation level: essential, comprehensive, production
  --environment <env>      Target environment: development, staging, production
  --report                 Generate detailed validation report
  --quick                  Fast essential checks only
  --performance            Include performance baseline testing
  --integration            Focus on integration point testing
  --output-format <fmt>    Output format: text, json, xml, junit
  --continuous             Set up continuous monitoring
  --fix-issues            Attempt automatic issue resolution
```

#### Usage Examples

**Basic Validation**:
```bash
# Quick health check
/validate-installation --quick

# Comprehensive validation with report
/validate-installation --comprehensive --report

# Production-level validation
/validate-installation --level production
```

**Focused Validation**:
```bash
# Integration testing focus
/validate-installation --integration --performance

# Environment-specific validation
/validate-installation --environment staging --level comprehensive

# Performance baseline establishment
/validate-installation --performance --output-format json
```

**Automated Integration**:
```bash
# CI/CD compatible output
/validate-installation --level essential --output-format junit

# JSON output for processing
/validate-installation --comprehensive --output-format json --report

# Continuous monitoring setup
/validate-installation --continuous --environment production
```

**Issue Resolution**:
```bash
# Attempt to fix detected issues
/validate-installation --fix-issues --level comprehensive

# Validate with automatic remediation
/validate-installation --quick --fix-issues --report
```

#### Validation Categories

**Essential Validation** (--level essential, --quick):
```
Framework Structure:
✅ Directory structure complete
✅ Core components accessible
✅ Basic configuration valid

Integration Health:
✅ Claude Code framework access
✅ MCP servers responding
✅ Core commands functional

Performance:
✅ Startup time < 2 seconds
✅ Memory usage < 100MB
✅ Command response < 1 second
```

**Comprehensive Validation** (--level comprehensive):
```
Framework Validation:
✅ All components deployed correctly
✅ Configuration files valid
✅ Permissions and access rights
✅ Version compatibility

Integration Testing:
✅ MCP server functionality
✅ Obsidian Terminal plugin
✅ Cross-component communication
✅ API endpoint accessibility

Performance Analysis:
✅ Detailed performance metrics
✅ Resource utilization patterns
✅ Response time analysis
✅ Memory leak detection

Security Validation:
✅ Configuration security
✅ Access control validation
✅ Dependency vulnerability scan
✅ Network security assessment
```

**Production Validation** (--level production):
```
Production Readiness:
✅ High availability configuration
✅ Load balancing capabilities
✅ Failover mechanisms
✅ Backup and recovery

Monitoring Integration:
✅ Metrics collection active
✅ Alerting configured
✅ Performance dashboards
✅ Log aggregation setup

Compliance Validation:
✅ Security compliance met
✅ Performance SLAs achieved
✅ Operational requirements
✅ Documentation complete
```

#### Output Formats

**Text Format** (default):
```
Installation Validation Report
==============================
Timestamp: 2024-01-15 10:30:45 UTC
Environment: development
Validation Level: comprehensive

Framework Structure: PASS ✅
  - Directory structure: Complete
  - Component deployment: All components present
  - Configuration validity: Valid
  - Permissions: Correct

Integration Testing: PASS ✅
  - MCP servers: 2/2 responding
  - Obsidian Terminal: Connected
  - Commands: 15/15 functional

Performance Metrics:
  - Startup time: 0.85 seconds
  - Memory usage: 73 MB
  - Command response: 0.42 seconds

Overall Status: HEALTHY ✅
Recommendations: None
```

**JSON Format** (--output-format json):
```json
{
  "validation_result": {
    "timestamp": "2024-01-15T10:30:45Z",
    "environment": "development",
    "level": "comprehensive",
    "overall_status": "healthy",
    "categories": {
      "framework_structure": {
        "status": "pass",
        "checks": {
          "directory_structure": "complete",
          "component_deployment": "all_present",
          "configuration_validity": "valid",
          "permissions": "correct"
        }
      },
      "integration_testing": {
        "status": "pass",
        "checks": {
          "mcp_servers": {
            "responding": 2,
            "total": 2,
            "details": ["sequential-thinking", "web-search"]
          },
          "obsidian_terminal": "connected",
          "commands_functional": {
            "working": 15,
            "total": 15
          }
        }
      },
      "performance_metrics": {
        "startup_time_seconds": 0.85,
        "memory_usage_mb": 73,
        "command_response_seconds": 0.42
      }
    },
    "recommendations": [],
    "next_validation": "2024-01-16T10:30:45Z"
  }
}
```

### /install-headless

**Purpose**: Automated installation command for CI/CD pipelines, batch installations, and enterprise deployment workflows.

#### Syntax

```bash
/install-headless [options]

Options:
  --config <file>           Installation configuration file
  --environment <env>       Target environment: development, staging, production
  --output-format <fmt>     Output format: json, xml, yaml (default: json)
  --parallel               Enable parallel execution
  --timeout <seconds>       Installation timeout (default: 300)
  --target <directory>      Installation target directory
  --retry <attempts>        Number of retry attempts (default: 2)
  --dry-run                 Validate configuration without installing
  --validate-only          Run validation on existing installation
  --verbose                 Detailed logging output
  --quiet                  Minimal output (errors only)
  --rollback-on-failure    Enable automatic rollback on failure
  --monitoring-webhook      Webhook URL for monitoring integration
```

#### Usage Examples

**Basic Headless Installation**:
```bash
# Simple automated installation
/install-headless

# Installation with custom configuration
/install-headless --config ci-config.json

# Parallel execution for faster deployment
/install-headless --config full-stack.json --parallel
```

**Environment-Specific Deployment**:
```bash
# Development environment setup
/install-headless --environment development --config dev-config.json

# Production deployment with monitoring
/install-headless --environment production --monitoring-webhook https://monitoring.example.com/webhook

# Staging with custom timeout
/install-headless --environment staging --timeout 450 --retry 3
```

**CI/CD Integration**:
```bash
# CI-friendly output format
/install-headless --config ci.json --output-format xml --quiet

# Deployment with rollback capability
/install-headless --config prod.json --rollback-on-failure --monitoring-webhook $WEBHOOK_URL

# Validation-only mode for testing
/install-headless --validate-only --config test.json --verbose
```

**Testing and Validation**:
```bash
# Dry run testing
/install-headless --config new-config.json --dry-run --verbose

# Configuration validation
/install-headless --config prod.json --dry-run --output-format json
```

#### Configuration File Format

**Basic Configuration**:
```json
{
  "installation_config": {
    "name": "headless-basic",
    "description": "Basic headless installation configuration",
    "version": "1.0",
    "components": {
      "framework": true,
      "builder_tools": false,
      "example_projects": false,
      "obsidian_integration": false
    },
    "environment": {
      "target_directory": "/opt/claude-projects",
      "create_symlinks": false,
      "update_path": false,
      "user_permissions": "automatic"
    },
    "mcp_servers": {
      "sequential_thinking": true,
      "web_search": true,
      "claude_api": false
    },
    "validation": {
      "level": "essential",
      "performance_baseline": true,
      "integration_tests": true,
      "failure_mode": "fail_fast"
    },
    "reporting": {
      "output_format": "json",
      "include_metrics": true,
      "save_logs": true,
      "log_level": "info"
    },
    "automation": {
      "parallel_execution": true,
      "timeout_seconds": 300,
      "retry_attempts": 2,
      "rollback_on_failure": true
    }
  }
}
```

**Advanced Configuration**:
```json
{
  "installation_config": {
    "name": "enterprise-production",
    "description": "Enterprise production deployment configuration",
    "version": "1.2",
    "components": {
      "framework": true,
      "builder_tools": true,
      "example_projects": false,
      "obsidian_integration": false,
      "custom_components": [
        "enterprise-security-plugin",
        "monitoring-integration"
      ]
    },
    "environment": {
      "target_directory": "/opt/claude-projects",
      "backup_existing": true,
      "create_service": true,
      "systemd_integration": true,
      "user_permissions": "restricted",
      "security_hardening": true
    },
    "mcp_servers": {
      "sequential_thinking": true,
      "web_search": true,
      "claude_api": true,
      "enterprise_connectors": true
    },
    "validation": {
      "level": "production",
      "performance_baseline": true,
      "integration_tests": true,
      "security_validation": true,
      "compliance_checks": true,
      "failure_mode": "graceful_degradation"
    },
    "monitoring": {
      "enable_metrics": true,
      "metrics_endpoint": "https://metrics.example.com",
      "alerting": {
        "webhook_url": "https://alerts.example.com/webhook",
        "failure_threshold": 3,
        "performance_degradation": 0.2
      },
      "dashboards": {
        "grafana_integration": true,
        "custom_dashboards": ["installation-metrics", "performance-overview"]
      }
    },
    "automation": {
      "parallel_execution": true,
      "timeout_seconds": 600,
      "retry_attempts": 3,
      "rollback_on_failure": true,
      "health_check_interval": 30,
      "deployment_strategy": "blue_green"
    }
  }
}
```

#### Output Format Examples

**JSON Output** (default):
```json
{
  "installation_result": {
    "status": "success",
    "timestamp": "2024-01-15T10:30:45Z",
    "duration_seconds": 247,
    "configuration": {
      "name": "enterprise-production",
      "components_installed": ["framework", "builder_tools", "mcp_servers"],
      "environment": "production"
    },
    "validation_results": {
      "framework_structure": "pass",
      "mcp_servers": "pass",
      "integration_tests": "pass",
      "performance_baseline": {
        "startup_time_ms": 920,
        "memory_usage_mb": 85,
        "command_response_ms": 380
      },
      "security_validation": "pass"
    },
    "metrics": {
      "download_time_seconds": 45,
      "installation_time_seconds": 156,
      "validation_time_seconds": 46,
      "total_size_mb": 234,
      "parallel_efficiency": 0.73
    },
    "environment_info": {
      "os": "ubuntu-22.04",
      "architecture": "x86_64",
      "claude_version": "2.0.1",
      "installation_path": "/opt/claude-projects"
    },
    "warnings": [],
    "recommendations": [
      "Consider enabling automatic updates",
      "Monitor performance metrics regularly"
    ],
    "next_steps": [
      "Framework ready for production use",
      "Run /validate-installation --level production for ongoing health checks",
      "Access monitoring dashboard at https://monitoring.example.com/claude-projects"
    ]
  }
}
```

**XML Output** (--output-format xml):
```xml
<?xml version="1.0" encoding="UTF-8"?>
<installation_result status="success" timestamp="2024-01-15T10:30:45Z">
  <summary>
    <duration_seconds>247</duration_seconds>
    <configuration>enterprise-production</configuration>
  </summary>

  <validation_results>
    <test name="framework_structure" result="pass"/>
    <test name="mcp_servers" result="pass"/>
    <test name="integration_tests" result="pass"/>
    <test name="security_validation" result="pass"/>
  </validation_results>

  <performance_baseline>
    <startup_time_ms>920</startup_time_ms>
    <memory_usage_mb>85</memory_usage_mb>
    <command_response_ms>380</command_response_ms>
  </performance_baseline>

  <metrics>
    <download_time_seconds>45</download_time_seconds>
    <installation_time_seconds>156</installation_time_seconds>
    <validation_time_seconds>46</validation_time_seconds>
    <parallel_efficiency>0.73</parallel_efficiency>
  </metrics>
</installation_result>
```

#### Error Handling

**Configuration Errors**:
```json
{
  "installation_result": {
    "status": "failed",
    "timestamp": "2024-01-15T10:30:45Z",
    "error": {
      "type": "configuration_error",
      "code": "INVALID_CONFIG",
      "message": "Invalid configuration: missing required field 'components'",
      "details": {
        "file": "invalid-config.json",
        "line": 5,
        "field": "components"
      },
      "resolution": "Add required 'components' section to configuration file"
    }
  }
}
```

**Environment Errors**:
```json
{
  "installation_result": {
    "status": "failed",
    "timestamp": "2024-01-15T10:30:45Z",
    "error": {
      "type": "environment_error",
      "code": "INSUFFICIENT_PERMISSIONS",
      "message": "Cannot write to target directory: /opt/claude-projects",
      "details": {
        "directory": "/opt/claude-projects",
        "required_permissions": "rwx",
        "current_permissions": "r-x"
      },
      "resolution": "Run with appropriate permissions or change target directory"
    },
    "rollback": {
      "performed": true,
      "status": "success",
      "restored_state": "pre_installation"
    }
  }
}
```

## Integration with Subagents

### Environment-Checker Integration

All installation commands integrate with environment-checker for system validation:

```bash
# Automatic integration pattern
Command: /install-framework
├── Activates installation-system output-style
├── Invokes environment-checker for system validation
├── Processes environment assessment results
└── Guides user through any prerequisite resolution
```

### Installation-Orchestrator Integration

Multi-repository coordination through installation-orchestrator:

```bash
# Repository coordination pattern
Command: /install-framework --repo all
├── Invokes installation-orchestrator for dependency planning
├── Coordinates framework + builder + projects installation
├── Manages installation order and conflict resolution
└── Provides unified installation experience
```

### Gap-Detector Integration

Real-time gap detection and resolution:

```bash
# Gap detection pattern
Installation Process
├── Real-time monitoring for user confusion or errors
├── Automatic gap-detector invocation when issues detected
├── Immediate resolution guidance and improvement
└── Integration of improvements into future installations
```

### Installation-Validator Integration

Comprehensive validation and verification:

```bash
# Validation pattern
Command: /validate-installation
├── Invokes installation-validator for systematic verification
├── Executes comprehensive testing workflows
├── Generates detailed validation reports
└── Provides actionable recommendations
```

## Performance Specifications

### Command Performance Requirements

**Interactive Commands**:
- Initial response time: < 2 seconds
- Environment validation: < 30 seconds
- Full installation time: 3-5 minutes (comprehensive)
- User feedback response: < 1 second

**Headless Commands**:
- Configuration validation: < 10 seconds
- Basic installation: < 3 minutes
- Comprehensive installation: < 5 minutes
- Parallel efficiency: > 60% improvement

**Validation Commands**:
- Quick validation: < 30 seconds
- Comprehensive validation: < 2 minutes
- Production validation: < 5 minutes
- Report generation: < 15 seconds

### Resource Requirements

**Memory Usage**:
- Base command overhead: < 50MB
- Installation process peak: < 200MB
- Validation process: < 100MB
- Long-running processes: < 150MB

**Disk Usage**:
- Temporary files during installation: < 500MB
- Log files: < 100MB per installation
- Cache files: < 200MB
- Final installation: 150-400MB (depending on components)

**Network Usage**:
- Component downloads: 50-200MB (depending on configuration)
- Validation requests: < 10MB
- Monitoring integration: < 1MB per hour

## Error Codes and Handling

### Standard Error Codes

**Configuration Errors (100-199)**:
- 101: Invalid configuration file format
- 102: Missing required configuration fields
- 103: Unsupported configuration version
- 104: Configuration validation failed

**Environment Errors (200-299)**:
- 201: Insufficient system permissions
- 202: Missing system dependencies
- 203: Incompatible operating system
- 204: Insufficient disk space

**Installation Errors (300-399)**:
- 301: Component download failed
- 302: Installation timeout exceeded
- 303: Component installation failed
- 304: Dependency resolution failed

**Validation Errors (400-499)**:
- 401: Framework structure validation failed
- 402: Integration testing failed
- 403: Performance validation failed
- 404: Security validation failed

**System Errors (500-599)**:
- 501: Unexpected system error
- 502: Network connectivity issues
- 503: Service unavailable
- 504: Operation timeout

### Error Recovery Patterns

**Automatic Recovery**:
```bash
# Pattern for recoverable errors
Error Detected
├── Attempt automatic resolution
├── If successful: Continue operation
├── If failed: Escalate to user guidance
└── Log resolution for future improvement
```

**User-Guided Recovery**:
```bash
# Pattern for user-resolution-required errors
Error Detected
├── Provide clear error description
├── Offer specific resolution steps
├── Guide user through resolution
├── Validate resolution success
└── Continue operation
```

**Rollback Recovery**:
```bash
# Pattern for critical errors
Critical Error Detected
├── Immediate operation halt
├── Automatic rollback initiation
├── State restoration to pre-operation
├── Detailed error report generation
└── User notification with next steps
```

## Best Practices

### Command Usage

**Interactive Installation**:
1. **Start with /install-framework** for guided experience
2. **Use --dry-run** to validate plans before execution
3. **Leverage scenario flags** for focused installations
4. **Enable verbose mode** for learning and troubleshooting

**Validation and Maintenance**:
1. **Run regular validation** with /validate-installation
2. **Use appropriate validation levels** for different environments
3. **Enable continuous monitoring** for production systems
4. **Generate reports** for compliance and auditing

**Automated Deployment**:
1. **Always validate configurations** with --dry-run first
2. **Use appropriate timeouts** for different environments
3. **Enable rollback capabilities** for production deployments
4. **Integrate with monitoring** for operational visibility

### Configuration Management

**Environment-Specific Configurations**:
1. **Maintain separate configurations** for each environment
2. **Version control all configurations** for change tracking
3. **Validate configurations** before deployment
4. **Document configuration decisions** for team knowledge

**Security Considerations**:
1. **Protect sensitive configuration data** with appropriate access controls
2. **Use environment variables** for secrets and credentials
3. **Enable security validation** in production configurations
4. **Regular security audits** of configurations and installations

The Commands API provides a comprehensive interface for the Installation-as-Testing paradigm, enabling both human-friendly interactive experiences and automation-ready headless operations while maintaining validation, continuous improvement, and enterprise-grade reliability.