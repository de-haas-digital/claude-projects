# Framework Distribution Architecture Analysis

## Current State Analysis

### Existing Distribution Patterns
Based on research of the current framework implementation:

#### Manual Distribution Scripts (Current)
1. **`distribute-framework-agents.sh`** - Copies framework-* agents to all domains
2. **`distribute-to-hub.sh`** - Copies PUBLIC components from development to root hub
3. **Domain-specific manifests** - Define what goes where

#### Current Distribution Flow
```
Development Source (.claude/) → Manual Script → Target Domains
```

### Issues with Current Approach
1. **Manual Execution** - Distribution requires remembering to run scripts
2. **Risk of Forgetting** - No automatic triggers when components are created/modified
3. **Inconsistent State** - Components can be out of sync across domains
4. **No Creation-Time Distribution** - Assets created but not distributed immediately

## Distribution Alternatives Analysis

### Option 1: Hook-Based Auto-Distribution (RECOMMENDED)
**When**: Triggered by file creation/modification events
**How**: Hooks monitor .claude/ directories for changes and distribute automatically
**Pros**:
- Immediate distribution on creation
- No manual steps
- Consistent state across domains
- Works with existing hook architecture

**Cons**:
- Requires careful hook design to avoid loops
- Need to handle partial updates gracefully

### Option 2: Daemon-Based Distribution
**When**: Background process monitors file changes
**How**: File system watchers with distribution service
**Pros**:
- Very responsive
- Can batch multiple changes
- Independent of Claude Code workflow

**Cons**:
- Additional infrastructure complexity
- Requires daemon management
- Outside of existing architecture

### Option 3: Command-Based Distribution
**When**: User manually runs commands
**How**: Enhanced commands that auto-distribute after operations
**Pros**:
- User control
- Simple implementation
- Predictable timing

**Cons**:
- Still requires manual intervention
- Can be forgotten
- Not truly automatic

### Option 4: Git Hook Based Distribution
**When**: On git commits/pushes
**How**: Git hooks trigger distribution after commits
**Pros**:
- Tied to version control
- Natural checkpoint for distribution

**Cons**:
- Only works on commits
- May be too late for immediate usage
- Git-dependent

## Recommended Architecture: Hook-Based Auto-Distribution

### Design Principles
1. **Immediate Distribution**: Components distributed as soon as they're created
2. **Selective Distribution**: Respect MANIFEST rules for public/private separation
3. **Error Recovery**: Handle partial failures gracefully
4. **Validation**: Ensure distributed components are valid before distribution
5. **Logging**: Clear audit trail of what was distributed where

### Component Architecture
```
Asset Creation/Modification
    ↓
Post-Write Hook Trigger
    ↓
Distribution Engine
    ├── Read MANIFEST Rules
    ├── Determine Target Domains
    ├── Validate Asset Integrity
    ├── Execute Distribution
    └── Log Results
```

### Hook Classification Strategy
Using Sprint 18 naming convention:

1. **Universal Distribution Hook**: `universal-auto-distribute.sh`
   - Distributes framework-level components to ALL domains
   - Triggered on framework-* asset creation/modification

2. **Domain Distribution Hooks**: `{domain}-auto-distribute.sh`
   - Domain-specific distribution logic
   - Triggered on domain-specific asset changes

### Integration Points
1. **Post-write hooks** - Trigger on file creation/modification
2. **MANIFEST readers** - Use existing distribution rules
3. **Validation gates** - Ensure quality before distribution
4. **Existing scripts** - Leverage current distribution logic

This approach provides automatic distribution while maintaining control and leveraging existing architecture.