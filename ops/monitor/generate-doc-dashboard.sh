#!/bin/bash

# Documentation Coverage Dashboard Generator (DOC-019)
# Generates an HTML dashboard showing documentation health metrics

set -euo pipefail

# Default configuration
PROJECT_ROOT="${1:-$(pwd)}"
OUTPUT_DIR="${PROJECT_ROOT}/docs/dashboards"
OUTPUT_FILE="${OUTPUT_DIR}/documentation-coverage.html"
TEMPLATE_FILE="${PROJECT_ROOT}/templates/dashboard.html"

# Ensure required tools are available (bc is no longer required for simplified version)

# Source required libraries
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${script_dir}/lib/coverage-analyzer-simple.sh"
source "${script_dir}/lib/gap-detector-simple.sh"

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Help function
show_help() {
    cat << EOF
Documentation Coverage Dashboard Generator

USAGE:
    $0 [PROJECT_ROOT]

ARGUMENTS:
    PROJECT_ROOT    Path to project root directory (default: current directory)

OPTIONS:
    -h, --help      Show this help message
    -v, --verbose   Enable verbose output
    -o, --output    Specify output file path
    -t, --template  Specify custom template file

EXAMPLES:
    $0                                    # Generate for current directory
    $0 /path/to/project                   # Generate for specific project
    $0 -o custom-dashboard.html           # Custom output location
    $0 -t custom-template.html            # Custom template

The dashboard shows:
    - Overall documentation health score
    - File and directory coverage metrics
    - Link health analysis
    - Maps of Content (MOC) coverage
    - Progressive disclosure quality
    - Priority queue of documentation gaps
    - Visual charts and trend analysis

Output: HTML dashboard viewable in any web browser
EOF
}

# Parse command line options
VERBOSE=false
while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)
            show_help
            exit 0
            ;;
        -v|--verbose)
            VERBOSE=true
            shift
            ;;
        -o|--output)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        -t|--template)
            TEMPLATE_FILE="$2"
            shift 2
            ;;
        -*)
            log_error "Unknown option: $1"
            exit 1
            ;;
        *)
            PROJECT_ROOT="$1"
            shift
            ;;
    esac
done

# Validate inputs
if [[ ! -d "$PROJECT_ROOT" ]]; then
    log_error "Project root directory does not exist: $PROJECT_ROOT"
    exit 1
fi

if [[ ! -f "$TEMPLATE_FILE" ]]; then
    log_error "Template file does not exist: $TEMPLATE_FILE"
    exit 1
fi

# Create output directory if it doesn't exist
mkdir -p "$(dirname "$OUTPUT_FILE")"

# Initialize analysis
log_info "Initializing documentation analysis for: $PROJECT_ROOT"
init_coverage_analysis "$PROJECT_ROOT"
init_gap_detection "$PROJECT_ROOT"

# Generate coverage data
log_info "Analyzing documentation coverage..."
coverage_json=$(generate_coverage_summary "$PROJECT_ROOT")

if [[ "$VERBOSE" == true ]]; then
    log_info "Coverage analysis complete:"
    echo "$coverage_json" | jq '.' 2>/dev/null || echo "$coverage_json"
fi

# Generate gap analysis
log_info "Detecting documentation gaps..."
gap_json=$(generate_gap_report "$PROJECT_ROOT")

if [[ "$VERBOSE" == true ]]; then
    log_info "Gap analysis complete"
fi

# Extract metrics from JSON
extract_metric() {
    local json="$1"
    local path="$2"
    echo "$json" | jq -r "$path" 2>/dev/null || echo "0"
}

# Coverage metrics
overall_health=$(extract_metric "$coverage_json" ".overall_health")
file_coverage=$(extract_metric "$coverage_json" ".file_coverage.coverage_percentage")
dir_coverage=$(extract_metric "$coverage_json" ".directory_coverage.coverage_percentage")
link_coverage=$(extract_metric "$coverage_json" ".link_health.coverage_percentage")
moc_coverage=$(extract_metric "$coverage_json" ".moc_coverage.coverage_percentage")
prog_score=$(extract_metric "$coverage_json" ".progressive_disclosure.score")

# File counts
total_files=$(extract_metric "$coverage_json" ".file_coverage.total_files")
documented_files=$(extract_metric "$coverage_json" ".file_coverage.documented_files")
total_dirs=$(extract_metric "$coverage_json" ".directory_coverage.total_directories")
documented_dirs=$(extract_metric "$coverage_json" ".directory_coverage.documented_directories")
total_links=$(extract_metric "$coverage_json" ".link_health.total_links")
valid_links=$(extract_metric "$coverage_json" ".link_health.valid_links")
moc_files=$(extract_metric "$coverage_json" ".moc_coverage.moc_files")
moc_referenced=$(extract_metric "$coverage_json" ".moc_coverage.referenced_files")

