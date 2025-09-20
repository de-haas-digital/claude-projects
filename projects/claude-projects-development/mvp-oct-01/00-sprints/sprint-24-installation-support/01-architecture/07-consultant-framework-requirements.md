# Consultant Framework Requirements

## Overview

The Excel and Slide consultant subagents require additional infrastructure components beyond the base claude-projects installation. These consultants use Claude Web API integration to generate Office documents.

## Excel Consultant Requirements

### 1. Claude Web API Access

The `framework-excel-consultant` agent uses the `mcp__claude-api__send-message` tool to interact with Claude Web for Excel file generation.

**Required Components**:
- MCP Claude API server configured
- API credentials in environment or config
- Claude Web access (separate from Claude Code)

### 2. Python Environment

Excel processing requires Python libraries:

```bash
# Required Python packages
pip install:
- pandas           # Data manipulation
- openpyxl        # Excel file creation/modification
- xlsxwriter      # Advanced Excel features
- numpy           # Numerical operations
```

### 3. MCP Server Configuration

```json
// .mcp.json configuration needed
{
  "servers": {
    "claude-api": {
      "command": "npx",
      "args": ["@modelcontextprotocol/server-claude-api"],
      "env": {
        "CLAUDE_API_KEY": "${CLAUDE_API_KEY}"
      }
    }
  }
}
```

## Slide Consultant Requirements

### 1. Claude Web PowerPoint Integration

The `framework-slide-consultant` uses McKinsey pyramid principles and Claude Web for PowerPoint generation.

**Required Components**:
- Same MCP Claude API server as Excel
- Claude Web with PowerPoint generation capability
- Template storage location

### 2. PowerPoint Processing Tools

```bash
# Option 1: Python libraries
pip install:
- python-pptx     # PowerPoint file creation
- pillow          # Image processing
- matplotlib      # Chart generation

# Option 2: Node.js libraries (if using JS approach)
npm install:
- pptxgenjs       # PowerPoint generation
- sharp           # Image processing
```

### 3. Template Repository

```
~/GitHub/claude-projects/
└── .claude/
    └── templates/
        ├── powerpoint/
        │   ├── mckinsey-pyramid.pptx
        │   ├── executive-summary.pptx
        │   └── data-visualization.pptx
        └── excel/
            ├── financial-model.xlsx
            ├── data-analysis.xlsx
            └── dashboard.xlsx
```

## Installation Detection Updates

### Update to `detect.sh`

```bash
#!/bin/bash
# Enhanced detection for consultant frameworks

detect_consultant_requirements() {
    local ISSUES=0

    echo "🔍 Checking Consultant Framework Requirements..."

    # 1. Check Python and packages
    if command -v python3 &>/dev/null; then
        echo "✅ Python3 found"

        # Check required packages
        for package in pandas openpyxl xlsxwriter python-pptx; do
            if python3 -c "import $package" 2>/dev/null; then
                echo "  ✅ Package: $package"
            else
                echo "  ❌ Missing: $package"
                ((ISSUES++))
            fi
        done
    else
        echo "❌ Python3 not found (required for Office consultants)"
        ((ISSUES++))
    fi

    # 2. Check MCP Claude API configuration
    if [ -f "$HOME/GitHub/claude-projects/.mcp.json" ]; then
        if grep -q "claude-api" "$HOME/GitHub/claude-projects/.mcp.json"; then
            echo "✅ MCP Claude API configured"
        else
            echo "❌ MCP Claude API not configured"
            ((ISSUES++))
        fi
    else
        echo "❌ MCP configuration missing"
        ((ISSUES++))
    fi

    # 3. Check Claude API key
    if [ -n "$CLAUDE_API_KEY" ] || [ -f "$HOME/.claude/config.json" ]; then
        echo "✅ Claude API credentials available"
    else
        echo "⚠️ Claude API key not set (required for consultants)"
        ((ISSUES++))
    fi

    # 4. Check Node.js (alternative to Python)
    if command -v node &>/dev/null; then
        echo "✅ Node.js found (alternative for Office generation)"
    fi

    return $ISSUES
}
```

## MCP Server Installation

### Automated MCP Setup

```bash
#!/bin/bash
# mcp-setup.sh - Configure MCP servers for consultants

setup_mcp_servers() {
    local BASE_DIR="$HOME/GitHub/claude-projects"

    echo "🔧 Setting up MCP servers for consultants..."

    # 1. Install MCP Claude API server
    cd "$BASE_DIR"
    npm install @modelcontextprotocol/server-claude-api

    # 2. Create MCP configuration
    cat > "$BASE_DIR/.mcp.json" << 'EOF'
{
  "servers": {
    "claude-api": {
      "command": "node",
      "args": ["./node_modules/@modelcontextprotocol/server-claude-api/dist/index.js"],
      "env": {
        "CLAUDE_API_KEY": "${CLAUDE_API_KEY}"
      }
    },
    "filesystem": {
      "command": "npx",
      "args": ["@modelcontextprotocol/server-filesystem", "./"],
      "env": {}
    }
  }
}
EOF

    # 3. Configure environment
    if [ ! -f "$HOME/.claude/.env" ]; then
        echo "Creating Claude environment file..."
        mkdir -p "$HOME/.claude"
        echo "# Add your Claude API key here" > "$HOME/.claude/.env"
        echo "CLAUDE_API_KEY=your-api-key-here" >> "$HOME/.claude/.env"
        echo "⚠️ Please add your Claude API key to $HOME/.claude/.env"
    fi

    echo "✅ MCP servers configured"
}
```

