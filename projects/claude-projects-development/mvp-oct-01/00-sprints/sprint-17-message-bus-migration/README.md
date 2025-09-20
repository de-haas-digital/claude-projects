# Sprint 17: Message Bus Migration

**Sprint ID**: sprint-17-message-bus-migration
**Started**: 2025-09-16
**Status**: Active - Planning Phase
**Dependency**: Sprint 15 (cross-domain-services)

## Sprint Goals

Migrate the cross-domain integration from the current DEPENDENCIES.json pattern (asset copying) to the new message bus architecture, including necessary changes to claude-terminal and both consumer/provider domains.

## Migration Scope

### 1. Claude-Terminal Updates
- Add message bus awareness to terminal switching
- Remove dependency resolution code
- Add service request/response commands
- Update domain switching to check for pending requests

### 2. Domain-Specific Changes
- Remove DEPENDENCIES.json files
- Add service consumption configuration
- Update agents to use service requests instead of local imports
- Create provider-side service handlers

### 3. Infrastructure Setup
- Ensure .message-bus directory exists
- Register services in registry.json
- Set up monitoring hooks
- Configure cleanup routines

## Affected Domains

### Primary Migration Targets
1. **lean-canvas** (consumer) → Remove deep-research agent copies
2. **deep-research** (provider) → Expose services via message bus

### Secondary Updates
3. **app-prototyping** → Prepare for future service consumption
4. **claude-projects-development** → Framework tooling updates

## Migration Strategy

### Phase 1: Parallel Operation
- Keep DEPENDENCIES.json working
- Add message bus alongside
- Test with volunteer domains
- Validate functionality

### Phase 2: Gradual Cutover
- Migrate lean-canvas first
- Monitor for issues
- Update documentation
- Train users

### Phase 3: Deprecation
- Remove DEPENDENCIES.json support
- Clean up copied assets
- Archive old patterns
- Full message bus operation

## Success Criteria

1. **Functional**: Lean-canvas can request deep-research services without copying agents
2. **Performance**: Service requests complete within SLA
3. **Reliability**: No lost requests or responses
4. **Usability**: Simple commands for users
5. **Compatibility**: Existing workflows continue to function

## Risk Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Terminal crashes during request | High | Persistent message files, recovery on restart |
| Message bus congestion | Medium | Request throttling, queue management |
| Domain unavailable | Medium | Timeout handling, retry logic |
| User confusion | Low | Clear documentation, training |
| Rollback needed | High | Keep DEPENDENCIES.json as fallback |

## Deliverables

### Planning Phase (Current)
- [ ] Complete migration plan
- [ ] Terminal update specifications
- [ ] Domain change requirements
- [ ] Testing strategy

### Implementation Phase
- [ ] Claude-terminal patches
- [ ] Domain configurations
- [ ] Command implementations
- [ ] Hook installations

### Validation Phase
- [ ] End-to-end testing
- [ ] Performance validation
- [ ] User acceptance testing
- [ ] Documentation updates

## Timeline

- **Day 1-2**: Planning and design
- **Day 3-4**: Terminal updates
- **Day 5-6**: Domain migrations
- **Day 7**: Testing and validation
- **Week 2**: Production rollout

## Dependencies

- Sprint 15 artifacts (message bus implementation)
- Access to claude-terminal codebase
- Test environments for both domains
- User communication channels