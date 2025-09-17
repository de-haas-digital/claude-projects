---
name: workspace:init
description: Initialize user workspace from template (minimal documentation)
type: command
category: workspace
---

# User Workspace Initialization Command

## Purpose
Initialize a user's private workspace from the my-claude-projects template, following the Sprint 38 Two-Repository Documentation Architecture principle of minimal user workspace documentation.

## Command Definition

```yaml
name: workspace:init
description: Initialize user workspace from template
repository_target: my-claude-projects (user template)
architecture_model: user_workspace_minimal

workflow:
  phase_1_setup:
    - copy_template_structure
    - create_minimal_readme
    - setup_basic_directories
    - configure_user_ownership_messaging
  
  phase_2_customization:
    - provide_customization_guidance
    - link_to_framework_documentation
    - setup_private_workspace_patterns
    - emphasize_user_control
    
  phase_3_validation:
    - verify_workspace_structure
    - test_framework_integration_links
    - validate_user_privacy
    - confirm_minimal_documentation

minimal_documentation_scope: |
  CRITICAL: User workspaces get MINIMAL documentation only:
  - Basic README explaining workspace purpose
  - Links to framework documentation for guidance
  - Clear messaging about user ownership and customization
  - NO framework documentation in user workspace

architecture_rules: |
  - Workspace is private and user-controlled
  - Framework documentation stays in framework repository
  - Users customize structure for their needs
  - Minimal documentation respects user privacy
```

## Usage Examples

### Initialize New User Workspace
```bash
# Create new user workspace
workspace:init --user=new --location=~/my-claude-projects

# Initialize with specific domain focus
workspace:init --domain=business-analysis --template=basic

# Setup collaborative workspace (still private to team)
workspace:init --team=true --shared-folder=true
```

## Expected Outputs

### Minimal Workspace Structure
```
my-claude-projects/
├── README.md                  # Minimal: "This is YOUR workspace"
├── projects/                  # Empty: User creates domain projects here
│   └── .gitkeep              # Keep directory structure
├── .claude/                   # Optional: User customizations
│   ├── output-styles/        # User's custom styles
│   ├── agents/               # User's custom agents  
│   └── settings.local.json   # User's configuration overrides
└── .obsidian/                # Optional: User's presentation preferences
    └── workspace.json        # User's obsidian setup
```

### Minimal README Content
```markdown
# My claude-projects Workspace
**This is YOUR private workspace - customize it for your needs!**

## Getting Started
1. This workspace is based on the claude-projects template
2. Customize the structure to match your workflows
3. See [Framework Documentation](https://github.com/claude-projects/framework) for usage guidance

## Structure
- `projects/` - Your domain-specific projects go here
- `.claude/` - Your custom output-styles, agents, commands (optional)
- `.obsidian/` - Your presentation preferences (optional)

## Next Steps
- [Framework Documentation](https://github.com/claude-projects/framework/docs/) - Learn framework capabilities
- [Examples](https://github.com/claude-projects/framework/docs/examples/) - See real implementations
- [Community](https://github.com/claude-projects/framework/docs/contributing/) - Connect with other users

---
**Remember**: This is your private workspace. Organize it however works best for you!
```

## Architecture Compliance

### User Privacy Protection
- **No Framework Documentation**: Workspace contains NO framework docs
- **User Ownership**: Clear messaging about user control and customization
- **Privacy Respect**: Minimal documentation doesn't impose structure
- **Framework Separation**: All guidance via links to framework repository

### Template Purpose
- **Starting Point**: Clean structure for users to build upon
- **Customization Encouraged**: Users modify to fit their needs
- **Framework Independence**: Can work with framework updates
- **Private Control**: User decides on organization and content

## Success Metrics

### User Workspace Success
- Workspace creation success: > 95%
- User customization rate: Track workspace diversity
- Framework update compatibility: Maintain across updates
- User satisfaction: Workspace meets individual needs

### Architecture Compliance
- No framework documentation in user workspaces: 100%
- User privacy maintained: Complete separation
- Framework links functional: All external links work
- Template evolution: Improves with user feedback

## Quality Standards

### Minimal Documentation Principles
- **Brief and Clear**: Essential information only
- **User-Focused**: Emphasizes user ownership and control
- **External Links**: Points to framework docs for guidance
- **Customization Friendly**: Doesn't impose rigid structure

### Template Quality
- **Clean Structure**: Provides useful starting organization
- **Framework Integration**: Links work correctly
- **Update Resilient**: Survives framework updates
- **User Adaptable**: Easy for users to modify

## Integration Hooks

### Pre-Initialization Validation
- Template structure verification
- Framework link validation
- User privacy compliance check

### Post-Initialization Quality Gates
- Minimal documentation compliance
- Framework integration link testing
- User customization capability verification
- Privacy protection confirmation

### User Support Integration
- Framework documentation accessibility
- Community resource connections
- Update notification system
- Customization guidance availability

---

**Architecture**: Sprint 38 Two-Repository Documentation Model
**Repository**: User Workspace Template (Minimal)
**Principle**: Minimal documentation, maximum user privacy and control