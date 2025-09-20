#!/bin/bash

# CPD-Documenter Auto-Documentation Script
# Watches for file changes and triggers documentation generation
# Part of CPD-Documenter Workflow Integration (DOC-018)

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CLAUDE_CMD="claude"
DOCUMENTER_AGENT="cpd-documenter"
WATCH_INTERVAL=5  # seconds
MAX_FILE_SIZE=1048576  # 1MB - don't process files larger than this
MIN_FILE_SIZE=50      # Minimum file size to consider

# File patterns to watch
WATCH_EXTENSIONS=("*.md" "*.py" "*.js" "*.ts" "*.go" "*.java" "*.cpp" "*.h" "*.rs" "*.json")
WATCH_PATHS=(
    "projects/"
    "docs/"
    ".claude/agents/"
    ".claude/output-styles/"
    "scripts/"
)

# Paths to exclude from watching
EXCLUDE_PATHS=(
    ".git/"
    "node_modules/"
    ".tmp/"
    "tmp/"
    "dist/"
    "build/"
    "target/"
    ".DS_Store"
    "*.log"
)

# State tracking
LAST_SCAN_FILE="$PROJECT_ROOT/.auto-document-state"
PROCESSING_LOCK="$PROJECT_ROOT/.auto-document-lock"

# Cleanup function
cleanup() {
    echo -e "\n${YELLOW}🛑 Shutting down auto-documenter...${NC}"
    rm -f "$PROCESSING_LOCK"
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Usage information
show_usage() {
    echo "CPD-Documenter Auto-Documentation Script"
    echo ""
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --watch, -w           Start file watching mode (default)"
    echo "  --scan, -s            Perform single scan and exit"
    echo "  --interval N          Set watch interval in seconds (default: 5)"
    echo "  --dry-run             Show what would be done without making changes"
    echo "  --verbose, -v         Enable verbose output"
    echo "  --help, -h            Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 --watch                 # Start watching for changes"
    echo "  $0 --scan --dry-run        # Show what files need documentation"
    echo "  $0 --interval 10           # Watch with 10-second intervals"
}

# Parse command line arguments
WATCH_MODE=true
DRY_RUN=false
VERBOSE=false
SINGLE_SCAN=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --watch|-w)
            WATCH_MODE=true
            shift
            ;;
        --scan|-s)
            SINGLE_SCAN=true
            WATCH_MODE=false
            shift
            ;;
        --interval)
            WATCH_INTERVAL="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --verbose|-v)
            VERBOSE=true
            shift
            ;;
        --help|-h)
            show_usage
            exit 0
            ;;
        *)
            echo -e "${RED}❌ Unknown option: $1${NC}"
            show_usage
            exit 1
            ;;
    esac
done

# Logging functions
log_verbose() {
    if [[ "$VERBOSE" == true ]]; then
        echo -e "${BLUE}ℹ️  $1${NC}"
    fi
}

