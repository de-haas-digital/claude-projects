# Sprint 31: Communication Domain Improvements

**Sprint ID**: sprint-31-communication-improvements
**Start Date**: 2025-09-18
**Domain**: Communication (Private Builder)
**Purpose**: Fix and enhance the communication domain created in Sprint 29

## Sprint Goals

1. **Component Organization**: Relocate misplaced hooks and commands to proper domain location
2. **MCP Configuration**: Add claude-api server configuration for communication domain
3. **Documentation Delivery**: Fix docs vs DOCUMENTATION path issue
4. **Validation**: Ensure all components pass validation checks

## Identified Issues

### 1. Component Misplacement
- Hooks are in `/.claude/hooks/` instead of `/projects/communication/.claude/hooks/`
- Commands are in `/.claude/commands/` instead of `/projects/communication/.claude/commands/`
- Agents and output-styles were manually moved (already fixed)

### 2. Missing MCP Configuration
- Communication domain lacks `.mcp.json` with claude-api server
- Should match deep-research domain configuration

### 3. Documentation Path Issue
- System creates DOCUMENTATION/ instead of docs/
- Need to update templates and configuration

### 4. Doctor Command Issues
- Configuration errors reported
- Timeout when running doctor command

## Deliverables

1. **Relocated Components**
   - All hooks moved to communication project
   - All commands moved to communication project
   - Proper MANIFEST.md configuration

2. **MCP Configuration**
   - `.mcp.json` file with claude-api server
   - Matching deep-research capabilities

3. **Fixed Documentation Path**
   - Updated templates to use /docs
   - Configuration adjustments

4. **Validated System**
   - All components pass validation
   - Doctor command runs successfully

## Architecture Notes

Communication domain is part of the private builder ecosystem, used for:
- Documenting the Claude Projects framework
- Generating communication materials
- Managing messaging and content strategy
- Supporting framework evangelization

## Status

- [x] Sprint initialized
- [ ] Components relocated
- [ ] MCP configured
- [ ] Documentation path fixed
- [ ] Validation complete