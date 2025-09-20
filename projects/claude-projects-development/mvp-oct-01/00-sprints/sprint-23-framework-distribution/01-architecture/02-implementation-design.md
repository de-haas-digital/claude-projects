# Framework Auto-Distribution Implementation Design

## Architecture Overview

### Core Components
1. **Distribution Engine** - Central logic for asset distribution
2. **MANIFEST Processor** - Reads and applies distribution rules
3. **Asset Validator** - Ensures quality before distribution
4. **Distribution Hooks** - Event-driven triggers for automatic distribution
5. **Registry Manager** - Tracks distribution state and prevents loops

## Component Design

### 1. Distribution Engine (`distribute-engine.sh`)
**Purpose**: Central orchestration for all distribution operations
**Location**: `.claude/scripts/distribute-engine.sh`

**Functions**:
- `distribute_asset()` - Distribute single asset to appropriate domains
- `validate_distribution_rules()` - Check MANIFEST compliance
- `get_target_domains()` - Determine where asset should go
- `execute_distribution()` - Perform the actual copy operations
- `log_distribution()` - Record distribution actions

**Key Features**:
- Supports both single-asset and batch distribution
- Respects MANIFEST.md rules for public/private separation
- Includes rollback capability for failed distributions
- Comprehensive logging and error handling

### 2. MANIFEST Processor (`manifest-processor.sh`)
**Purpose**: Parse and apply distribution rules from MANIFEST files
**Location**: `.claude/scripts/manifest-processor.sh`

**Functions**:
- `parse_manifest()` - Read distribution rules
- `classify_asset()` - Determine asset type and distribution scope
- `get_distribution_targets()` - List target domains for asset
- `validate_asset_placement()` - Ensure asset belongs in target location

**Asset Classification Logic**:
```bash
# Framework assets (universal distribution)
framework-* → ALL domains
universal-* → ALL domains

# Domain assets (targeted distribution)
deep-research-* → deep-research domain only
claude-projects-* → claude-projects-development domain only
{domain}-* → {domain} domain only

# Private assets (no distribution)
*-builder-* → development only
*-internal-* → development only
```

### 3. Asset Validator (`asset-validator.sh`)
**Purpose**: Ensure asset quality before distribution
**Location**: `.claude/scripts/asset-validator.sh`

**Validation Checks**:
- Syntax validation for agents/hooks/output-styles
- Required metadata presence
- File size limits (<500 lines per framework standard)
- Naming convention compliance
- Content security scanning

**Integration**: Called by distribution engine before any copy operations

### 4. Distribution Hooks
**Purpose**: Event-driven automatic distribution triggers

#### Universal Distribution Hook
**File**: `universal-auto-distribute.sh`
**Trigger**: `post-write` on framework-level assets
**Logic**:
```bash
# Triggered after: Write, Edit, MultiEdit operations on .claude/ files
if [[ "$CLAUDE_WRITE_PATH" == *".claude/"* ]]; then
    asset_file=$(basename "$CLAUDE_WRITE_PATH")
    if [[ "$asset_file" == "framework-"* ]] || [[ "$asset_file" == "universal-"* ]]; then
        /path/to/distribute-engine.sh --asset "$CLAUDE_WRITE_PATH" --mode auto
    fi
fi
```

#### Domain Distribution Hooks
**Pattern**: `{domain}-auto-distribute.sh`
**Trigger**: `post-write` on domain-specific assets
**Example for deep-research**:
```bash
if [[ "$asset_file" == "deep-research-"* ]]; then
    /path/to/distribute-engine.sh --asset "$CLAUDE_WRITE_PATH" --domain deep-research
fi
```

### 5. Registry Manager (`distribution-registry.sh`)
**Purpose**: Track distribution state and prevent infinite loops
**Location**: `.claude/scripts/distribution-registry.sh`

**State Tracking**:
- Last distribution timestamp for each asset
- Distribution success/failure status
- Target domain synchronization state
- Loop prevention flags

**Registry File**: `.claude/.distribution-state.json`
```json
{
    "last_distribution": "2025-09-17T10:30:00Z",
    "assets": {
        "framework-excel-consultant.md": {
            "last_modified": "2025-09-17T10:29:45Z",
            "last_distributed": "2025-09-17T10:30:00Z",
            "targets": ["deep-research", "claude-projects-development"],
            "status": "success"
        }
    }
}
```

## Hook Integration Strategy

### Trigger Points
1. **Post-Write Hooks**: After Write, Edit, MultiEdit operations
2. **Post-Agent-Creation**: After subagent-builder creates new agents
3. **Post-Validation**: After validation-specialist approves components
4. **Manual Trigger**: Via command interface for bulk operations

### Hook Execution Flow
```
File Modification
    ↓
Post-Write Hook Triggered
    ↓
Check Asset Classification (MANIFEST processor)
    ↓
Validate Asset Quality (Asset validator)
    ↓
Check Distribution Registry (Loop prevention)
    ↓
Execute Distribution (Distribution engine)
    ↓
Update Registry (Track completion)
    ↓
Log Results
```

### Error Handling
- **Validation Failures**: Log error, don't distribute, alert user
- **Target Unavailable**: Retry with exponential backoff
- **Partial Distribution**: Complete successful targets, log failures
- **Loop Detection**: Skip distribution, log warning

## Integration with Existing Architecture

### Leverage Existing Scripts
- Integrate with current `distribute-framework-agents.sh` logic
- Extend `distribute-to-hub.sh` functionality
- Maintain compatibility with existing MANIFEST rules

### Hook Registration
New hooks will be registered in `.claude/settings.json`:
```json
{
    "hooks": {
        "post-write": ["universal-auto-distribute.sh", "{domain}-auto-distribute.sh"]
    }
}
```

### Performance Considerations
- Debounce rapid file changes (wait 2-second window)
- Batch multiple asset changes when possible
- Run distribution in background to avoid blocking Claude operations
- Cache MANIFEST parsing for performance

This design provides automatic, reliable distribution while maintaining the framework's architectural principles and quality standards.