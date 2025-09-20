# Tooling Integration: Hook Naming Convention System

## 🎯 **Integration Goals**

Make the universal vs development hook distinction **automatic and transparent** through framework tooling:

1. **Hook Manager**: Understand and enforce naming conventions
2. **Claude Terminal**: Auto-deploy correct hooks on domain switch
3. **Hook Registry**: Centralized distribution management
4. **MANIFEST.md**: Automated distribution rules

---

## 🔧 **1. Hook Manager Integration**

### **Current State:**
Hook manager creates hooks but doesn't enforce naming conventions or distribution patterns.

### **Required Updates:**

#### **A. Hook Classification Logic**
```yaml
# Update hook-manager to ask classification questions:
hook_type:
  - universal (deploy to all domains)
  - development (claude-projects-development only)
  - domain_specific (current domain only)
```

#### **B. Naming Convention Enforcement**
```bash
# Hook manager should enforce naming patterns:
universal-*           # Universal framework operations
{domain}-*           # Domain-specific operations
claude-projects-development-*  # Framework development operations
```

#### **C. Automatic Distribution Registration**
Hook manager should automatically:
- Update `.claude/hooks/MANIFEST.md` with distribution rules
- Register hooks in the central hook registry
- Deploy to appropriate domains based on classification

---

## 🚀 **2. Claude Terminal Integration**

### **Current State:**
Claude terminal handles domain switching but doesn't manage hook distribution.

### **Required Updates:**

#### **A. Hook Distribution on Domain Switch**
```python
def switch_to_domain(domain_name):
    """Enhanced domain switch with automatic hook distribution"""
    # ... existing code ...

    # NEW: Ensure universal hooks are deployed
    ensure_universal_hooks(domain_name)

    # NEW: Clean incorrect hooks (remove dev hooks from non-dev domains)
    clean_incorrect_hooks(domain_name)

    # NEW: Show hook status
    show_hook_status(domain_name)

def ensure_universal_hooks(domain):
    """Ensure all universal hooks are present in domain"""
    hook_registry = load_hook_registry()
    universal_hooks = hook_registry.get('universal', [])

    domain_hooks_dir = f"projects/{domain}/.claude/hooks"

    for hook in universal_hooks:
        hook_path = f"{domain_hooks_dir}/{hook}"
        if not os.path.exists(hook_path):
            # Copy from master registry
            copy_hook_from_registry(hook, domain_hooks_dir)
            print(f"✅ Deployed universal hook: {hook}")

def clean_incorrect_hooks(domain):
    """Remove hooks that shouldn't be in this domain"""
    if domain == "claude-projects-development":
        return  # Dev domain can have everything

    hook_registry = load_hook_registry()
    dev_only_hooks = hook_registry.get('claude-projects-development', [])

    domain_hooks_dir = f"projects/{domain}/.claude/hooks"

    for hook in dev_only_hooks:
        hook_path = f"{domain_hooks_dir}/{hook}"
        if os.path.exists(hook_path):
            os.remove(hook_path)
            print(f"🧹 Removed dev-only hook: {hook}")
```

#### **B. Hook Status Display**
```python
def show_hook_status(domain):
    """Show hook status when switching domains"""
    hook_registry = load_hook_registry()
    domain_hooks = get_domain_hooks(domain)

    universal_count = len([h for h in domain_hooks if h.startswith('universal-')])
    domain_specific_count = len([h for h in domain_hooks if h.startswith(f'{domain}-')])

    print(f"\n🪝 Hook Status for {domain}:")
    print(f"   Universal hooks: {universal_count}")
    print(f"   Domain-specific hooks: {domain_specific_count}")

    if domain == "claude-projects-development":
        dev_count = len([h for h in domain_hooks if h.startswith('claude-projects-development-')])
        print(f"   Development hooks: {dev_count}")
```

---

## 📋 **3. Hook Registry System**

### **Create Central Hook Registry**

