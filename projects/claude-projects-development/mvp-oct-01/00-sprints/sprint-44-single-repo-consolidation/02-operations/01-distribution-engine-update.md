# Distribution Engine Update for Single-Repo Mode

## Overview

Update the distribution engine to support single-repository mode while preserving multi-repository capability for future use.

## Implementation Plan

### 1. Add Configuration Flag

Create `.distribution-config` file:
```json
{
  "mode": "single-repo",
  "enabled": false,
  "repositories": {
    "framework": "not-configured",
    "builder": ".",
    "projects": "not-configured"
  }
}
```

### 2. Update builder-distribution-engine.sh

Add mode detection and conditional logic:

```bash
#!/bin/bash
# Distribution Engine - Single/Multi Repo Support

# Load configuration
CONFIG_FILE=".distribution-config"
MODE="multi-repo"  # default

if [[ -f "$CONFIG_FILE" ]]; then
    MODE=$(jq -r '.mode' "$CONFIG_FILE")
    ENABLED=$(jq -r '.enabled' "$CONFIG_FILE")
fi

# Single-repo mode bypass
if [[ "$MODE" == "single-repo" ]]; then
    echo "📦 Distribution Engine: Single-repo mode active"
    echo "   All assets remain in current repository"
    echo "   Distribution skipped (preserved for future use)"
    exit 0
fi

# Original multi-repo distribution logic follows...
```

### 3. Update MANIFEST Processor

Modify to handle consolidated MANIFEST.md:

```bash
# builder-manifest-processor.sh updates

# Detect MANIFEST type
if [[ -f "MANIFEST.md" ]]; then
    MANIFEST_TYPE="consolidated"
elif [[ -f "MANIFEST_FRAMEWORK.md" ]]; then
    MANIFEST_TYPE="distributed"
fi

# Process based on type
case $MANIFEST_TYPE in
    consolidated)
        # Extract sections from single MANIFEST
        extract_framework_section
        extract_builder_section
        extract_domain_section
        ;;
    distributed)
        # Original logic for separate MANIFESTs
        process_framework_manifest
        process_builder_manifest
        process_projects_manifest
        ;;
esac
```

### 4. Create Mode Switcher Script

New utility to toggle between modes:

```bash
#!/bin/bash
# switch-distribution-mode.sh

MODE=$1
if [[ -z "$MODE" ]]; then
    echo "Usage: $0 [single-repo|multi-repo]"
    exit 1
fi

case $MODE in
    single-repo)
        echo "Switching to single-repository mode..."
        jq '.mode = "single-repo" | .enabled = false' .distribution-config > .tmp
        mv .tmp .distribution-config
        echo "✅ Single-repo mode activated"
        ;;
    multi-repo)
        echo "Switching to multi-repository mode..."
        echo "Configure repository paths:"
        read -p "Framework repo path: " FRAMEWORK
        read -p "Builder repo path: " BUILDER
        read -p "Projects repo path: " PROJECTS

        jq --arg f "$FRAMEWORK" --arg b "$BUILDER" --arg p "$PROJECTS" \
           '.mode = "multi-repo" |
            .enabled = true |
            .repositories.framework = $f |
            .repositories.builder = $b |
            .repositories.projects = $p' \
           .distribution-config > .tmp
        mv .tmp .distribution-config
        echo "✅ Multi-repo mode activated"
        ;;
esac
```

## Testing Plan

### Single-Repo Mode Tests
1. Verify distribution engine exits cleanly
2. Confirm no files are moved
3. Check all components remain functional

### Multi-Repo Mode Tests (Future)
1. Switch to multi-repo mode
2. Configure repository paths
3. Run distribution
4. Verify assets distributed correctly

## Rollback Plan

If issues occur:
1. Remove .distribution-config
2. Engine reverts to original behavior
3. No permanent changes made

## Documentation Updates

1. Add mode configuration to README
2. Document switching procedure
3. Explain when to use each mode
4. Provide migration guide

## Benefits

- **Immediate**: Simplified development in single repo
- **Preserved**: Multi-repo capability for future
- **Flexible**: Easy switching between modes
- **Safe**: No destructive operations
- **Clear**: Explicit mode indication