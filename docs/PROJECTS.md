# Claude Projects Examples

Curated example projects demonstrating the Claude Projects framework capabilities across different domains.

## Prerequisites

- Claude Projects Framework installed at `~/GitHub/claude-projects/`
- GitHub access to this private repository
- Recommended: Builder tools installed

## Quick Installation with Claude Code

After cloning this repository:
> "Install the claude-projects example projects"

Claude will add these examples to your `projects/` directory without disturbing your existing projects.

## Included Examples

### Deep Research Domain
- **literature-review/** - Academic paper analysis with citations
- **market-analysis/** - Comprehensive market research project
- **tech-evaluation/** - Technology stack evaluation

### App Prototyping Domain
- **saas-mvp/** - SaaS application MVP
- **mobile-app/** - React Native mobile application
- **api-service/** - RESTful API with documentation

### Lean Canvas Domain
- **startup-validation/** - Business model validation
- **product-market-fit/** - PMF analysis project

### Claude Projects Development
- **framework-extension/** - Example framework enhancement
- **domain-creation/** - Creating a new domain

## Project Structure

Each example follows the standard structure:

```
example-project/
├── 00-sprints/               # Sprint execution
│   └── sprint-1-{goal}/     # Completed sprint
│       ├── README.md         # Sprint documentation
│       ├── 01-{phase}/       # Phase deliverables
│       └── 99-artifacts/     # Sprint outputs
├── 00-pm/                    # Project management
│   ├── 01-status.md         # Project status
│   └── 02-roadmap.md        # Project roadmap
├── 99-research/              # Research materials
└── README.md                 # Project overview
```

## Using Examples

### 1. Explore Examples

```bash
cd ~/GitHub/claude-projects/projects
ls deep-research/
ls app-prototyping/
```

### 2. Learn from Sprints

Each sprint demonstrates:
- Proper sprint structure
- Phase organization
- Artifact creation
- Documentation standards

### 3. Copy for Your Projects

```bash
# Use an example as template
cp -r deep-research/literature-review my-research-project
cd my-research-project
# Modify for your needs
```

## Best Practices Demonstrated

- **Sprint Planning**: How to structure sprints effectively
- **Documentation**: Comprehensive project documentation
- **Artifact Organization**: Output management
- **Workflow Patterns**: Domain-specific methodologies
- **Tool Integration**: Using agents and hooks

## Contributing Examples

To contribute new examples:

1. Create project in appropriate domain
2. Follow framework standards
3. Include complete documentation
4. Ensure reproducibility
5. Submit PR with description

### Example Quality Checklist

- [ ] Clear README with purpose and outcomes
- [ ] At least one completed sprint
- [ ] Proper directory structure
- [ ] Meaningful artifacts
- [ ] Reproducible workflow

## Learning Path

### For Beginners
1. Start with `lean-canvas/startup-validation`
2. Review sprint structure and documentation
3. Try recreating with your own idea

### For Developers
1. Explore `app-prototyping/saas-mvp`
2. Study the development workflow
3. Examine test integration

### For Researchers
1. Review `deep-research/literature-review`
2. Understand citation management
3. Learn synthesis techniques

### For Builders
1. Study `claude-projects-development/domain-creation`
2. Understand meta-architecture
3. Create your own domain

## Support

- Questions: Open issue in projects repository
- Improvements: Submit PRs with enhancements
- New Examples: Follow contribution guidelines

---

<!--
INSTRUCTIONS FOR CLAUDE CODE:

When user asks to install example projects:

1. VERIFY FRAMEWORK:
   - Check ~/GitHub/claude-projects exists
   - Verify projects/ directory exists

2. COPY EXAMPLES:
   - Copy each domain directory to projects/
   - Preserve existing user projects
   - Don't overwrite if exists
   - Copy this README.md to ~/GitHub/claude-projects/docs/PROJECTS.md
   - Create docs/ directory if it doesn't exist

3. ADD REMOTE:
   - Add projects remote to git
   - git remote add projects https://github.com/claude-projects/projects

4. INFORM USER:
   - List installed examples
   - Suggest exploring specific examples
   - Mention learning path

IMPORTANT:
- These are EXAMPLES, not templates to overwrite
- Install alongside user's existing projects
- Each example is self-contained
- Preserve user's work
-->