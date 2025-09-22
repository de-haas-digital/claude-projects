# Repository Naming Strategy

## Single Repository Phase (Current)

**Repository Name**: `claude-projects`
- Clean, simple, memorable
- No suffixes needed when everything is in one place
- Clear indication this is the main/core repository

**Repository Contents**:
- Framework components (root .claude/)
- Builder tools (projects/claude-projects-development/)
- Domain projects (projects/*/
- All documentation and operational tools

## Multi-Repository Phase (Future)

When ready to split into multiple repositories:

### Main Repository
**Name**: `claude-projects`
- Keeps the original simple name
- Contains core framework components
- Public repository
- What users clone to get started

### Development Repository
**Name**: `claude-projects-development`
- Matches the actual domain name (claude-projects-development)
- Contains development/builder tools and infrastructure
- Private repository (typically)
- For framework developers and maintainers

### Projects Repository
**Name**: `claude-projects-projects`
- Contains all domain projects (projects/* directory)
- Consistent naming pattern
- Clear indication these are project implementations
- Private repository (typically)

**Alternative**: Individual project repos (if needed later)
- `claude-projects-research`
- `claude-projects-office`
- `claude-projects-prototyping`
- More granular control per domain

## Benefits of This Naming

1. **Hierarchical Clarity**: Base name shows relationship
2. **Discoverability**: All repos start with `claude-projects`
3. **Simplicity First**: Main repo has simplest name
4. **Future-Proof**: Easy to add new `claude-projects-*` repos
5. **Self-Documenting**: Names clearly indicate purpose

## Git Remote Configuration

### Current (Single Repo)
```bash
origin: github.com/yourusername/claude-projects.git
```

### Future (Multi Repo)
```bash
origin: github.com/yourusername/claude-projects.git
development: github.com/yourusername/claude-projects-development.git
projects: github.com/yourusername/claude-projects-projects.git
```

## Migration Path

1. **Now**: Create/rename repo to `claude-projects`
2. **Future Phase 1**: Create `claude-projects-development`, distribute development/builder assets
3. **Future Phase 2**: Create `claude-projects-projects`, distribute project assets
4. **Optional**: Split projects into individual domain repos if needed

## Implementation Notes

- No changes needed to local directory names
- Only git repository names change
- MANIFEST files already support this structure
- Distribution engine can handle the split when ready