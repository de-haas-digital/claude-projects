# Domain Distribution Correction Plan

## Critical Finding

Deep-research agents are currently in the WRONG domain directory!

### Current (INCORRECT) State
```
projects/claude-projects-development/.claude/agents/
├── claude-projects-*.md (5 files) ✓ CORRECT
└── deep-research-*.md (9 files) ❌ WRONG DOMAIN!
```

### Target (CORRECT) State
```
projects/claude-projects-development/.claude/agents/
└── claude-projects-*.md (5 files) ✓ Domain-specific

projects/deep-research/.claude/agents/
└── deep-research-*.md (9 files) ✓ Domain-specific
```

## Distribution Rules

Each domain should ONLY contain:
1. **Its own domain-specific agents** (matching domain prefix)
2. **Universal agents** (if any - none currently identified)

## Correction Steps

### Step 1: Create deep-research domain structure
```bash
mkdir -p ../../deep-research/.claude/agents
```

### Step 2: Move deep-research agents to correct domain
```bash
mv .claude/agents/deep-research-*.md ../../deep-research/.claude/agents/
mv .claude/agents/deep-research-executor-schema.json ../../deep-research/.claude/agents/
```

### Step 3: Update domain metadata in correct location
Add to each deep-research agent in their proper domain:
```yaml
domain: deep-research
distribution: domain-specific
context: distributed
version: 1.0
```

### Step 4: Verify distribution
- claude-projects-development domain contains ONLY claude-projects-* agents
- deep-research domain contains ONLY deep-research-* agents

## Why This Matters

1. **Domain Isolation**: Each domain operates independently with its own components
2. **Distribution Clarity**: Clear separation for repository synchronization
3. **Operational Context**: Agents know they're in distributed `.claude/` directories
4. **Framework Compliance**: Aligns with the distributed architecture model