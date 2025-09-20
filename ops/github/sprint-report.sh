#!/bin/bash

# sprint-report.sh - Generate sprint and project metrics
# Part of the simplified GitHub integration system

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
REPORTS_DIR="${PROJECT_ROOT}/projects/cpd/metrics"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Help function
show_help() {
    cat << EOF
sprint-report.sh - Generate Sprint and Project Metrics

USAGE:
    sprint-report.sh [OPTIONS]

OPTIONS:
    -r, --repo REPO         GitHub repository (owner/repo format)
    -s, --sprint SPRINT     Sprint identifier or milestone
    -t, --timeframe DAYS    Number of days to analyze (default: 14)
    -f, --format FORMAT     Output format: json, markdown, csv (default: markdown)
    -o, --output FILE       Output file (default: stdout)
    -m, --metrics TYPES     Comma-separated metrics: velocity,burndown,quality,team
    -c, --compare SPRINT    Compare with previous sprint
    -d, --detailed         Include detailed issue and PR analysis
    -h, --help             Show this help message

EXAMPLES:
    # Generate current sprint report
    sprint-report.sh

    # Generate report for specific sprint
    sprint-report.sh -s "Sprint 8" -t 14

    # Generate detailed velocity and quality metrics
    sprint-report.sh -m "velocity,quality" -d

    # Compare current sprint with previous
    sprint-report.sh -c "Sprint 7" -f json

METRICS TYPES:
    velocity    - Story points completed, cycle time, throughput
    burndown    - Daily progress tracking, remaining work
    quality     - Code review metrics, defect rates, test coverage
    team        - Individual contributions, collaboration patterns
    all         - Generate all available metrics (default)

OUTPUT FORMATS:
    markdown    - Human-readable report with charts and tables
    json        - Machine-readable data for further processing
    csv         - Tabular data for spreadsheet analysis
EOF
}

# Parse command line arguments
REPO=""
SPRINT=""
TIMEFRAME=14
FORMAT="markdown"
OUTPUT=""
METRICS="all"
COMPARE=""
DETAILED=false

while [[ $# -gt 0 ]]; do
    case $1 in
        -r|--repo)
            REPO="$2"
            shift 2
            ;;
        -s|--sprint)
            SPRINT="$2"
            shift 2
            ;;
        -t|--timeframe)
            TIMEFRAME="$2"
            shift 2
            ;;
        -f|--format)
            FORMAT="$2"
            shift 2
            ;;
        -o|--output)
            OUTPUT="$2"
            shift 2
            ;;
        -m|--metrics)
            METRICS="$2"
            shift 2
            ;;
        -c|--compare)
            COMPARE="$2"
            shift 2
            ;;
        -d|--detailed)
            DETAILED=true
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Auto-detect repository from git remote
detect_repo() {
    if [[ -z "$REPO" ]]; then
        log "Auto-detecting repository from git remote..."
        
        if cd "$PROJECT_ROOT" 2>/dev/null && git remote -v >/dev/null 2>&1; then
            local origin_url=$(git remote get-url origin 2>/dev/null || echo "")
            if [[ "$origin_url" =~ github\.com[:/]([^/]+/[^/]+)(\.git)?$ ]]; then
                REPO="${BASH_REMATCH[1]}"
                log "Detected repository: $REPO"
            else
                warn "Could not parse GitHub repository from remote URL: $origin_url"
            fi
        else
            warn "Not in a git repository or no remote configured"
        fi
    fi
}

# Auto-detect current sprint
detect_sprint() {
    if [[ -z "$SPRINT" ]]; then
        log "Auto-detecting current sprint..."
        
        # Look for sprint directories in project structure
        local sprint_dirs=$(find "$PROJECT_ROOT/projects" -name "sprint-*" -type d 2>/dev/null | sort -V | tail -1)
        if [[ -n "$sprint_dirs" ]]; then
            SPRINT=$(basename "$sprint_dirs")
            log "Detected current sprint: $SPRINT"
        else
            # Look for milestone information
            SPRINT="Current Sprint"
            log "Using default sprint identifier: $SPRINT"
        fi
    fi
}

