# Headless Deep-Research Execution Prototype

## Design Overview

A set of wrapper scripts that enable headless execution of deep-research with full output-style capabilities, maintaining the 4-phase workflow while providing flexibility for both single-call and phase-separated execution.

## Core Components

### 1. Main Execution Script

```bash
#!/bin/bash
# deep-research-headless.sh - Main entry point for headless deep-research

set -e

# Configuration
DEEP_RESEARCH_HOME="${DEEP_RESEARCH_HOME:-$HOME/GitHub/claude-projects/projects/deep-research}"
OUTPUT_FORMAT="${OUTPUT_FORMAT:-stream-json}"
VERBOSE="${VERBOSE:-false}"
AUTO_APPROVE="${AUTO_APPROVE:-true}"

# Functions
log() {
  if [[ "$VERBOSE" == "true" ]]; then
    echo "[$(date +%Y-%m-%d\ %H:%M:%S)] $*" >&2
  fi
}

ensure_project_structure() {
  local project="$1"
  if [[ ! -d "$DEEP_RESEARCH_HOME/$project" ]]; then
    log "Creating project structure for $project"
    mkdir -p "$DEEP_RESEARCH_HOME/$project"/{00-pm,00-sprints,99-research}
    mkdir -p "$DEEP_RESEARCH_HOME/$project/99-research/knowledge-graph"
  fi
}

get_next_sprint_number() {
  local project="$1"
  local last_sprint=$(ls "$DEEP_RESEARCH_HOME/$project/00-sprints" 2>/dev/null | \
                      grep -E '^sprint-[0-9]+' | \
                      sort -V | tail -1)
  if [[ -z "$last_sprint" ]]; then
    echo "01"
  else
    local num=$(echo "$last_sprint" | sed 's/sprint-\([0-9]*\).*/\1/')
    printf "%02d" $((num + 1))
  fi
}

# Main execution
main() {
  local query="$1"
  local project="${2:-research-$(date +%Y%m%d)}"
  local depth="${3:-medium}"
  local dimensions="${4:-5}"

  # Validate input
  if [[ -z "$query" ]]; then
    echo "Usage: $0 \"research query\" [project-name] [depth] [dimensions]" >&2
    exit 1
  fi

  # Setup
  ensure_project_structure "$project"
  local sprint_num=$(get_next_sprint_number "$project")
  local topic=$(echo "$query" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//' | cut -c1-50)

  log "Starting deep research:"
  log "  Project: $project"
  log "  Sprint: $sprint_num"
  log "  Topic: $topic"
  log "  Query: $query"
  log "  Depth: $depth"
  log "  Dimensions: $dimensions"

  # Build the prompt
  local prompt=$(cat <<EOF
You are operating in deep-research mode. Execute a comprehensive research investigation with these parameters:

PROJECT: $project
SPRINT_NUMBER: $sprint_num
TOPIC: $topic
QUERY: $query
DEPTH: $depth
DIMENSIONS: $dimensions
AUTO_APPROVE: $AUTO_APPROVE

Follow the deep-research 4-phase workflow:
1. PLAN - Create sprint structure, refine questions, develop search strategy
2. SEARCH - Execute parallel searches across $dimensions dimensions
3. VALIDATE - Build knowledge graph, manage citations, fact-check claims
4. ITERATE - Synthesize findings, generate reports

Create all outputs in: $DEEP_RESEARCH_HOME/$project/00-sprints/sprint-${sprint_num}-${topic}/

Use parallel execution for all search tasks. Maintain ceremony state throughout.
Generate comprehensive reports in 05-reports/ directory.
EOF
  )

  # Execute with Claude
  cd "$DEEP_RESEARCH_HOME"

  if [[ "$VERBOSE" == "true" ]]; then
    local verbose_flag="--verbose"
  else
    local verbose_flag=""
  fi

  claude -p "$prompt" \
    --output-format "$OUTPUT_FORMAT" \
    --allowedTools Task WebSearch Read Write MultiEdit Glob TodoWrite \
    $verbose_flag

  # Return sprint location for further processing
  echo "$DEEP_RESEARCH_HOME/$project/00-sprints/sprint-${sprint_num}-${topic}/" >&2
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi
```

### 2. Phase-Separated Execution

