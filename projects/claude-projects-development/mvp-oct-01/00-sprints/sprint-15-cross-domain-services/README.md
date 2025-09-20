# Sprint 15: Cross-Domain Service Architecture

**Sprint ID**: sprint-15-cross-domain-services
**Started**: 2025-09-16
**Status**: Active - Architecture Phase

## Problem Statement

Current domain integration relies on copying assets between domains (DEPENDENCIES.json pattern), which leads to:
- Asset duplication across domains
- No true service leveraging between domains
- Inability to request work in another domain's specialized area
- No standardized way to share results between domains

## Sprint Goals

1. **Design Cross-Domain Service Architecture**
   - Enable domains to request services from other domains
   - Eliminate need for asset copying
   - Create true domain specialization and leveraging

2. **Create Request/Response Mechanism**
   - Standardized way for domains to request work
   - Async execution in provider domain
   - Result delivery to requester domain

3. **Implement Shared Workspace Pattern**
   - Domain-neutral location for cross-domain results
   - Proper access control and cleanup
   - Metadata and provenance tracking

4. **Build Orchestration Layer**
   - Commands for service requests
   - Status tracking and monitoring
   - Signal-based completion notification

## Example Use Case

Lean-canvas domain needs deep market research:
1. Lean-canvas creates service request in deep-research domain
2. Deep-research executes research project in its own space
3. Results delivered to shared workspace
4. Lean-canvas retrieves and integrates results
5. No agent copying, true domain leveraging

## Deliverables

### Phase 1: Architecture (Current)
- [ ] Service contract specification
- [ ] Request/response protocol design
- [ ] Shared workspace architecture
- [ ] Integration patterns documentation

### Phase 2: Operations
- [ ] Service discovery mechanism
- [ ] Request routing system
- [ ] Result delivery protocol
- [ ] Status tracking system

### Phase 3: Implementation
- [ ] Core orchestration commands
- [ ] Service provider templates
- [ ] Consumer integration guides
- [ ] Migration plan from DEPENDENCIES.json

## Success Criteria

1. Domains can request services without copying assets
2. Clear separation of concerns between domains
3. Efficient resource utilization
4. Traceable service requests and deliveries
5. Backward compatibility with existing patterns

## Technical Constraints

- Must work within Claude Code's file system limitations
- No direct agent-to-agent communication
- Signal files for async coordination
- Respect domain isolation principles