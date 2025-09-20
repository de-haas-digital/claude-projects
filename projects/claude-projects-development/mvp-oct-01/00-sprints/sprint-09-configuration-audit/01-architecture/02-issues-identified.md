# Configuration Issues Identified

## Critical Issues

### 1. Invalid JSON in Domain settings.json Files
**Severity**: CRITICAL
**Files Affected**:
- `/projects/deep-research/.claude/settings.json`
- `/projects/claude-projects-development/.claude/settings.json`

**Problem**: Multiple duplicate keys in JSON objects (invalid JSON syntax)
**Impact**: Settings files cannot be parsed, hooks not loading

### 2. Incorrect Hook Configuration Format
**Severity**: CRITICAL
**Files Affected**: Both domain settings.json files

**Problem**: Using old/incorrect format:
- Wrong event names: `"post"`, `"pre"` instead of `"PostToolUse"`, `"PreToolUse"`
- Missing proper structure (matchers, arrays, timeouts)
- Simplified key-value pairs instead of proper hook definitions

## Structural Issues

### 3. MANIFEST Discrepancies
**Severity**: MEDIUM
**File**: `/MANIFEST.md`

**Problems**:
- References "Sprint 56" but we're only on Sprint 09
- Claims 17 hooks but master has 20 hooks
- Inconsistent sprint numbering

### 4. Domain Distribution Model Confusion
**Severity**: MEDIUM
**Location**: CLAUDE.md vs actual implementation

**Problems**:
- CLAUDE.md describes domain-specific `.claude/` directories
- Reality: domains have `.claude/` but with broken settings.json
- Unclear how hooks actually get distributed/loaded

## Configuration Consistency Issues

### 5. Hook File References
**Severity**: LOW
**Location**: Domain settings.json files

**Problem**:
- Settings reference hooks with relative paths like `"hooks/post-framework-*.sh"`
- Actual hooks exist but settings format prevents them from loading

### 6. Missing Hook References
**Severity**: MEDIUM
**Location**: Domain settings.json vs master

**Problems**:
- Master has hooks not referenced in domain settings:
  - Builder-specific hooks (pre-builder-*.sh, post-builder-*.sh)
  - prompt-framework-trigger-switch.sh
  - stop-framework-check-quality.sh

## Documentation Issues

### 7. Version Tracking Inconsistency
**Severity**: LOW
**Files**: Various documentation files

**Problems**:
- MANIFEST.md says "Last Updated: Sprint 56"
- Framework Version in CLAUDE.md: "3.1 - Domain Distribution Architecture"
- Actual sprint count: 09

## Summary Statistics

- **Total Issues Found**: 7
- **Critical**: 2
- **Medium**: 3
- **Low**: 2
- **Files Requiring Fixes**: 4
  - 2 domain settings.json files
  - 1 MANIFEST.md
  - 1 CLAUDE.md (version info)