```bash
#!/bin/bash
# deep-research-phases.sh - Execute research in separate phases

set -e

SPRINT_DIR="$1"
PHASE="$2"

if [[ ! -d "$SPRINT_DIR" ]]; then
  echo "Error: Sprint directory not found: $SPRINT_DIR" >&2
  exit 1
fi

execute_phase() {
  local phase="$1"
  local sprint_dir="$2"

  case "$phase" in
    plan)
      claude -p "Execute PLAN phase for research in $sprint_dir.
                 Read the README.md for context.
                 Create refined questions and search strategy.
                 Output to 01-plan/ directory."
      ;;

    search)
      claude -p "Execute SEARCH phase for research in $sprint_dir.
                 Read search-batch.json from 01-plan/.
                 Execute all searches in parallel.
                 Write results to 02-search/results/."
      ;;

    validate)
      claude -p "Execute VALIDATE phase for research in $sprint_dir.
                 Process all search results.
                 Build knowledge graph, manage citations, fact-check.
                 Output to 03-validate/."
      ;;

    iterate)
      claude -p "Execute ITERATE phase for research in $sprint_dir.
                 Synthesize all findings.
                 Generate comprehensive reports.
                 Output to 04-iterate/ and 05-reports/."
      ;;

    *)
      echo "Unknown phase: $phase" >&2
      echo "Valid phases: plan, search, validate, iterate" >&2
      exit 1
      ;;
  esac
}

# Update ceremony state
update_ceremony_state() {
  local sprint_dir="$1"
  local phase="$2"
  local status="$3"

  local state_file="$sprint_dir/.ceremony-state.json"

  if [[ -f "$state_file" ]]; then
    # Update existing state (requires jq)
    jq ".phases.$phase.status = \"$status\"" "$state_file" > "$state_file.tmp"
    mv "$state_file.tmp" "$state_file"
  fi
}

# Main
update_ceremony_state "$SPRINT_DIR" "$PHASE" "in_progress"
execute_phase "$PHASE" "$SPRINT_DIR"
update_ceremony_state "$SPRINT_DIR" "$PHASE" "completed"

echo "Phase $PHASE completed for $SPRINT_DIR"
```

### 3. Progress Monitor

```bash
#!/bin/bash
# deep-research-monitor.sh - Monitor research progress

SPRINT_DIR="$1"

if [[ ! -d "$SPRINT_DIR" ]]; then
  echo "Error: Sprint directory not found: $SPRINT_DIR" >&2
  exit 1
fi

monitor_progress() {
  local sprint_dir="$1"
  local state_file="$sprint_dir/.ceremony-state.json"

  if [[ ! -f "$state_file" ]]; then
    echo "No ceremony state found. Research may not have started."
    return 1
  fi

  # Parse state (requires jq)
  local current_phase=$(jq -r '.phases | to_entries | map(select(.value.status == "in_progress")) | .[0].key' "$state_file")
  local completed_phases=$(jq -r '.phases | to_entries | map(select(.value.status == "completed")) | map(.key) | join(", ")' "$state_file")

  echo "Research Progress Report"
  echo "========================"
  echo "Sprint: $(basename "$sprint_dir")"
  echo "Current Phase: ${current_phase:-none}"
  echo "Completed Phases: ${completed_phases:-none}"
  echo ""

  # Check for results
  if [[ -d "$sprint_dir/02-search/results" ]]; then
    local search_count=$(ls "$sprint_dir/02-search/results/"*.json 2>/dev/null | wc -l)
    echo "Search Results: $search_count files"
  fi

  if [[ -f "$sprint_dir/03-validate/validation-summary.md" ]]; then
    echo "Validation: ✓ Complete"
  fi

  if [[ -d "$sprint_dir/05-reports" ]]; then
    local report_count=$(ls "$sprint_dir/05-reports/"*.md 2>/dev/null | wc -l)
    echo "Reports Generated: $report_count"
  fi

  echo ""
  echo "File Structure:"
  tree -L 2 "$sprint_dir" 2>/dev/null || ls -la "$sprint_dir"
}

# Watch mode
if [[ "$2" == "--watch" ]]; then
  while true; do
    clear
    monitor_progress "$SPRINT_DIR"
    sleep 5
  done
else
  monitor_progress "$SPRINT_DIR"
fi
```

### 4. Results Extractor

