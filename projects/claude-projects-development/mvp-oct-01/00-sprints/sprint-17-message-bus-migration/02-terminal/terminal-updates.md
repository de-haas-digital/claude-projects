# Claude-Terminal Updates for Message Bus

## Overview

Updates required to claude-terminal to support message bus architecture while maintaining backward compatibility during migration.

## Current Terminal Behavior

### Domain Switching with DEPENDENCIES.json
```python
def switch_to_domain(domain_name):
    """Current implementation with dependency resolution"""
    domain_path = f"projects/{domain_name}"
    os.chdir(domain_path)

    # Load and resolve dependencies
    if os.path.exists(".claude/DEPENDENCIES.json"):
        deps = load_dependencies()
        for dep in deps['dependencies']:
            copy_assets(dep['source'], dep['assets'])

    # Load domain output style
    load_output_style(domain_name)
```

## Required Changes

### 1. Configuration Updates

```python
# config.py - Add message bus configuration
MESSAGE_BUS_PATH = os.path.expanduser("~/GitHub/claude-projects/.message-bus")
MESSAGE_BUS_ENABLED = True  # Feature flag for gradual rollout
DEPENDENCY_DEPRECATED = False  # Will become True in week 3

# Service command aliases
SERVICE_COMMANDS = {
    'request-service': 'request_service',
    'check-request': 'check_request',
    'retrieve-results': 'retrieve_results',
    'list-requests': 'list_requests',
    'monitor-requests': 'start_monitor',
}
```

### 2. Enhanced Domain Switching

```python
def switch_to_domain(domain_name):
    """Enhanced domain switch with message bus awareness"""
    domain_path = f"projects/{domain_name}"
    os.chdir(domain_path)

    # Legacy dependency support (with deprecation warning)
    if os.path.exists(".claude/DEPENDENCIES.json"):
        if DEPENDENCY_DEPRECATED:
            print("⚠️  DEPENDENCIES.json is deprecated. Migrate to message bus.")
        else:
            # Still resolve for compatibility
            resolve_dependencies()

    # NEW: Check for pending service requests
    if MESSAGE_BUS_ENABLED:
        check_pending_requests(domain_name)

    # Load domain output style
    load_output_style(domain_name)

    # NEW: Show service hints
    if MESSAGE_BUS_ENABLED:
        show_service_hints(domain_name)

def check_pending_requests(domain):
    """Check message bus for pending requests for this domain"""
    if not os.path.exists(MESSAGE_BUS_PATH):
        return

    requests_path = os.path.join(MESSAGE_BUS_PATH, "requests")
    pending = []

    for req_file in glob.glob(f"{requests_path}/*.json"):
        if not os.path.exists(req_file.replace('.json', '.lock')):
            with open(req_file) as f:
                req = json.load(f)
                if req.get('service', {}).get('provider') == domain:
                    pending.append(req['id'])

    if pending:
        print(f"\n📬 You have {len(pending)} pending service requests:")
        for req_id in pending[:3]:  # Show first 3
            print(f"  • {req_id}")
        if len(pending) > 3:
            print(f"  • ... and {len(pending)-3} more")
        print("  Run: /list-requests to view all\n")

def show_service_hints(domain):
    """Show available services and commands"""
    registry_path = os.path.join(MESSAGE_BUS_PATH, "registry.json")
    if os.path.exists(registry_path):
        with open(registry_path) as f:
            registry = json.load(f)

        # Show services this domain provides
        if domain in registry.get('services', {}):
            services = registry['services'][domain]
            if services:
                print(f"📡 This domain provides {len(services)} services")
                print(f"   Monitor: /monitor-requests --background")

        # Show consumable services
        consumable = []
        for provider, services in registry.get('services', {}).items():
            if provider != domain:
                consumable.extend(services)

        if consumable:
            print(f"🔌 Can request {len(consumable)} services from other domains")
            print(f"   Discover: /list-services")
```

### 3. Service Command Implementations

