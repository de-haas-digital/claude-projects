# Workflow Integration Analysis

## Claude Projects Builder 5-Phase Workflow

### Pre-Phase: PROJECT SETUP
**Expected Hooks:**
- `pre-framework-enforce-sprint-structure.sh` - ✅ Enforces sprint directory creation
- `pre-framework-enforce-initialization.sh` - ✅ Ensures ceremony state
- ❌ **MISSING**: `pre-builder-enforce-sprint.sh` - Should enforce sprint for architectural work

**Integration Status:** ⚠️ PARTIAL
- Framework hooks exist but builder-specific enforcement missing

### Phase 0: RESEARCH
**Expected Hooks:**
- None explicitly required (research phase)

**Integration Status:** ✅ CORRECT
- Research phase doesn't need blocking hooks

### Phase 1: THINK
**Expected Hooks:**
- None explicitly required (planning phase)

**Integration Status:** ✅ CORRECT
- Thinking/planning phase happens internally

### Phase 2: DESIGN
**Expected Hooks:**
- `post-framework-design-approval-gate.sh` - ✅ Triggers approval gate

**Integration Status:** ✅ WORKING
- Hook exists and is configured to trigger after design documents

### Phase 3: PLAN
**Expected Hooks:**
- ❌ **MISSING**: `post-builder-monitor-parallel.sh` - Should monitor parallel execution

**Integration Status:** ❌ MISSING
- Parallel execution monitoring not implemented

### Phase 4: BUILD
**Expected Hooks:**
- `post-framework-trigger-validation.sh` - ✅ Triggers validation after modifications
- ❌ **MISSING**: `pre-builder-validate-subagent.sh` - Should validate subagent usage
- ❌ **MISSING**: `pre-builder-guard-modification.sh` - Should guard self-modification

**Integration Status:** ⚠️ PARTIAL
- Basic validation exists but builder-specific guards missing

### Phase 5: VALIDATE
**Expected Hooks:**
- `stop-framework-check-quality.sh` - ✅ Quality gate check
- `post-framework-sprint-closedown.sh` - ✅ Sprint closure

**Integration Status:** ✅ WORKING
- Validation and closure hooks exist

## Hook Event Mapping

### PreToolUse Events
| Tool | Hook | Status |
|------|------|--------|
| Task | pre-builder-validate-subagent.sh | ❌ Missing |
| Task | pre-builder-enforce-sprint.sh | ❌ Missing |
| Edit/MultiEdit | pre-builder-guard-modification.sh | ❌ Missing |
| Write/Edit/MultiEdit | pre-framework-* hooks | ✅ All exist |

### PostToolUse Events
| Tool | Hook | Status |
|------|------|--------|
| Task | post-builder-monitor-parallel.sh | ❌ Missing |
| Write/Edit/MultiEdit | post-framework-* hooks | ✅ All exist |

### UserPromptSubmit Events
| Hook | Status |
|------|--------|
| prompt-framework-trigger-switch.sh | ✅ Exists |

### Stop Events
| Hook | Status |
|------|--------|
| stop-framework-check-quality.sh | ✅ Exists |

## Critical Gap Analysis

### 1. Missing Builder-Specific Enforcement
The output-style emphasizes:
- Sprint creation for architectural work
- Parallel execution patterns
- Subagent usage validation
- Self-modification guards

**None of these builder-specific hooks exist!**

### 2. Ceremony State Gap
Line 85 states: "HOOKS WILL BLOCK any work without .ceremony-state.json"
- But no explicit hook validates ceremony state existence
- `pre-framework-enforce-initialization.sh` might handle this

### 3. Parallel Execution Monitoring
Lines 19-45 emphasize parallel execution
- No hook monitors or enforces this pattern
- `post-builder-monitor-parallel.sh` referenced but missing

### 4. Validation Chain Broken
Lines 422-437 describe mandatory validation chain
- Framework validation exists
- But builder-specific validation missing