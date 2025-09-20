# Architecture Approval Gate (REVISED)

## Sprint 12: Message Bus Architecture for Cross-Domain Services

### Critical Insight Addressed

**You were right!** The original design missed that each domain runs in a **separate terminal process** spawned by claude-terminal. The revised architecture embraces this constraint.

### Revised Architecture: Message Bus Pattern

**Core Innovation**: A simple file-based message bus that coordinates between isolated terminal processes.

```
Terminal 1 (lean-canvas)  ←→  MESSAGE BUS  ←→  Terminal 2 (deep-research)
                               ↓         ↑
                            Requests  Responses
```

### Simplified Components

#### 1. Message Bus (.message-bus/)
```
.message-bus/
├── requests/       # Service requests
├── responses/      # Completion notices
├── signals/        # Events
└── registry.json   # Service catalog
```

#### 2. Direct File Access
- Terminals can READ from any domain
- Terminals WRITE to their own domain
- Results stay in provider domain (no copying!)

#### 3. Async Handling
- Polling loops for request monitoring
- Lock files prevent double-processing
- Signals for completion notification

### Example Flow (Revised)

```bash
# Terminal 1: Lean-Canvas
/request-service market-research
→ Writes: .message-bus/requests/req-001.json

# Terminal 2: Deep-Research (polling)
[Detects new request]
→ Claims: req-001.lock
→ Executes: IN deep-research domain
→ Writes results: projects/deep-research/services/req-001/
→ Writes: .message-bus/responses/req-001.json

# Terminal 1: Lean-Canvas
/retrieve-results req-001
→ Reads response location
→ Copies: FROM deep-research/services/req-001/ TO local
```

### Key Improvements

1. **Terminal-Aware**: Designed for multi-process reality
2. **Simpler**: No complex shared workspace needed
3. **Direct Access**: Leverage filesystem visibility
4. **Lock-Based**: Prevents race conditions
5. **Async-Native**: Built for background processing

### What This Solves

- ❌ **Old**: Copy agents between domains (duplicate, sync issues)
- ✅ **New**: Request services via message bus (clean, async, no duplication)

### Implementation Simplicity

- Day 1: Message bus structure + locks
- Day 2: Basic commands
- Day 3: Polling/monitoring
- Day 4: Polish & error handling

Total: **4 days** vs original 4 weeks!

### Decision Required

**APPROVAL GATE**: The revised message bus architecture:

1. **APPROVE**: Simple, terminal-aware design ready for implementation
2. **REVISE**: Specific concerns about message bus pattern
3. **REJECT**: Fundamental issues with approach

### Key Questions Resolved

✓ Terminal isolation handled via message bus
✓ Async completion via polling/signals
✓ Direct file access for results
✓ Simple lock mechanism for claiming
✓ No complex coordination needed

### Next Steps (if approved)

1. Create .message-bus structure
2. Implement request/response protocol
3. Build consumer commands
4. Add provider monitoring
5. Test lean-canvas ↔ deep-research flow

---

**This is much cleaner! Awaiting your decision...**