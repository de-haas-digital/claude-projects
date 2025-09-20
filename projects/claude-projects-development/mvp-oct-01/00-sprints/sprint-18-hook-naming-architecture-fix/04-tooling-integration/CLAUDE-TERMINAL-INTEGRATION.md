# Claude Terminal Integration: Sprint 18 Hook Management

## 🎯 **Integration Overview**

Enhance claude-terminal to automatically manage hook distribution based on the Sprint 18 naming convention, eliminating manual hook copying and ensuring consistent domain setup.

---

## 🔧 **Required Terminal Enhancements**

### **1. Hook Registry Integration**

#### **A. Registry Loading**
```python
import json
import os
import shutil
from pathlib import Path

def load_hook_registry():
    """Load the central hook registry"""
    registry_path = Path.home() / "GitHub/claude-projects/.claude/hooks/registry.json"

    if not registry_path.exists():
        print("⚠️ Hook registry not found. Run: /sync-hooks to initialize")
        return {}

    try:
        with open(registry_path, 'r') as f:
            return json.load(f)
    except Exception as e:
        print(f"❌ Failed to load hook registry: {e}")
        return {}

def get_hooks_for_domain(domain):
    """Get all hooks that should exist in a domain"""
    registry = load_hook_registry()
    hooks_needed = []

    # Universal hooks (ALL domains need these)
    universal_hooks = registry.get('hooks', {}).get('universal', [])
    hooks_needed.extend([h['name'] for h in universal_hooks])

    # Development hooks (only claude-projects-development)
    if domain == "claude-projects-development":
        dev_hooks = registry.get('hooks', {}).get('claude-projects-development', [])
        hooks_needed.extend([h['name'] for h in dev_hooks])

    # Domain-specific hooks
    domain_hooks = registry.get('hooks', {}).get('domain_specific', {}).get(domain, [])
    hooks_needed.extend([h['name'] for h in domain_hooks])

    return hooks_needed
```

#### **B. Hook Distribution Functions**
```python
def ensure_universal_hooks(domain):
    """Ensure all universal hooks are present in domain"""
    registry = load_hook_registry()
    universal_hooks = registry.get('hooks', {}).get('universal', [])

    domain_hooks_dir = Path(f"projects/{domain}/.claude/hooks")
    domain_hooks_dir.mkdir(parents=True, exist_ok=True)

    deployed_count = 0
    for hook_info in universal_hooks:
        hook_name = hook_info['name']
        hook_path = domain_hooks_dir / hook_name

        if not hook_path.exists():
            # Copy from source
            source_path = Path(hook_info['source'])
            if source_path.exists():
                shutil.copy2(source_path, hook_path)
                hook_path.chmod(0o755)  # Make executable
                print(f"✅ Deployed universal hook: {hook_name}")
                deployed_count += 1
            else:
                print(f"⚠️ Source not found for: {hook_name}")

    if deployed_count > 0:
        print(f"📦 Deployed {deployed_count} universal hooks to {domain}")

def clean_incorrect_hooks(domain):
    """Remove hooks that shouldn't be in this domain"""
    if domain == "claude-projects-development":
        return  # Dev domain can have everything

    registry = load_hook_registry()
    dev_hooks = registry.get('hooks', {}).get('claude-projects-development', [])

    domain_hooks_dir = Path(f"projects/{domain}/.claude/hooks")
    if not domain_hooks_dir.exists():
        return

    removed_count = 0
    for hook_info in dev_hooks:
        hook_name = hook_info['name']
        # Also check for legacy names
        legacy_name = hook_info.get('legacy_name')

        for name_to_check in [hook_name, legacy_name]:
            if name_to_check:
                hook_path = domain_hooks_dir / name_to_check
                if hook_path.exists():
                    hook_path.unlink()
                    print(f"🧹 Removed dev-only hook: {name_to_check}")
                    removed_count += 1

    if removed_count > 0:
        print(f"🧹 Cleaned {removed_count} incorrect hooks from {domain}")

def show_hook_status(domain):
    """Show hook status when switching domains"""
    domain_hooks_dir = Path(f"projects/{domain}/.claude/hooks")

    if not domain_hooks_dir.exists():
        print(f"📭 No hooks directory in {domain}")
        return

    hooks = list(domain_hooks_dir.glob("*.sh"))
    universal_count = len([h for h in hooks if h.name.startswith('universal-')])
    domain_count = len([h for h in hooks if h.name.startswith(f'{domain}-')])
    legacy_count = len([h for h in hooks if h.name.startswith('framework-')])

    print(f"\n🪝 Hook Status for {domain}:")
    print(f"   Universal hooks: {universal_count}")
    print(f"   Domain-specific hooks: {domain_count}")

    if domain == "claude-projects-development":
        dev_count = len([h for h in hooks if h.name.startswith('claude-projects-development-')])
        print(f"   Development hooks: {dev_count}")

    if legacy_count > 0:
        print(f"   ⚠️ Legacy hooks: {legacy_count} (migration recommended)")
```

