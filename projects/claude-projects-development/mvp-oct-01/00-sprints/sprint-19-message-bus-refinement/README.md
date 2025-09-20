# Sprint 19: Message Bus Architecture Refinement

**Sprint Goal**: Refine the message bus architecture to enable domain-to-domain communication with automatic Claude Code spawning and phase blocking.

## Critical Issues to Address

### 1. Hook Path Resolution Error
```
PreToolUse:Write [$PWD/.claude/hooks/pre-framework-approval-enforcement.sh]
failed with non-blocking status code 127: /bin/sh:
/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp/00-sprints/.claude/hooks/pre-framework-approval-enforcement.sh: No such file or directory
```

**Problem**: Hooks are being looked for in the working directory instead of the domain's .claude directory.
**Solution**: Hooks should resolve from `/Users/stephan/GitHub/claude-projects/projects/{domain}/.claude/hooks/`

### 2. Project Selection Issue
**Problem**: System defaults to `mvp` instead of asking which project when multiple exist.
**Solution**: Implement project selection logic or use most recent project (`mvp-oct-01`).

## Message Bus Architecture

### Core Requirements

1. **Message Routing**
   - Sender specifies: target domain, output-style, project name
   - Message bus routes to appropriate domain
   - Creates structured message in `.message-bus/queue/`

2. **Response Format**
   - Target domain returns: project name, sprint name, status
   - Response placed in `.message-bus/responses/`
   - Includes completion timestamp

3. **Automation**
   - Message bus spawns headless Claude Code
   - Uses Obsidian terminal for execution
   - Passes message and parameters to output-style

4. **Phase Blocking**
   - Sender creates blocker: "waiting for message"
   - Blocker includes timeout and retry logic
   - Resolution triggered by response file

### Technical Components

#### Message Format
```json
{
  "id": "unique-message-id",
  "from": {
    "domain": "lean-canvas",
    "project": "project-name",
    "sprint": "sprint-number"
  },
  "to": {
    "domain": "deep-research",
    "output_style": "deep-research",
    "project": "target-project"
  },
  "message": {
    "type": "research_request",
    "payload": {},
    "parameters": {}
  },
  "timestamp": "ISO-8601",
  "timeout": 3600
}
```

#### Response Format
```json
{
  "id": "unique-response-id",
  "request_id": "original-message-id",
  "from": {
    "domain": "deep-research",
    "project": "project-name",
    "sprint": "sprint-03-research-task"
  },
  "status": "completed",
  "result": {},
  "timestamp": "ISO-8601"
}
```

#### Queue Structure
```
.message-bus/
├── queue/
│   ├── pending/      # New messages
│   ├── processing/   # Currently being processed
│   └── completed/    # Processed messages
├── responses/        # Response messages
├── locks/           # Process locks
└── logs/           # Execution logs
```

### Implementation Phases

#### Phase 1: Protocol Design
- Define message and response formats
- Create queue directory structure
- Document API specifications

#### Phase 2: Sender Implementation
- Create message composition functions
- Implement phase blocker mechanism
- Add timeout and retry logic

#### Phase 3: Receiver Implementation
- Create message processor
- Implement Claude Code spawning
- Add response generation

#### Phase 4: Integration
- Test lean-canvas to deep-research flow
- Implement error handling
- Add monitoring and logging

## Deliverables

1. **Protocol Specification** (`01-architecture/message-bus-protocol.md`)
2. **Sender Pattern** (`01-architecture/sender-implementation.md`)
3. **Receiver Pattern** (`01-architecture/receiver-implementation.md`)
4. **Blocker Mechanism** (`02-operations/blocker-resolution.sh`)
5. **Spawning Script** (`02-operations/spawn-claude-code.sh`)
6. **Test Suite** (`99-artifacts/test-message-flow.sh`)

## Success Criteria

- [ ] Hook path resolution works correctly from domain directories
- [ ] Project selection respects mvp-oct-01 preference
- [ ] Lean-canvas can send structured messages
- [ ] Messages route to correct domain/output-style
- [ ] Headless Claude Code spawns with parameters
- [ ] Phase blocker prevents progression until response
- [ ] Response includes project and sprint information
- [ ] Blocker resolves automatically on response
- [ ] Error handling for timeouts and failures
- [ ] Complete round-trip tested and documented