```bash
#!/bin/bash
# deep-research-extract.sh - Extract research results

SPRINT_DIR="$1"
OUTPUT_DIR="${2:-.}"

if [[ ! -d "$SPRINT_DIR" ]]; then
  echo "Error: Sprint directory not found: $SPRINT_DIR" >&2
  exit 1
fi

extract_results() {
  local sprint_dir="$1"
  local output_dir="$2"

  echo "Extracting research results..."

  # Create output structure
  mkdir -p "$output_dir/deep-research-results"

  # Copy reports
  if [[ -d "$sprint_dir/05-reports" ]]; then
    cp -r "$sprint_dir/05-reports" "$output_dir/deep-research-results/"
    echo "✓ Reports extracted"
  fi

  # Copy knowledge graph
  if [[ -d "$sprint_dir/99-research" ]]; then
    cp -r "$sprint_dir/99-research" "$output_dir/deep-research-results/"
    echo "✓ Knowledge graph extracted"
  fi

  # Copy validation summary
  if [[ -f "$sprint_dir/03-validate/validation-summary.md" ]]; then
    cp "$sprint_dir/03-validate/validation-summary.md" "$output_dir/deep-research-results/"
    echo "✓ Validation summary extracted"
  fi

  # Generate index
  cat > "$output_dir/deep-research-results/INDEX.md" <<EOF
# Research Results

Sprint: $(basename "$sprint_dir")
Extracted: $(date)

## Contents

- \`05-reports/\` - Comprehensive research reports
- \`99-research/\` - Knowledge graph and raw data
- \`validation-summary.md\` - Fact-checking results

## Quick Links

- [Executive Summary](05-reports/executive-summary.md)
- [Full Synthesis](05-reports/research-synthesis.md)
- [Recommendations](05-reports/recommendations.md)
- [Knowledge Graph](99-research/knowledge-graph.md)
- [Citations](99-research/citations.md)
EOF

  echo ""
  echo "Results extracted to: $output_dir/deep-research-results/"
  echo "View index at: $output_dir/deep-research-results/INDEX.md"
}

extract_results "$SPRINT_DIR" "$OUTPUT_DIR"
```

## Usage Examples

### Example 1: Single-Call Research

```bash
# Simple research with defaults
./deep-research-headless.sh "sustainable manufacturing in automotive industry"

# With custom parameters
./deep-research-headless.sh \
  "AI ethics in healthcare" \
  "ai-healthcare-ethics" \
  "deep" \
  "7"

# With environment variables
export VERBOSE=true
export AUTO_APPROVE=false
./deep-research-headless.sh "quantum computing applications"
```

### Example 2: Phase-Separated Execution

```bash
# Start planning phase
./deep-research-phases.sh \
  "/projects/deep-research/automotive/00-sprints/sprint-01-sustainability" \
  "plan"

# Review plan, then execute search
./deep-research-phases.sh \
  "/projects/deep-research/automotive/00-sprints/sprint-01-sustainability" \
  "search"

# Continue with validation
./deep-research-phases.sh \
  "/projects/deep-research/automotive/00-sprints/sprint-01-sustainability" \
  "validate"

# Final synthesis
./deep-research-phases.sh \
  "/projects/deep-research/automotive/00-sprints/sprint-01-sustainability" \
  "iterate"
```

### Example 3: Automated Pipeline

```bash
#!/bin/bash
# research-pipeline.sh - Automated research pipeline

QUERY="$1"
PROJECT="auto-research-$(date +%Y%m%d-%H%M%S)"

# Execute research
SPRINT_DIR=$(./deep-research-headless.sh "$QUERY" "$PROJECT" 2>&1 | tail -1)

# Monitor progress
./deep-research-monitor.sh "$SPRINT_DIR" --watch &
MONITOR_PID=$!

# Wait for completion (check ceremony state)
while true; do
  if jq -e '.state == "completed"' "$SPRINT_DIR/.ceremony-state.json" >/dev/null 2>&1; then
    break
  fi
  sleep 30
done

# Stop monitor
kill $MONITOR_PID

# Extract results
./deep-research-extract.sh "$SPRINT_DIR" "./research-output"

echo "Research complete! Results in ./research-output/"
```

### Example 4: CI/CD Integration

```yaml
# .github/workflows/research.yml
name: Automated Research

on:
  workflow_dispatch:
    inputs:
      query:
        description: 'Research query'
        required: true
      depth:
        description: 'Research depth'
        default: 'medium'

jobs:
  research:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2

      - name: Run Deep Research
        run: |
          ./deep-research-headless.sh \
            "${{ github.event.inputs.query }}" \
            "ci-research-${{ github.run_number }}" \
            "${{ github.event.inputs.depth }}"

      - name: Upload Results
        uses: actions/upload-artifact@v2
        with:
          name: research-results
          path: projects/deep-research/*/00-sprints/*/05-reports/
```

## Key Features

1. **Full Compatibility**: Works with existing deep-research output-style
2. **Flexible Execution**: Single-call or phase-separated
3. **Progress Monitoring**: Real-time status tracking
4. **Result Extraction**: Easy access to outputs
5. **Pipeline Ready**: CI/CD integration support
6. **Parameterized**: Configurable depth, dimensions, auto-approval

## Benefits Over Message Bus

- **Immediate Execution**: No queue delays
- **Simple Implementation**: ~200 lines total
- **Direct Control**: Full parameter access
- **Easy Debugging**: Single process trace
- **Zero Infrastructure**: No message bus needed
- **Portable**: Works anywhere Claude CLI works