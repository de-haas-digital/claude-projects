# Distribution Maintenance Architecture

## Overview
Architecture for maintaining synchronized distribution across three repositories with different visibility levels.

---

## 1. MANIFEST-Driven Distribution System

### Central Control: MANIFEST.md Files

Each repository has MANIFEST files that define what gets distributed where:

```
framework/
├── .claude/
│   └── MANIFEST.md          # Defines public distributions
│
builder/
├── .claude/
│   └── MANIFEST.md          # Controls builder distributions
│
projects/
├── .claude/
│   └── MANIFEST.md          # Blocks all distributions (private)
```

### MANIFEST Rule Structure

```yaml
# MANIFEST.md Format
---
domain: framework
visibility: public
distribution:
  push:
    - pattern: "framework-*"
      targets: ["builder", "projects"]
      mode: "symlink"
    - pattern: "installation-system/*"
      targets: ["projects"]
      mode: "copy"
  pull:
    - source: "builder"
      pattern: "framework-*"
      mode: "accept"
  block:
    - pattern: "*-secret*"
    - pattern: "**/00-sprints/**"
    - pattern: "**/00-pm/**"
---
```

---

## 2. Distribution Engine Architecture

### Core Components

```bash
builder/.claude/scripts/
├── builder-distribution-engine.sh      # Main orchestrator
├── builder-manifest-processor.sh       # Parses MANIFEST rules
├── builder-asset-validator.sh         # Validates before distribution
├── builder-sync-controller.sh         # Manages sync operations
└── builder-compliance-checker.sh      # Ensures security rules
```

### Distribution Flow

```mermaid
graph TD
    A[Asset Change Detected] --> B{Check MANIFEST}
    B -->|Allowed| C[Validate Asset]
    C -->|Clean| D[Determine Targets]
    C -->|Contains Secrets| X[Block Distribution]
    D --> E[Execute Distribution]
    E --> F[Update Registry]
    F --> G[Trigger Validation]
    G -->|Success| H[Log Success]
    G -->|Failure| I[Rollback]
```

---

## 3. Automated Sync Workflows

### GitHub Actions Workflows

#### Framework Repository (.github/workflows/distribute.yml)
```yaml
name: Distribute Framework Assets
on:
  push:
    paths:
      - '.claude/**'
      - 'domains/**'

jobs:
  distribute:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: Validate MANIFEST
        run: .claude/scripts/framework-validate-manifest.sh

      - name: Check for Secrets
        run: .claude/scripts/framework-scan-secrets.sh

      - name: Sync to Builder
        if: success()
        run: |
          git remote add builder https://github.com/org/builder.git
          .claude/scripts/framework-sync-to-builder.sh

      - name: Create Distribution Log
        run: .claude/scripts/framework-log-distribution.sh
```

#### Builder Repository (Private Sync)
```yaml
name: Builder Distribution
on:
  push:
    branches: [main]
  workflow_dispatch:

jobs:
  distribute:
    runs-on: self-hosted  # Private runner
    steps:
      - name: Process MANIFESTs
        run: .claude/scripts/builder-process-manifests.sh

      - name: Distribute to Framework
        run: .claude/scripts/builder-push-public.sh

      - name: Update Projects (Private)
        run: .claude/scripts/builder-update-projects.sh
```

---

## 4. Distribution Registry

### Registry Structure
```json
{
  "version": "1.0.0",
  "last_sync": "2025-09-19T10:00:00Z",
  "distributions": [
    {
      "asset": "framework-validate-structure.sh",
      "source": "framework/.claude/hooks/",
      "targets": [
        {
          "repo": "builder",
          "path": ".claude/hooks/",
          "mode": "symlink",
          "hash": "abc123...",
          "synced": "2025-09-19T10:00:00Z"
        },
        {
          "repo": "projects",
          "path": "domains/*/",
          "mode": "copy",
          "hash": "abc123...",
          "synced": "2025-09-19T10:00:00Z"
        }
      ]
    }
  ],
  "blocked": [
    {
      "asset": "00-sprints/sprint-38/*",
      "reason": "Contains client data",
      "blocked_at": "2025-09-19T09:00:00Z"
    }
  ]
}
```

---

## 5. Validation & Compliance

### Pre-Distribution Checks