log_info() {
    echo -e "${GREEN}ℹ️  $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

log_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if file should be processed
should_process_file() {
    local file="$1"
    
    # Check if file exists
    if [[ ! -f "$file" ]]; then
        return 1
    fi
    
    # Check file size
    local file_size
    file_size=$(stat -c%s "$file" 2>/dev/null || stat -f%z "$file" 2>/dev/null || echo 0)
    
    if [[ $file_size -lt $MIN_FILE_SIZE ]] || [[ $file_size -gt $MAX_FILE_SIZE ]]; then
        log_verbose "Skipping $file (size: $file_size bytes)"
        return 1
    fi
    
    # Check if file is in excluded paths
    for exclude in "${EXCLUDE_PATHS[@]}"; do
        if [[ "$file" == *"$exclude"* ]]; then
            log_verbose "Skipping $file (excluded path)"
            return 1
        fi
    done
    
    # Check file extension
    for pattern in "${WATCH_EXTENSIONS[@]}"; do
        if [[ "$file" == $pattern ]]; then
            return 0
        fi
    done
    
    return 1
}

# Get file modification time
get_mtime() {
    local file="$1"
    stat -c%Y "$file" 2>/dev/null || stat -f%m "$file" 2>/dev/null || echo 0
}

# Load last scan state
load_last_scan() {
    if [[ -f "$LAST_SCAN_FILE" ]]; then
        cat "$LAST_SCAN_FILE"
    else
        echo 0
    fi
}

# Save last scan state
save_last_scan() {
    echo "$1" > "$LAST_SCAN_FILE"
}

# Find files needing documentation update
find_files_needing_docs() {
    local since_time="$1"
    local files_found=()
    
    log_verbose "Scanning for files modified since $(date -d @$since_time 2>/dev/null || date -r $since_time 2>/dev/null)"
    
    # Scan watch paths
    for watch_path in "${WATCH_PATHS[@]}"; do
        if [[ -d "$PROJECT_ROOT/$watch_path" ]]; then
            while IFS= read -r -d '' file; do
                # Convert to relative path
                rel_file="${file#$PROJECT_ROOT/}"
                
                if should_process_file "$rel_file"; then
                    local mtime
                    mtime=$(get_mtime "$file")
                    
                    if [[ $mtime -gt $since_time ]]; then
                        files_found+=("$rel_file")
                        log_verbose "Found changed file: $rel_file (mtime: $mtime)"
                    fi
                fi
            done < <(find "$PROJECT_ROOT/$watch_path" -type f -print0 2>/dev/null)
        fi
    done
    
    printf '%s\n' "${files_found[@]}"
}

# Check if README needs update for a file
check_readme_update() {
    local file="$1"
    local dir
    dir=$(dirname "$file")
    local readme_path="$dir/README.md"
    
    # If no README exists, it needs one
    if [[ ! -f "$PROJECT_ROOT/$readme_path" ]]; then
        echo "$readme_path"
        return 0
    fi
    
    # Check if file is newer than README
    local file_mtime readme_mtime
    file_mtime=$(get_mtime "$PROJECT_ROOT/$file")
    readme_mtime=$(get_mtime "$PROJECT_ROOT/$readme_path")
    
    if [[ $file_mtime -gt $readme_mtime ]]; then
        echo "$readme_path"
        return 0
    fi
    
    return 1
}

# Find MOCs that might need updates
find_mocs_for_file() {
    local file="$1"
    local mocs=()
    
    # Map file paths to relevant MOCs
    if [[ "$file" == *"/agents/"* ]]; then
        mocs+=("docs/maps-of-content/agents-moc.md")
    fi
    
    if [[ "$file" == *"/api/"* ]]; then
        mocs+=("docs/maps-of-content/api-moc.md")
    fi
    
    if [[ "$file" == *"/architecture/"* ]]; then
        mocs+=("docs/maps-of-content/architecture-moc.md")
    fi
    
    if [[ "$file" == *"/patterns/"* ]]; then
        mocs+=("docs/maps-of-content/patterns-moc.md")
    fi
    
    if [[ "$file" == *"/guides/"* ]]; then
        mocs+=("docs/maps-of-content/guides-moc.md")
    fi
    
    # Return unique MOCs that exist
    for moc in "${mocs[@]}"; do
        if [[ -f "$PROJECT_ROOT/$moc" ]]; then
            echo "$moc"
        fi
    done | sort -u
}

# Invoke cpd-documenter for a target
invoke_documenter() {
    local target="$1"
    local action="$2"
    local dry_run="$3"
    
    if [[ "$dry_run" == true ]]; then
        log_info "[DRY RUN] Would invoke cpd-documenter for $target ($action)"
        return 0
    fi
    
    log_info "🤖 Invoking cpd-documenter for $target"
    
    # Create appropriate prompt
    local prompt
    case "$action" in
        "readme")
            prompt="Update README.md for directory $(dirname "$target") to reflect recent changes. Use progressive disclosure template and ensure all files are properly documented with wiki-links."
            ;;
        "moc")
            prompt="Update the Map of Content at $target to include any new files and ensure all cross-references are valid."
            ;;
        "inline")
            prompt="Review $target for inline documentation quality and add missing docstrings, comments, or API documentation as needed."
            ;;
        *)
            prompt="Review and update documentation for $target following CPD documentation standards."
            ;;
    esac
    
    # Check if Claude CLI is available
    if ! command -v "$CLAUDE_CMD" &> /dev/null; then
        log_error "Claude CLI not found. Install with: npm install -g @anthropic-ai/claude-cli"
        return 1
    fi
    
    # Change to project directory for Claude context
    cd "$PROJECT_ROOT"
    
    # Invoke Claude with timeout
    if timeout 120s "$CLAUDE_CMD" --agent "$DOCUMENTER_AGENT" "$prompt" &>/dev/null; then
        log_info "✅ Documentation updated for $target"
        return 0
    else
        log_warning "⚠️  Failed to update documentation for $target"
        return 1
    fi
}