```python
def handle_request_service(args):
    """Submit a service request to the message bus"""
    if len(args) < 2:
        print("Usage: /request-service <service-name> --scope='...' [--depth=standard]")
        return

    service_name = args[1]
    params = parse_arguments(args[2:])

    # Generate request ID
    timestamp = datetime.now().strftime("%Y%m%d-%H%M%S")
    req_id = f"req-{timestamp}-{random.randint(1000,9999)}"

    # Create request
    request = {
        "id": req_id,
        "timestamp": datetime.now().isoformat(),
        "requester": {
            "domain": get_current_domain(),
            "working_dir": os.getcwd(),
            "terminal_pid": os.getpid()
        },
        "service": {
            "name": service_name,
            # Provider will be looked up from registry
        },
        "payload": params,
        "status": "pending"
    }

    # Look up provider from registry
    provider = find_service_provider(service_name)
    if not provider:
        print(f"❌ Service '{service_name}' not found")
        print("   Run: /list-services to see available services")
        return

    request["service"]["provider"] = provider

    # Write to message bus
    req_path = os.path.join(MESSAGE_BUS_PATH, "requests", f"{req_id}.json")
    with open(req_path, 'w') as f:
        json.dump(request, f, indent=2)

    print(f"✅ Service request submitted")
    print(f"   Request ID: {req_id}")
    print(f"   Provider: {provider}")
    print(f"   Track with: /check-request {req_id}")

def handle_check_request(args):
    """Check status of a service request"""
    if len(args) < 2:
        print("Usage: /check-request <request-id>")
        return

    req_id = args[1]

    # Check request file
    req_path = os.path.join(MESSAGE_BUS_PATH, "requests", f"{req_id}.json")
    if not os.path.exists(req_path):
        print(f"❌ Request '{req_id}' not found")
        return

    with open(req_path) as f:
        request = json.load(f)

    # Check for lock (claimed)
    lock_path = req_path.replace('.json', '.lock')
    is_claimed = os.path.exists(lock_path)

    # Check for response (completed)
    resp_path = os.path.join(MESSAGE_BUS_PATH, "responses", f"{req_id}.json")
    is_complete = os.path.exists(resp_path)

    # Display status
    if is_complete:
        with open(resp_path) as f:
            response = json.load(f)
        print(f"✅ Request: {req_id}")
        print(f"   Status: COMPLETED")
        print(f"   Results: {response['results']['location']}")
        print(f"   Run: /retrieve-results {req_id}")
    elif is_claimed:
        print(f"🔄 Request: {req_id}")
        print(f"   Status: PROCESSING")
        print(f"   Provider: {request['service']['provider']}")
        print(f"   Started: {get_lock_age(lock_path)}")
    else:
        print(f"⏳ Request: {req_id}")
        print(f"   Status: PENDING")
        print(f"   Service: {request['service']['name']}")
        print(f"   Submitted: {request['timestamp']}")
```

### 4. Background Monitoring

```python
def start_request_monitor():
    """Start background monitoring for service requests"""
    domain = get_current_domain()
    monitor_script = os.path.expanduser("~/.claude/hooks/post-service-request-monitor.sh")

    if not os.path.exists(monitor_script):
        print("❌ Monitor script not found. Install from sprint-15 artifacts.")
        return

    # Start monitor in background
    subprocess.Popen([monitor_script, "--background"],
                     stdout=subprocess.DEVNULL,
                     stderr=subprocess.DEVNULL)

    print(f"📡 Started request monitor for {domain}")
    print("   Monitor will check for new requests every 30 seconds")
    print("   Stop with: kill $(cat /tmp/service-monitor-{domain}.pid)")
```

### 5. Compatibility Layer

```python
def resolve_dependencies():
    """Legacy dependency resolution with deprecation path"""
    deps_file = ".claude/DEPENDENCIES.json"

    if MESSAGE_BUS_ENABLED:
        print("\n⚠️  MIGRATION NOTICE:")
        print("  DEPENDENCIES.json will be deprecated in favor of message bus")
        print("  See: /help migrate-to-services\n")

    # Continue with existing resolution for now
    with open(deps_file) as f:
        deps = json.load(f)

    for dep in deps.get('dependencies', []):
        if MESSAGE_BUS_ENABLED:
            # Check if service available via message bus
            equivalent_service = map_asset_to_service(dep['source'])
            if equivalent_service:
                print(f"  💡 Tip: '{dep['source']}' is available as a service")
                print(f"     Use: /request-service {equivalent_service}")

        # Still copy for compatibility
        copy_assets(dep['source'], dep['assets'])
```

## Testing Plan

### Phase 1: Feature Flag Testing
```python
# Enable for specific domains first
if domain_name in ['lean-canvas', 'deep-research']:
    MESSAGE_BUS_ENABLED = True
```

### Phase 2: Gradual Rollout
```python
# Week 1: Opt-in via environment variable
MESSAGE_BUS_ENABLED = os.getenv('CLAUDE_MESSAGE_BUS', 'false') == 'true'

# Week 2: Enabled by default, can opt-out
MESSAGE_BUS_ENABLED = os.getenv('CLAUDE_MESSAGE_BUS', 'true') == 'true'

# Week 3: Deprecation warnings
DEPENDENCY_DEPRECATED = True

# Week 4: Remove dependency code
# Remove resolve_dependencies() entirely
```

## User Experience Improvements

### 1. First-Time Setup
```python
def ensure_message_bus():
    """Create message bus on first use"""
    if not os.path.exists(MESSAGE_BUS_PATH):
        print("🚀 Setting up message bus for cross-domain services...")
        os.makedirs(f"{MESSAGE_BUS_PATH}/requests")
        os.makedirs(f"{MESSAGE_BUS_PATH}/responses")
        os.makedirs(f"{MESSAGE_BUS_PATH}/signals")
        # Copy registry from sprint artifacts
        shutil.copy("sprint-15/registry.json", MESSAGE_BUS_PATH)
        print("✅ Message bus ready!")
```

### 2. Help Integration
```python
# Add to help system
HELP_TOPICS['services'] = """
Cross-Domain Services (NEW!)

Request services from other domains without copying agents:
  /request-service <name>  - Submit service request
  /check-request <id>      - Check request status
  /retrieve-results <id>   - Get completed results
  /list-services           - Show available services
  /monitor-requests        - Start background monitor

Example:
  /request-service market-research --scope="EU packaging"

Migration from DEPENDENCIES.json:
  See: /help migrate-to-services
"""
```

## Backward Compatibility

Maintain both systems during migration:

1. **Week 1-2**: Both work, message bus optional
2. **Week 3**: Deprecation warnings on DEPENDENCIES.json
3. **Week 4**: Remove DEPENDENCIES.json support
4. **Fallback**: Keep rollback branch in git