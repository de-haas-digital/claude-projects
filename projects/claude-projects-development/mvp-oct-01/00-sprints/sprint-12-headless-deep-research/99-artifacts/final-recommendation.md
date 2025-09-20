# Sprint 12: Final Recommendation

## Executive Summary

After analyzing headless execution vs message bus architectures for deep-research, the sprint reveals we need **BOTH** approaches depending on the calling context.

## Key Findings

### 1. Output-Style Loading Requirement
- Claude Code loads output-styles from current directory's `.claude/`
- Must execute from domain directory for proper style loading
- This constraint affects all architectural decisions

### 2. The Waiting Problem
- Direct users can wait hours (via tmux/screen)
- Subagents CANNOT block for hours
- Context determines acceptable wait time

### 3. Architecture Matrix

| Use Case | Architecture | Implementation | Complexity |
|----------|-------------|---------------|------------|
| User direct research | Direct headless | Simple bash script | Low |
| CI/CD pipeline | Direct headless | Simple bash script | Low |
| Subagent service call | Message bus + spawn | Async queue + processor | Medium |
| Cross-domain service | Message bus + spawn | Full service mesh | High |

## Recommended Implementation

### Phase 1: Direct Headless (1 day)
Create simple script for user-initiated research:
```bash
#!/bin/bash
cd /projects/deep-research
claude -p "Research: $1" --output-format stream-json
```

### Phase 2: Message Bus for Agents (3 days)
Implement async service architecture:
- Request/response queue
- Domain-aware spawning
- Status checking commands
- Result retrieval

### Phase 3: Context Detection (1 day)
Smart wrapper that chooses approach:
- Detect if called from subagent
- Route to appropriate implementation
- Provide unified interface

## Technical Architecture

### For Direct Execution
```
User → Bash Script → Claude (in domain dir) → Wait → Results
```

### For Service Calls
```
Subagent → Message Bus → Spawn Process → Claude (in domain dir) → Async Results
```

## Benefits of Hybrid Approach

1. **Simplicity where possible** - Direct execution for users
2. **Async where necessary** - Message bus for agents
3. **Proper output-style loading** - Both execute in domain directory
4. **Flexible scaling** - Can handle both patterns
5. **User choice** - Options for different preferences

## Implementation Priority

1. **Start with direct headless** - Immediate value for users
2. **Add message bus later** - Only when agent integration needed
3. **Don't over-engineer** - Use simplest solution that works

## Conclusion

The sprint successfully identified that:
- "Just wait" works perfectly for direct user execution
- Message bus is essential for subagent service calls
- Both approaches can coexist peacefully
- Context should determine architecture

**Final Answer**: Implement both, but start with direct headless for immediate value.