### **2. Enhanced Domain Switching**

#### **Updated switch_to_domain Function**
```python
def switch_to_domain(domain_name):
    """Enhanced domain switch with automatic hook management"""
    print(f"🔄 Switching to domain: {domain_name}")

    domain_path = f"projects/{domain_name}"
    if not os.path.exists(domain_path):
        print(f"❌ Domain not found: {domain_name}")
        return False

    os.chdir(domain_path)

    # NEW: Automatic hook management
    print("🪝 Managing hooks...")
    ensure_universal_hooks(domain_name)
    clean_incorrect_hooks(domain_name)

    # Legacy dependency support (with deprecation warning)
    if os.path.exists(".claude/DEPENDENCIES.json"):
        print("⚠️ DEPENDENCIES.json detected. Consider migrating to message bus.")
        if not os.path.exists(".claude/DEPENDENCIES.json.deprecated"):
            # Still resolve for compatibility during migration
            resolve_dependencies()

    # Load domain output style
    load_output_style(domain_name)

    # Show final status
    show_hook_status(domain_name)

    print(f"✅ Switched to {domain_name}")
    return True
```

### **3. New Hook Management Commands**

#### **Hook Synchronization Command**
```python
def handle_sync_hooks(args):
    """Synchronize hooks across all domains"""
    if len(args) > 1 and args[1] == "--domain":
        # Sync specific domain
        domain = args[2] if len(args) > 2 else get_current_domain()
        sync_domain_hooks(domain)
    else:
        # Sync all domains
        sync_all_domains()

def sync_domain_hooks(domain):
    """Sync hooks for a specific domain"""
    print(f"🔄 Syncing hooks for {domain}...")
    ensure_universal_hooks(domain)
    clean_incorrect_hooks(domain)
    show_hook_status(domain)
    print(f"✅ {domain} hooks synchronized")

def sync_all_domains():
    """Sync hooks for all domains"""
    domains = get_all_domains()

    for domain in domains:
        print(f"\n📂 Processing {domain}...")
        sync_domain_hooks(domain)

    print(f"\n✅ Synchronized hooks for {len(domains)} domains")
```