#### **A. Registry Structure**
```json
// .claude/hooks/registry.json
{
  "version": "1.0",
  "updated": "2025-09-16T17:40:00Z",
  "naming_convention": {
    "universal": "universal-*",
    "domain_specific": "{domain}-*",
    "development": "claude-projects-development-*"
  },
  "hooks": {
    "universal": [
      {
        "name": "universal-trigger-validation.sh",
        "purpose": "Framework component validation trigger",
        "classification": "universal",
        "deploy_to": ["*"],
        "source": "claude-projects-development/.claude/hooks/universal-trigger-validation.sh"
      },
      {
        "name": "universal-validate-structure.sh",
        "purpose": "Project structure validation",
        "classification": "universal",
        "deploy_to": ["*"],
        "source": "claude-projects-development/.claude/hooks/universal-validate-structure.sh"
      },
      {
        "name": "universal-check-boundary.sh",
        "purpose": "Domain boundary detection and switching intelligence",
        "classification": "universal",
        "deploy_to": ["*"],
        "source": "claude-projects-development/.claude/hooks/universal-check-boundary.sh"
      },
      {
        "name": "universal-check-quality.sh",
        "purpose": "Quality assurance operations",
        "classification": "universal",
        "deploy_to": ["*"],
        "source": "claude-projects-development/.claude/hooks/universal-check-quality.sh"
      }
    ],
    "claude-projects-development": [
      {
        "name": "claude-projects-development-sprint-closedown.sh",
        "purpose": "Sprint ceremony closedown automation",
        "classification": "development",
        "deploy_to": ["claude-projects-development"],
        "source": "claude-projects-development/.claude/hooks/claude-projects-development-sprint-closedown.sh"
      }
      // ... other 8 development hooks
    ]
  },
  "statistics": {
    "total_hooks": 13,
    "universal_hooks": 4,
    "development_hooks": 9,
    "domain_specific_hooks": 0
  }
}
```

#### **B. Registry Management Commands**
```bash
# New hook management commands
/register-hook --type=universal --name=universal-new-validation.sh
/list-hooks --domain=lean-canvas
/sync-hooks --domain=all
/validate-hook-distribution
```

---

## 📝 **4. MANIFEST.md Integration**

### **Automated Distribution Rules**

#### **Update .claude/hooks/MANIFEST.md**
```yaml
# Universal Framework Hooks
universal-*:
  classification: universal
  distribution: public
  domains: ["*"]
  purpose: "Core framework operations required by all domains"
  source: "claude-projects-development/.claude/hooks/"
  auto_deploy: true

# Development Framework Hooks
claude-projects-development-*:
  classification: development
  distribution: private
  domains: ["claude-projects-development"]
  purpose: "Framework development workflow operations"
  source: "claude-projects-development/.claude/hooks/"
  auto_deploy: false

# Domain-Specific Hooks
{domain}-*:
  classification: domain_specific
  distribution: domain_only
  domains: ["{domain}"]
  purpose: "Domain-specific operations"
  auto_deploy: true
```

---

## 🔄 **5. Integration Workflow**

### **Hook Creation Process (Hook Manager)**
```mermaid
graph TD
    A[Create Hook] --> B[Classification Prompt]
    B --> C{Hook Type?}
    C -->|Universal| D[Name: universal-*]
    C -->|Development| E[Name: claude-projects-development-*]
    C -->|Domain| F[Name: {domain}-*]
    D --> G[Register in Registry]
    E --> G
    F --> G
    G --> H[Update MANIFEST.md]
    H --> I[Deploy to Target Domains]
    I --> J[Hook Created & Distributed]
```

### **Domain Switching Process (Claude Terminal)**
```mermaid
graph TD
    A[Switch Domain] --> B[Load Hook Registry]
    B --> C[Check Universal Hooks]
    C --> D{All Universal Present?}
    D -->|No| E[Deploy Missing Universal]
    D -->|Yes| F[Check Incorrect Hooks]
    E --> F
    F --> G{Development Hooks in Non-Dev?}
    G -->|Yes| H[Remove Dev Hooks]
    G -->|No| I[Show Hook Status]
    H --> I
    I --> J[Domain Switch Complete]
```

---

## ✅ **Implementation Plan**

### **Phase 1: Hook Manager Updates**
1. **Update hook-manager agent** to ask classification questions
2. **Add naming convention enforcement**
3. **Integrate with hook registry system**

### **Phase 2: Claude Terminal Updates**
1. **Add hook distribution logic** to domain switching
2. **Implement universal hook deployment**
3. **Add hook cleanup for incorrect distributions**

### **Phase 3: Registry & MANIFEST**
1. **Create central hook registry** with current hooks
2. **Update MANIFEST.md** with automated distribution rules
3. **Add hook management commands**

### **Phase 4: Integration Testing**
1. **Test hook creation** with new naming conventions
2. **Test domain switching** with automatic deployment
3. **Validate hook distribution** across all domains

---

## 🎯 **Expected Benefits**

### **For Developers:**
- ✅ **Automatic hook distribution** - no manual copying
- ✅ **Consistent naming** - clear semantic conventions
- ✅ **Clean domains** - no incorrect hooks cluttering domains
- ✅ **Transparent process** - tooling handles complexity

### **For System:**
- ✅ **Maintainable architecture** - centralized hook management
- ✅ **Automated compliance** - naming conventions enforced
- ✅ **Scalable distribution** - easy to add new domains
- ✅ **Version control** - hook registry tracks all hooks

---

## 🚀 **Ready to Implement**

This creates a **self-managing hook system** where:
1. Hook manager enforces naming and handles distribution
2. Claude terminal ensures correct hooks on domain switch
3. Registry system provides centralized management
4. MANIFEST.md automates distribution rules

**Should we implement this integrated hook management system?**