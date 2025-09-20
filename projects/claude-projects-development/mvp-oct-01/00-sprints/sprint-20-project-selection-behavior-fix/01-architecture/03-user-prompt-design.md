# User Prompt Mechanism Design

## Design Principles

1. **No Assumptions**: Never automatically choose when multiple options exist
2. **Clear Options**: Present user with explicit choices
3. **Smart Detection**: Automatically detect multiple project paths
4. **Graceful Fallback**: Handle single-path scenarios smoothly

## Current Problem Pattern

**Hard-coded behavior:**
```
1. IMMEDIATELY create a sprint in `/projects/claude-projects-development/mvp/00-sprints/`
```

**Desired behavior:**
```
Detected multiple project paths:
1. mvp-oct-01/00-sprints/
2. mvp (deprecated)/00-sprints/

Which project structure should I use?
[wait for user selection]
```

## Technical Implementation

### 1. Dynamic Path Detection Logic

Replace hard-coded paths with detection function:

```markdown
**BEFORE creating sprint:**
1. **Detect available project paths**:
   - Check for `mvp-oct-01/00-sprints/`
   - Check for `mvp/00-sprints/`
   - Check for other possible project structures

2. **User prompt when multiple paths detected**:
   ```
   Multiple project structures detected:
   1. mvp-oct-01/00-sprints/ (recommended)
   2. mvp/00-sprints/ (legacy)

   Please specify which project structure to use: [1/2]
   ```

3. **Proceed with user selection**
```

### 2. Updated Output-Style Language

#### Current (claude-projects-builder.md:58):
```
1. IMMEDIATELY create a sprint in `/projects/claude-projects-development/mvp/00-sprints/`
```

#### Proposed Replacement:
```
1. IMMEDIATELY detect project structure and create sprint:
   - If single project path detected: Use that path
   - If multiple project paths detected: ASK USER to choose
   - Create sprint in selected location
```

### 3. Implementation Template

```markdown
**Project Path Selection Protocol:**

1. **Dynamic Detection**:
   - Scan for existing project directories
   - List all valid sprint locations

2. **User Choice Required When**:
   - Multiple valid project paths found
   - Ambiguous directory structure detected
   - User preference unclear

3. **Prompt Format**:
   ```
   I found multiple project structures. Which should I use?

   Available options:
   [1] mvp-oct-01/00-sprints/ - Current active development
   [2] mvp/00-sprints/ - Legacy structure

   Please choose [1-2]:
   ```

4. **Fallback Behavior**:
   - Single path: Proceed automatically
   - No valid paths: Create recommended structure
   - Clear user preference: Remember choice for session
```

## Integration Points

### 1. claude-projects-builder.md Updates
- Line 58: Replace hard-coded path with detection logic
- Line 238: Update framework development guidance

### 2. documentation-writer.md Updates
- Lines 51-52: Dynamic path references
- Lines 74-76: Remove hard-coded mvp paths
- Lines 93, 148, 263-264: Update to use dynamic paths

### 3. User Experience Flow

```
User: "Create a sprint for feature X"
Claude: "I found multiple project structures. Which should I use?
        [1] mvp-oct-01/00-sprints/ - Current active development
        [2] mvp/00-sprints/ - Legacy structure
        Please choose [1-2]:"
User: "1"
Claude: "Creating sprint in mvp-oct-01/00-sprints/sprint-X-feature..."
```

## Success Metrics

1. **Zero Automatic Assumptions**: User always chooses when ambiguous
2. **Clear Communication**: User understands available options
3. **Consistent Behavior**: Same logic across all output-styles
4. **Backward Compatibility**: Single-path scenarios work unchanged

## Implementation Priority

1. **High Priority**: claude-projects-builder.md (primary issue)
2. **Medium Priority**: documentation-writer.md (secondary references)
3. **Testing**: Validate behavior with multiple scenarios