#### **Hook Status Command**
```python
def handle_hook_status(args):
    """Show comprehensive hook status"""
    registry = load_hook_registry()

    if len(args) > 1 and args[1] == "--registry":
        show_registry_status(registry)
    else:
        show_domain_hook_status()

def show_registry_status(registry):
    """Show hook registry statistics"""
    stats = registry.get('statistics', {})

    print("📊 Hook Registry Status:")
    print(f"   Total hooks: {stats.get('total_hooks', 0)}")
    print(f"   Universal hooks: {stats.get('universal_hooks', 0)}")
    print(f"   Development hooks: {stats.get('development_hooks', 0)}")
    print(f"   Domain-specific hooks: {stats.get('domain_specific_hooks', 0)}")
    print(f"   Legacy hooks remaining: {stats.get('legacy_hooks_remaining', 0)}")
    print(f"   Migration completion: {stats.get('migration_completion', '0%')}")

def show_domain_hook_status():
    """Show hook status for all domains"""
    domains = get_all_domains()

    print("📊 Domain Hook Status:")
    print("=" * 50)

    for domain in domains:
        hooks_needed = get_hooks_for_domain(domain)
        hooks_present = get_present_hooks(domain)

        universal_needed = len([h for h in hooks_needed if h.startswith('universal-')])
        universal_present = len([h for h in hooks_present if h.startswith('universal-')])

        print(f"\n📂 {domain}:")
        print(f"   Universal hooks: {universal_present}/{universal_needed}")

        if domain == "claude-projects-development":
            dev_needed = len([h for h in hooks_needed if h.startswith('claude-projects-development-')])
            dev_present = len([h for h in hooks_present if h.startswith('claude-projects-development-')])
            print(f"   Development hooks: {dev_present}/{dev_needed}")

        legacy_present = len([h for h in hooks_present if h.startswith('framework-')])
        if legacy_present > 0:
            print(f"   ⚠️ Legacy hooks: {legacy_present}")
```

### **4. Migration Support**

#### **Legacy Hook Migration**
```python
def handle_migrate_hooks(args):
    """Migrate legacy framework-* hooks to new naming convention"""
    domain = args[1] if len(args) > 1 else get_current_domain()

    print(f"🔄 Migrating legacy hooks in {domain}...")

    registry = load_hook_registry()
    universal_hooks = registry.get('hooks', {}).get('universal', [])
    dev_hooks = registry.get('hooks', {}).get('claude-projects-development', [])

    domain_hooks_dir = Path(f"projects/{domain}/.claude/hooks")

    migrated_count = 0

    # Migrate universal hooks
    for hook_info in universal_hooks:
        legacy_name = hook_info.get('legacy_name')
        new_name = hook_info['name']

        if legacy_name:
            legacy_path = domain_hooks_dir / legacy_name
            new_path = domain_hooks_dir / new_name

            if legacy_path.exists() and not new_path.exists():
                legacy_path.rename(new_path)
                print(f"✅ Migrated: {legacy_name} → {new_name}")
                migrated_count += 1

    # Migrate development hooks (only in dev domain)
    if domain == "claude-projects-development":
        for hook_info in dev_hooks:
            legacy_name = hook_info.get('legacy_name')
            new_name = hook_info['name']

            if legacy_name:
                legacy_path = domain_hooks_dir / legacy_name
                new_path = domain_hooks_dir / new_name

                if legacy_path.exists() and not new_path.exists():
                    legacy_path.rename(new_path)
                    print(f"✅ Migrated: {legacy_name} → {new_name}")
                    migrated_count += 1

    print(f"✅ Migrated {migrated_count} hooks in {domain}")
```

---

## 🎯 **Integration Benefits**

### **For Users:**
1. **Transparent Hook Management**: Hooks automatically distributed on domain switch
2. **No Manual Copying**: Universal hooks deployed automatically
3. **Clean Domains**: Incorrect hooks removed automatically
4. **Migration Support**: Legacy hooks migrated automatically
5. **Status Visibility**: Clear hook status information

### **For System:**
1. **Consistent Distribution**: All domains have correct hooks
2. **Centralized Management**: Single source of truth (registry.json)
3. **Automated Compliance**: Naming conventions enforced
4. **Performance Optimization**: Only necessary hooks per domain
5. **Maintainable Architecture**: Clear separation of concerns

---

## 🚀 **Implementation Status**

✅ **Hook Registry**: Created with Sprint 18 naming convention
✅ **Hook Manager**: Updated to enforce new patterns
✅ **MANIFEST.md**: Updated with distribution rules
✅ **CLAUDE.md**: Documented naming convention
🔄 **Claude Terminal**: Specifications ready for implementation

**Next**: Implement claude-terminal enhancements for automatic hook distribution

This integration makes the Sprint 18 hook naming convention **completely transparent** to users while ensuring system-wide consistency and proper domain isolation.