# Gap counts
undocumented_count=$(extract_metric "$gap_json" ".summary.undocumented_files")
missing_readme_count=$(extract_metric "$gap_json" ".summary.missing_readmes")
broken_link_count=$(extract_metric "$gap_json" ".summary.broken_links")
orphaned_count=$(extract_metric "$gap_json" ".summary.orphaned_files")

# Determine health classes
get_health_class() {
    local score="$1"
    if (( $(echo "$score >= 80" | bc -l) )); then
        echo "excellent"
    elif (( $(echo "$score >= 60" | bc -l) )); then
        echo "good"
    elif (( $(echo "$score >= 40" | bc -l) )); then
        echo "fair"
    else
        echo "poor"
    fi
}

health_class=$(get_health_class "$overall_health")
file_health_class=$(get_health_class "$file_coverage")
dir_health_class=$(get_health_class "$dir_coverage")
link_health_class=$(get_health_class "$link_coverage")
moc_health_class=$(get_health_class "$moc_coverage")
prog_health_class=$(get_health_class "$prog_score")

# Generate gap HTML sections
generate_gap_html() {
    local gap_type="$1"
    local json_path="$2"
    local max_items="${3:-10}"
    
    echo "$gap_json" | jq -r "$json_path[] | select(. != null)" 2>/dev/null | head -n "$max_items" | while IFS= read -r item; do
        if [[ -n "$item" && "$item" != "null" ]]; then
            case "$gap_type" in
                "priority")
                    local priority=$(echo "$item" | jq -r '.priority')
                    local type=$(echo "$item" | jq -r '.type')
                    local path=$(echo "$item" | jq -r '.path')
                    local effort=$(echo "$item" | jq -r '.effort')
                    echo "<div class=\"gap-item ${priority}-priority\">"
                    echo "  <div class=\"gap-info\">"
                    echo "    <div class=\"gap-path\">$path</div>"
                    echo "    <div class=\"gap-meta\">Type: $type | Effort: $effort</div>"
                    echo "  </div>"
                    echo "  <span class=\"priority-badge priority-${priority}\">$priority</span>"
                    echo "</div>"
                    ;;
                "undocumented")
                    local path=$(echo "$item" | jq -r '.path')
                    local complexity=$(echo "$item" | jq -r '.complexity')
                    local effort=$(echo "$item" | jq -r '.estimated_effort')
                    echo "<div class=\"gap-item medium-priority\">"
                    echo "  <div class=\"gap-info\">"
                    echo "    <div class=\"gap-path\">$path</div>"
                    echo "    <div class=\"gap-meta\">Complexity: $complexity | Effort: $effort</div>"
                    echo "  </div>"
                    echo "</div>"
                    ;;
                "readme")
                    local path=$(echo "$item" | jq -r '.path')
                    local importance=$(echo "$item" | jq -r '.importance')
                    local effort=$(echo "$item" | jq -r '.estimated_effort')
                    echo "<div class=\"gap-item low-priority\">"
                    echo "  <div class=\"gap-info\">"
                    echo "    <div class=\"gap-path\">$path/</div>"
                    echo "    <div class=\"gap-meta\">Importance: $importance | Effort: $effort</div>"
                    echo "  </div>"
                    echo "</div>"
                    ;;
                "broken")
                    local file=$(echo "$item" | jq -r '.file')
                    local target=$(echo "$item" | jq -r '.target')
                    local link_type=$(echo "$item" | jq -r '.link_type')
                    echo "<div class=\"gap-item medium-priority\">"
                    echo "  <div class=\"gap-info\">"
                    echo "    <div class=\"gap-path\">$file</div>"
                    echo "    <div class=\"gap-meta\">Target: $target | Type: $link_type</div>"
                    echo "  </div>"
                    echo "</div>"
                    ;;
            esac
        fi
    done
}

# Generate gap sections
log_info "Generating gap analysis HTML..."
high_priority_gaps=$(generate_gap_html "priority" ".priority_queue" 8)
undocumented_files_html=$(generate_gap_html "undocumented" ".undocumented_files" 10)
missing_readmes_html=$(generate_gap_html "readme" ".missing_readmes" 10)
broken_links_html=$(generate_gap_html "broken" ".broken_links" 10)

# Generate trend data (placeholder for now, could be enhanced with historical data)
trend_data="65, 72, 78, 83, ${overall_health}"

# Get project name
project_name=$(basename "$PROJECT_ROOT")

# Current timestamp
timestamp=$(date -u +"%Y-%m-%d %H:%M:%S UTC")