```bash
#!/bin/bash
# builder-compliance-checker.sh

check_asset() {
    local file=$1

    # Check 1: No client names
    if grep -E "(KUKA|CLIENT_NAME)" "$file"; then
        echo "BLOCKED: Contains client information"
        return 1
    fi

    # Check 2: No secrets
    if grep -E "(api_key|secret|token|password)" "$file"; then
        echo "BLOCKED: Contains secrets"
        return 1
    fi

    # Check 3: No private paths
    if grep -E "(00-sprints|00-pm|99-research)" "$file"; then
        echo "BLOCKED: Contains private project paths"
        return 1
    fi

    # Check 4: Validate naming convention
    if [[ ! "$file" =~ ^(framework|builder|[a-z-]+)- ]]; then
        echo "WARNING: Does not follow naming convention"
    fi

    return 0
}
```

### Post-Distribution Validation

```bash
# Validation hooks triggered after distribution
.claude/hooks/
├── post-distribution-validate-framework.sh
├── post-distribution-validate-builder.sh
└── post-distribution-check-integrity.sh
```

---

## 6. Manual Override System

### Override Workflow
When automatic distribution needs manual intervention:

```bash
# builder-override-distribution.sh
./builder-override-distribution.sh \
    --source="projects/deep-research/.claude/agents/research-executor.md" \
    --target="framework/domains/deep-research/.claude/agents/" \
    --sanitize=true \
    --reason="Approved for public release after sanitization"
```

### Override Approval Chain
1. Developer requests override
2. Script sanitizes content
3. Creates PR for review
4. Requires 2 approvals
5. Logs override in registry

---

## 7. Monitoring & Alerts

### Distribution Dashboard
```
┌─────────────────────────────────────────┐
│       Distribution Status Dashboard      │
├─────────────────────────────────────────┤
│ Last Sync: 2025-09-19 10:00:00         │
│                                         │
│ Framework → Builder: ✅ 45 assets       │
│ Framework → Projects: ⚠️  2 pending     │
│ Builder → Framework: ✅ 12 assets       │
│                                         │
│ Blocked Today: 3                       │
│ Manual Reviews: 1 pending              │
│                                         │
│ Compliance Score: 98%                  │
└─────────────────────────────────────────┘
```

### Alert Triggers
- Distribution failure
- Compliance violation
- Manual review required
- Registry desync detected
- Unauthorized distribution attempt

---

## 8. Rollback Mechanism

### Automatic Rollback
```bash
# On distribution failure
rollback_distribution() {
    local registry_snapshot=$1

    # Restore previous registry state
    cp "$registry_snapshot" .claude/registry.json

    # Revert file changes
    git revert --no-commit HEAD

    # Alert team
    send_alert "Distribution rolled back: $REASON"
}
```

### Manual Rollback
```bash
# For emergency situations
./builder-emergency-rollback.sh --timestamp="2025-09-19T09:00:00Z"
```

---

## 9. Security Layers

### Layer 1: MANIFEST Rules
- Define what can be distributed
- Block patterns for sensitive content

### Layer 2: Pre-Distribution Validation
- Scan for secrets
- Check for client data
- Validate naming conventions

### Layer 3: Git Hooks
- Pre-commit checks
- Pre-push validation

### Layer 4: CI/CD Gates
- Automated testing
- Compliance scanning

### Layer 5: Manual Review
- Required for overrides
- Two-person approval

---

## 10. Maintenance Commands

### Daily Operations
```bash
# Check distribution health
./builder-health-check.sh

# Sync all repositories
./builder-sync-all.sh --mode=safe

# Validate all MANIFESTs
./builder-validate-manifests.sh --recursive

# Generate distribution report
./builder-report-generate.sh --format=markdown
```

### Weekly Tasks
```bash
# Clean orphaned distributions
./builder-cleanup-orphans.sh

# Audit compliance
./builder-audit-compliance.sh --deep

# Update distribution metrics
./builder-metrics-update.sh
```

---

## Summary

This architecture ensures:
1. **Automated distribution** based on MANIFEST rules
2. **Security compliance** through multiple validation layers
3. **Visibility** through monitoring and dashboards
4. **Reliability** through validation and rollback mechanisms
5. **Flexibility** through manual override system
6. **Maintainability** through clear commands and workflows

The system is self-healing, self-documenting, and designed to prevent accidental exposure of private assets while maintaining smooth distribution of public components.