# Process files that need documentation updates
process_files() {
    local files=("$@")
    
    if [[ ${#files[@]} -eq 0 ]]; then
        log_verbose "No files to process"
        return 0
    fi
    
    log_info "Processing ${#files[@]} files for documentation updates"
    
    # Track what needs updating
    declare -A readmes_to_update
    declare -A mocs_to_update
    local updates_made=false
    
    # Analyze each file
    for file in "${files[@]}"; do
        log_verbose "Analyzing $file"
        
        # Check if README needs update
        local readme_update
        readme_update=$(check_readme_update "$file" || true)
        if [[ -n "$readme_update" ]]; then
            readmes_to_update["$readme_update"]=1
        fi
        
        # Check if MOCs need update
        while IFS= read -r moc; do
            if [[ -n "$moc" ]]; then
                mocs_to_update["$moc"]=1
            fi
        done < <(find_mocs_for_file "$file")
    done
    
    # Update READMEs
    for readme in "${!readmes_to_update[@]}"; do
        if invoke_documenter "$readme" "readme" "$DRY_RUN"; then
            updates_made=true
        fi
    done
    
    # Update MOCs
    for moc in "${!mocs_to_update[@]}"; do
        if invoke_documenter "$moc" "moc" "$DRY_RUN"; then
            updates_made=true
        fi
    done
    
    # Run quality gate if updates were made
    if [[ "$updates_made" == true && "$DRY_RUN" == false ]]; then
        log_info "Running documentation quality gate..."
        if [[ -f "$SCRIPT_DIR/doc-quality-gate.sh" ]]; then
            bash "$SCRIPT_DIR/doc-quality-gate.sh" --auto-fix || log_warning "Quality gate reported issues"
        fi
    fi
    
    return 0
}

# Main scanning function
perform_scan() {
    local since_time="$1"
    
    log_verbose "Starting documentation scan (since: $since_time)"
    
    # Find files that have changed
    local changed_files
    readarray -t changed_files < <(find_files_needing_docs "$since_time")
    
    if [[ ${#changed_files[@]} -eq 0 ]]; then
        log_verbose "No files need documentation updates"
        return 0
    fi
    
    log_info "Found ${#changed_files[@]} files that may need documentation updates:"
    for file in "${changed_files[@]}"; do
        echo "  - $file"
    done
    
    # Process the files
    process_files "${changed_files[@]}"
}

# Main execution
main() {
    cd "$PROJECT_ROOT"
    
    echo -e "${PURPLE}📚 CPD-Documenter Auto-Documentation${NC}"
    echo -e "${BLUE}Project: $PROJECT_ROOT${NC}"
    
    # Check for lock file
    if [[ -f "$PROCESSING_LOCK" ]]; then
        log_error "Another instance is already running (lock file exists)"
        exit 1
    fi
    
    # Create lock file
    echo $$ > "$PROCESSING_LOCK"
    
    if [[ "$SINGLE_SCAN" == true ]]; then
        # Single scan mode
        log_info "Performing single documentation scan..."
        perform_scan 0  # Scan all files
        rm -f "$PROCESSING_LOCK"
        exit 0
    fi
    
    if [[ "$WATCH_MODE" == true ]]; then
        # Watch mode
        log_info "Starting file watch mode (interval: ${WATCH_INTERVAL}s)"
        log_info "Watching paths: ${WATCH_PATHS[*]}"
        log_info "Press Ctrl+C to stop"
        
        # Load last scan time
        local last_scan
        last_scan=$(load_last_scan)
        
        while true; do
            local current_time
            current_time=$(date +%s)
            
            # Perform scan
            perform_scan "$last_scan"
            
            # Update last scan time
            save_last_scan "$current_time"
            last_scan="$current_time"
            
            # Wait for next interval
            sleep "$WATCH_INTERVAL"
        done
    fi
}

# Validate dependencies
if ! command -v find &> /dev/null; then
    log_error "find command not found"
    exit 1
fi

if ! command -v stat &> /dev/null; then
    log_error "stat command not found"
    exit 1
fi

# Run main function
main "$@"