# Architecture Approval Gate

## Sprint 12: Cross-Domain Service Architecture

### Executive Summary

Designed a **service-oriented architecture** that enables domains to leverage each other's capabilities without copying assets. This solves the current inefficiency where domains import entire agents instead of requesting services.

### Core Innovation

**From**: Copying agents between domains (static, duplicative)
**To**: Requesting services from domains (dynamic, efficient)

### Architecture Components

#### 1. Service Contracts (.claude/services/)
- Domains publish what services they offer
- Standardized request/response schemas
- Clear SLAs and capabilities

#### 2. Request/Response Protocol
- Async file-based communication
- Request queue in provider domain
- Status tracking and signals

#### 3. Shared Workspace (.shared/)
- Domain-neutral result delivery
- Managed lifecycle and cleanup
- Metadata preservation

#### 4. Orchestration Commands
- `/request-service` - Submit requests
- `/check-request` - Monitor status
- `/retrieve-results` - Get deliverables
- `/list-services` - Discover capabilities

### Example Flow

```
Lean-Canvas: "I need deep market research"
     ↓
/request-service deep-market-research
     ↓
Deep-Research: Executes in its domain with its agents
     ↓
Results delivered to .shared/
     ↓
Lean-Canvas: /retrieve-results
```

### Key Benefits

1. **No Duplication**: Agents stay in their domains
2. **Always Current**: No sync issues
3. **True Specialization**: Each domain focuses on core competency
4. **Clean Interfaces**: Service contracts, not implementation details
5. **Scalable**: Easy to add new services

### Migration Path

- Keep DEPENDENCIES.json for backward compatibility
- Gradual service adoption
- Domain by domain migration
- Full deprecation after stability

### Decision Required

**APPROVAL GATE**: Please review the architecture and choose:

1. **APPROVE**: Proceed to implementation phase
2. **REVISE**: Request specific changes
3. **REJECT**: Stop sprint and document reasons

### Questions for Consideration

1. Does this solve the integration efficiency problem?
2. Is the async file-based approach appropriate?
3. Are the commands intuitive for users?
4. Is the migration path reasonable?
5. Any concerns about the shared workspace pattern?

### Next Steps (if approved)

1. Build core infrastructure
2. Implement orchestration commands
3. Test with lean-canvas ↔ deep-research
4. Create provider-side automation
5. Document and train users

---

**Awaiting your decision to proceed...**