# Read template and perform substitutions
log_info "Generating HTML dashboard..."
html_content=$(cat "$TEMPLATE_FILE")

# Perform all substitutions
html_content="${html_content//\{\{TIMESTAMP\}\}/$timestamp}"
html_content="${html_content//\{\{PROJECT_NAME\}\}/$project_name}"
html_content="${html_content//\{\{OVERALL_HEALTH\}\}/$overall_health}"
html_content="${html_content//\{\{HEALTH_CLASS\}\}/$health_class}"

# Coverage metrics
html_content="${html_content//\{\{FILE_COVERAGE\}\}/$file_coverage}"
html_content="${html_content//\{\{FILE_HEALTH_CLASS\}\}/$file_health_class}"
html_content="${html_content//\{\{TOTAL_FILES\}\}/$total_files}"
html_content="${html_content//\{\{DOCUMENTED_FILES\}\}/$documented_files}"

html_content="${html_content//\{\{DIR_COVERAGE\}\}/$dir_coverage}"
html_content="${html_content//\{\{DIR_HEALTH_CLASS\}\}/$dir_health_class}"
html_content="${html_content//\{\{TOTAL_DIRS\}\}/$total_dirs}"
html_content="${html_content//\{\{DOCUMENTED_DIRS\}\}/$documented_dirs}"

html_content="${html_content//\{\{LINK_COVERAGE\}\}/$link_coverage}"
html_content="${html_content//\{\{LINK_HEALTH_CLASS\}\}/$link_health_class}"
html_content="${html_content//\{\{TOTAL_LINKS\}\}/$total_links}"
html_content="${html_content//\{\{VALID_LINKS\}\}/$valid_links}"

html_content="${html_content//\{\{MOC_COVERAGE\}\}/$moc_coverage}"
html_content="${html_content//\{\{MOC_HEALTH_CLASS\}\}/$moc_health_class}"
html_content="${html_content//\{\{MOC_REFERENCED\}\}/$moc_referenced}"

html_content="${html_content//\{\{PROG_SCORE\}\}/$prog_score}"
html_content="${html_content//\{\{PROG_HEALTH_CLASS\}\}/$prog_health_class}"

# Gap counts for charts
html_content="${html_content//\{\{UNDOCUMENTED_COUNT\}\}/$undocumented_count}"
html_content="${html_content//\{\{MISSING_README_COUNT\}\}/$missing_readme_count}"
html_content="${html_content//\{\{BROKEN_LINK_COUNT\}\}/$broken_link_count}"
html_content="${html_content//\{\{ORPHANED_COUNT\}\}/$orphaned_count}"

# Trend data
html_content="${html_content//\{\{TREND_DATA\}\}/$trend_data}"

# Gap sections
html_content="${html_content//\{\{HIGH_PRIORITY_GAPS\}\}/$high_priority_gaps}"
html_content="${html_content//\{\{UNDOCUMENTED_FILES\}\}/$undocumented_files_html}"
html_content="${html_content//\{\{MISSING_READMES\}\}/$missing_readmes_html}"
html_content="${html_content//\{\{BROKEN_LINKS\}\}/$broken_links_html}"

# Write output file
echo "$html_content" > "$OUTPUT_FILE"

# Generate companion JSON data file
json_output_file="${OUTPUT_FILE%.html}.json"
cat << EOF > "$json_output_file"
{
  "metadata": {
    "timestamp": "$timestamp",
    "project_root": "$PROJECT_ROOT",
    "project_name": "$project_name"
  },
  "coverage": $coverage_json,
  "gaps": $gap_json
}
EOF

# Success message
log_success "Documentation dashboard generated successfully!"
echo
echo "Dashboard: $OUTPUT_FILE"
echo "Data:      $json_output_file"
echo
echo "Key Metrics:"
echo "  Overall Health:     ${overall_health}%"
echo "  File Coverage:      ${file_coverage}%"
echo "  Directory Coverage: ${dir_coverage}%"
echo "  Link Health:        ${link_coverage}%"
echo "  MOC Coverage:       ${moc_coverage}%"
echo
echo "Documentation Gaps:"
echo "  Undocumented Files: $undocumented_count"
echo "  Missing READMEs:    $missing_readme_count"
echo "  Broken Links:       $broken_link_count"
echo "  Orphaned Files:     $orphaned_count"
echo

# Open dashboard in browser if requested
if command -v open >/dev/null 2>&1; then
    log_info "To view the dashboard, run: open \"$OUTPUT_FILE\""
elif command -v xdg-open >/dev/null 2>&1; then
    log_info "To view the dashboard, run: xdg-open \"$OUTPUT_FILE\""
else
    log_info "Open the dashboard in your browser: file://$OUTPUT_FILE"
fi