## Python Environment Setup

```bash
#!/bin/bash
# python-office-setup.sh - Setup Python for Office consultants

setup_python_office_tools() {
    echo "🐍 Setting up Python Office tools..."

    # 1. Check Python version
    if ! python3 --version | grep -E "3\.(9|10|11|12)" &>/dev/null; then
        echo "⚠️ Python 3.9+ recommended"
    fi

    # 2. Create virtual environment
    python3 -m venv "$HOME/GitHub/claude-projects/.venv"
    source "$HOME/GitHub/claude-projects/.venv/bin/activate"

    # 3. Install required packages
    pip install --upgrade pip
    pip install \
        pandas \
        openpyxl \
        xlsxwriter \
        python-pptx \
        pillow \
        matplotlib \
        numpy

    # 4. Create activation script
    cat > "$HOME/GitHub/claude-projects/activate-office-env.sh" << 'EOF'
#!/bin/bash
source "$HOME/GitHub/claude-projects/.venv/bin/activate"
export PYTHONPATH="$HOME/GitHub/claude-projects:$PYTHONPATH"
echo "✅ Office tools environment activated"
EOF

    chmod +x "$HOME/GitHub/claude-projects/activate-office-env.sh"

    echo "✅ Python Office tools installed"
    echo "ℹ️ Run 'source activate-office-env.sh' to activate"
}
```

## Template Installation

```bash
#!/bin/bash
# template-setup.sh - Install Office templates

install_office_templates() {
    local TEMPLATE_DIR="$HOME/GitHub/claude-projects/.claude/templates"

    echo "📄 Installing Office templates..."

    # Create template directories
    mkdir -p "$TEMPLATE_DIR"/{powerpoint,excel}

    # Download or create default templates
    # (In real implementation, these would be downloaded from the repository)

    # Create placeholder templates
    touch "$TEMPLATE_DIR/powerpoint/mckinsey-pyramid.pptx"
    touch "$TEMPLATE_DIR/excel/financial-model.xlsx"

    echo "✅ Template directories created"
    echo "ℹ️ Add your templates to $TEMPLATE_DIR"
}
```

## Installation Flow Update

### Enhanced Installation for Consultants

```bash
# In main install.sh, add consultant detection:

echo "🔍 Checking for Consultant Framework requirements..."

read -p "Do you want to install Office consultant support? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    # Install consultant requirements
    setup_mcp_servers
    setup_python_office_tools
    install_office_templates

    # Verify installation
    detect_consultant_requirements

    echo "✅ Consultant frameworks ready"
else
    echo "ℹ️ Skipping consultant setup (can be added later)"
fi
```

## Configuration Files

### 1. Consultant Settings

```json
// .claude/settings.json addition
{
  "consultants": {
    "excel": {
      "enabled": true,
      "python_env": ".venv",
      "default_templates": ".claude/templates/excel"
    },
    "slides": {
      "enabled": true,
      "python_env": ".venv",
      "default_templates": ".claude/templates/powerpoint",
      "methodology": "mckinsey-pyramid"
    }
  },
  "mcp_servers": {
    "claude_api": {
      "enabled": true,
      "auto_start": true
    }
  }
}
```

### 2. Environment Variables

```bash
# .env file for consultants
CLAUDE_API_KEY=sk-ant-...
CLAUDE_WEB_URL=https://claude.ai
OFFICE_TEMPLATES=$HOME/GitHub/claude-projects/.claude/templates
PYTHON_ENV=$HOME/GitHub/claude-projects/.venv
```

## Verification Checklist

### Consultant Framework Ready When:

- [ ] Python 3.9+ installed
- [ ] Required Python packages installed
- [ ] MCP Claude API server configured
- [ ] Claude API key set
- [ ] Template directories created
- [ ] .mcp.json configured
- [ ] Virtual environment activated
- [ ] Settings.json updated

## Troubleshooting

### Common Issues

| Issue | Solution |
|-------|----------|
| "mcp__claude-api__send-message not found" | Configure MCP server in .mcp.json |
| "No Claude API key" | Set CLAUDE_API_KEY in environment |
| "Python packages missing" | Run setup_python_office_tools() |
| "Templates not found" | Create .claude/templates directory |
| "MCP server fails to start" | Check Node.js and npm installation |

## Optional Enhancements

### 1. Docker Container

For consistent environment:
```dockerfile
FROM python:3.11
RUN pip install pandas openpyxl xlsxwriter python-pptx
WORKDIR /claude-projects
```

### 2. Cloud Integration

For cloud-based Office generation:
- Microsoft Graph API setup
- Google Workspace API configuration
- Cloud storage integration

### 3. CI/CD Pipeline

For automated testing:
- Excel generation tests
- PowerPoint creation tests
- Template validation