# Setup reports directory
setup_reports_dir() {
    mkdir -p "$REPORTS_DIR"
    mkdir -p "$REPORTS_DIR/sprint-reports"
    mkdir -p "$REPORTS_DIR/velocity"
    mkdir -p "$REPORTS_DIR/quality"
    mkdir -p "$REPORTS_DIR/team"
}

# Calculate date range
calculate_date_range() {
    local end_date=$(date '+%Y-%m-%d')
    local start_date
    
    if command -v date >/dev/null 2>&1; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS date command
            start_date=$(date -v-"${TIMEFRAME}d" '+%Y-%m-%d')
        else
            # Linux date command
            start_date=$(date -d "$TIMEFRAME days ago" '+%Y-%m-%d')
        fi
    else
        warn "Unable to calculate date range - using defaults"
        start_date="2024-01-01"
    fi
    
    echo "$start_date $end_date"
}

# Generate velocity metrics
generate_velocity_metrics() {
    log "Generating velocity metrics for $SPRINT..."
    
    local date_range=($(calculate_date_range))
    local start_date="${date_range[0]}"
    local end_date="${date_range[1]}"
    
    cat << EOF
## Velocity Metrics

### Sprint: $SPRINT
**Period**: $start_date to $end_date ($TIMEFRAME days)

### Key Performance Indicators
- **Story Points Completed**: TBD (calculated by github-ops agent)
- **Average Cycle Time**: TBD days
- **Throughput**: TBD issues/week
- **Velocity Trend**: TBD% vs previous sprint

### Detailed Breakdown
$(if [[ "$DETAILED" == "true" ]]; then
    echo "- Issues opened: TBD"
    echo "- Issues closed: TBD"
    echo "- PRs merged: TBD"
    echo "- Average review time: TBD hours"
fi)

### Velocity Trend Analysis
\`\`\`
Note: This section will be populated by the github-ops agent
using MCP GitHub tools to fetch actual issue and PR data.
\`\`\`
EOF
}

# Generate burndown metrics
generate_burndown_metrics() {
    log "Generating burndown metrics for $SPRINT..."
    
    cat << EOF
## Burndown Analysis

### Sprint Progress
- **Total Scope**: TBD story points
- **Completed**: TBD story points
- **Remaining**: TBD story points
- **On Track**: TBD (Yes/No based on trend)

### Daily Burndown
\`\`\`
Date       | Remaining | Completed | Notes
-----------|-----------|-----------|-------
$(for i in $(seq 0 $((TIMEFRAME-1))); do
    local day_date
    if [[ "$OSTYPE" == "darwin"* ]]; then
        day_date=$(date -v-"${i}d" '+%Y-%m-%d')
    else
        day_date=$(date -d "$i days ago" '+%Y-%m-%d' 2>/dev/null || echo "TBD")
    fi
    echo "$day_date | TBD       | TBD       | Data from github-ops"
done)
\`\`\`

### Burndown Insights
- **Ideal vs Actual**: Graph to be generated by github-ops agent
- **Risk Assessment**: Based on current trajectory
- **Recommendations**: Suggested actions for sprint completion
EOF
}

# Generate quality metrics
generate_quality_metrics() {
    log "Generating quality metrics for $SPRINT..."
    
    cat << EOF
## Quality Metrics

### Code Review Statistics
- **Average Review Time**: TBD hours
- **Review Coverage**: TBD% of PRs reviewed
- **Reviews per PR**: TBD average
- **Approval Rate**: TBD% first-time approvals

### Defect Tracking
- **Bugs Reported**: TBD issues
- **Bugs Fixed**: TBD issues
- **Escape Rate**: TBD% (bugs found in production)
- **Fix Time**: TBD hours average

### Test Coverage
- **Unit Test Coverage**: TBD%
- **Integration Tests**: TBD test cases
- **Test Success Rate**: TBD%
- **Flaky Tests**: TBD identified

$(if [[ "$DETAILED" == "true" ]]; then
    echo "### Detailed Quality Analysis"
    echo "- Code complexity trends"
    echo "- Review comment patterns"
    echo "- Security scan results"
    echo "- Performance impact analysis"
fi)
EOF
}

# Generate team metrics
generate_team_metrics() {
    log "Generating team metrics for $SPRINT..."
    
    cat << EOF
## Team Performance

### Individual Contributions
\`\`\`
Team Member    | Commits | PRs | Reviews | Issues
---------------|---------|-----|---------|--------
$(echo "TBD - Data to be fetched by github-ops agent")
\`\`\`

### Collaboration Patterns
- **Cross-team Reviews**: TBD reviews
- **Knowledge Sharing**: TBD documentation updates
- **Pair Programming**: TBD sessions tracked
- **Mentoring Activity**: TBD junior developer interactions

### Team Health Indicators
- **Workload Distribution**: TBD% variance
- **Review Response Time**: TBD hours average
- **Communication Frequency**: TBD interactions/day
- **Skill Development**: TBD new technologies adopted

$(if [[ "$DETAILED" == "true" ]]; then
    echo "### Individual Sprint Highlights"
    echo "- Top contributors by metric"
    echo "- Learning and growth achievements"
    echo "- Cross-functional collaboration wins"
fi)
EOF
}

# Generate comparison with previous sprint
generate_comparison() {
    if [[ -n "$COMPARE" ]]; then
        log "Generating comparison with $COMPARE..."
        
        cat << EOF
## Sprint Comparison: $SPRINT vs $COMPARE

### Velocity Comparison
- **Story Points**: Current: TBD | Previous: TBD | Change: TBD%
- **Cycle Time**: Current: TBD | Previous: TBD | Change: TBD%
- **Throughput**: Current: TBD | Previous: TBD | Change: TBD%

### Quality Comparison
- **Review Time**: Current: TBD | Previous: TBD | Change: TBD%
- **Bug Rate**: Current: TBD | Previous: TBD | Change: TBD%
- **Test Coverage**: Current: TBD | Previous: TBD | Change: TBD%

### Team Performance
- **Team Velocity**: Improved/Declined/Stable
- **Collaboration**: Enhanced/Similar/Reduced
- **Quality Focus**: Increased/Maintained/Decreased

### Insights and Recommendations
- Key improvements from previous sprint
- Areas needing attention
- Suggested actions for next sprint
EOF
    fi
}

# Generate full report in markdown format
generate_markdown_report() {
    local report_content=""
    
    # Header
    report_content+="# Sprint Report: $SPRINT\n\n"
    report_content+="**Generated**: $(date)\n"
    report_content+="**Repository**: ${REPO:-'Auto-detected'}\n"
    report_content+="**Timeframe**: $TIMEFRAME days\n"
    report_content+="**Metrics**: $METRICS\n\n"
    
    # Generate requested metrics
    if [[ "$METRICS" == "all" || "$METRICS" =~ velocity ]]; then
        report_content+="$(generate_velocity_metrics)\n\n"
    fi
    
    if [[ "$METRICS" == "all" || "$METRICS" =~ burndown ]]; then
        report_content+="$(generate_burndown_metrics)\n\n"
    fi
    
    if [[ "$METRICS" == "all" || "$METRICS" =~ quality ]]; then
        report_content+="$(generate_quality_metrics)\n\n"
    fi
    
    if [[ "$METRICS" == "all" || "$METRICS" =~ team ]]; then
        report_content+="$(generate_team_metrics)\n\n"
    fi
    
    # Add comparison if requested
    if [[ -n "$COMPARE" ]]; then
        report_content+="$(generate_comparison)\n\n"
    fi
    
    # Footer
    report_content+="---\n"
    report_content+="*Report generated by GitHub Operations System*\n"
    report_content+="*Data collection framework ready for github-ops agent integration*\n"
    
    echo -e "$report_content"
}

# Generate JSON format report
generate_json_report() {
    local date_range=($(calculate_date_range))
    
    cat << EOF
{
    "sprint": "$SPRINT",
    "repository": "$REPO",
    "generated_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "timeframe": {
        "days": $TIMEFRAME,
        "start_date": "${date_range[0]}",
        "end_date": "${date_range[1]}"
    },
    "metrics_requested": "$METRICS",
    "detailed": $DETAILED,
    "comparison_sprint": $(if [[ -n "$COMPARE" ]]; then echo "\"$COMPARE\""; else echo "null"; fi),
    "data": {
        "velocity": {
            "story_points_completed": "TBD",
            "average_cycle_time": "TBD",
            "throughput": "TBD",
            "velocity_trend": "TBD"
        },
        "quality": {
            "average_review_time": "TBD",
            "review_coverage": "TBD",
            "bug_rate": "TBD",
            "test_coverage": "TBD"
        },
        "team": {
            "team_members": "TBD",
            "individual_contributions": "TBD",
            "collaboration_score": "TBD"
        }
    },
    "note": "This is a framework report. Actual data will be populated by github-ops agent using MCP GitHub tools."
}
EOF
}

# Output the report
output_report() {
    local report_content=""
    
    case "$FORMAT" in
        markdown)
            report_content=$(generate_markdown_report)
            ;;
        json)
            report_content=$(generate_json_report)
            ;;
        csv)
            # CSV format for basic metrics
            report_content="Sprint,Repository,Date,Metric,Value,Notes\n"
            report_content+="$SPRINT,$REPO,$(date),'Framework Ready','TBD','Data collection ready for github-ops agent'\n"
            ;;
        *)
            error "Unsupported format: $FORMAT"
            exit 1
            ;;
    esac
    
    if [[ -n "$OUTPUT" ]]; then
        echo -e "$report_content" > "$OUTPUT"
        success "Report saved to: $OUTPUT"
    else
        echo -e "$report_content"
    fi
}

# Create metadata for github-ops agent
create_metadata() {
    local metadata_file="$REPORTS_DIR/sprint-reports/metadata-$(date +%Y%m%d-%H%M%S).json"
    
    cat > "$metadata_file" << EOF
{
    "script": "sprint-report.sh",
    "execution_time": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
    "parameters": {
        "repo": "$REPO",
        "sprint": "$SPRINT",
        "timeframe": $TIMEFRAME,
        "format": "$FORMAT",
        "metrics": "$METRICS",
        "detailed": $DETAILED,
        "compare": $(if [[ -n "$COMPARE" ]]; then echo "\"$COMPARE\""; else echo "null"; fi)
    },
    "output_file": $(if [[ -n "$OUTPUT" ]]; then echo "\"$OUTPUT\""; else echo "null"; fi),
    "ready_for_data_collection": true
}
EOF
    
    log "Metadata saved: $metadata_file"
    echo "metadata_file=$metadata_file"
}

# Main execution
main() {
    log "GitHub Sprint Report Generator"
    log "============================="
    
    # Setup and detect configuration
    detect_repo
    detect_sprint
    setup_reports_dir
    
    log "Configuration:"
    log "  Repository: ${REPO:-'Auto-detected'}"
    log "  Sprint: $SPRINT"
    log "  Timeframe: $TIMEFRAME days"
    log "  Format: $FORMAT"
    log "  Metrics: $METRICS"
    log "  Detailed: $DETAILED"
    [[ -n "$COMPARE" ]] && log "  Compare with: $COMPARE"
    
    # Generate and output report
    output_report
    
    # Create metadata for agent integration
    create_metadata
    
    success "Sprint report framework ready for data collection by github-ops agent"
}

# Script execution guard
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi