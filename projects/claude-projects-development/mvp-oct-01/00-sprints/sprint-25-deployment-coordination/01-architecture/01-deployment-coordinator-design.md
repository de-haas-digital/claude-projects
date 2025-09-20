# Deployment Coordinator Agent Design

## Overview

The `claude-projects-deployment-coordinator` is a specialist subagent that intelligently manages deployments across our three-repository architecture (framework, builder, projects).

## Core Architecture

### Agent Classification
- **Name**: `claude-projects-deployment-coordinator`
- **Domain**: `claude-projects-development` (private/builder)
- **Type**: Specialist agent
- **Repository**: Builder (private)

### Key Capabilities

#### 1. Intelligent Analysis
- Analyze working directory changes
- Understand commit context and intent
- Classify changes beyond simple pattern matching
- Detect cross-repository dependencies

#### 2. Repository Coordination
- Manage three git remotes simultaneously
- Coordinate atomic commits per repository
- Handle repository-specific requirements
- Maintain consistency across repos

#### 3. Conflict Resolution
- Detect merge conflicts early
- Intelligent rebase vs merge decisions
- Automated conflict resolution for simple cases
- Clear guidance for complex conflicts

#### 4. Commit Intelligence
- Generate repository-specific commit messages
- Understand semantic versioning
- Create meaningful changelogs
- Link related commits across repos

## Workflow Design

### Phase 1: Analysis
```
1. Scan working directory for changes
2. Load MANIFEST rules
3. Classify each change by repository
4. Detect cross-repo dependencies
5. Check remote repository states
```

### Phase 2: Planning
```
1. Create deployment strategy
2. Determine commit order
3. Plan conflict resolution approach
4. Generate commit messages
5. Prepare rollback strategy
```

### Phase 3: Execution
```
1. Stage changes per repository
2. Create atomic commits
3. Handle any conflicts
4. Push to remotes
5. Validate deployment
```

### Phase 4: Reporting
```
1. Generate deployment report
2. Document what went where
3. List any issues encountered
4. Provide next steps
5. Update deployment log
```

## Integration Architecture

### With Existing Infrastructure

```mermaid
graph TD
    A[User Command] --> B[/push-to-remotes]
    B --> C[deployment-coordinator agent]
    C --> D[manifest-processor.sh]
    C --> E[commit-to-remotes.sh]
    C --> F[Git Operations]
    D --> G[Classification Rules]
    E --> H[Simple Cases]
    F --> I[Complex Cases]
```

### Decision Tree

```
IF changes are simple AND no conflicts
  THEN use commit-to-remotes.sh
ELSE IF conflicts detected
  THEN intelligent resolution
ELSE IF cross-repo dependencies
  THEN coordinated deployment
ELSE
  THEN standard agent workflow
```

## Advanced Features

### 1. Semantic Version Management
- Detect version bumps needed
- Update version files consistently
- Generate version tags

### 2. PR Generation
- Create PR descriptions
- Link related PRs across repos
- Add appropriate labels

### 3. Rollback Capability
- Track deployment state
- Enable quick rollback
- Restore previous state

### 4. Deployment Reports
```markdown
## Deployment Report - 2025-01-18

### Summary
✅ Successfully deployed to 3 repositories

### Framework Repository
- Commits: 2
- Files: 5
- Message: "feat: Add new hooks"

### Builder Repository
- Commits: 1
- Files: 3
- Message: "feat: Add deployment coordinator"

### Projects Repository
- Commits: 1
- Files: 2
- Message: "docs: Update examples"

### Issues Resolved
- Rebased framework/main
- Resolved conflict in README.md
```

## Error Handling

### Common Scenarios

| Scenario | Agent Response |
|----------|---------------|
| Remote ahead | Rebase intelligently |
| Merge conflict | Attempt auto-resolution, guide if needed |
| Push rejected | Diagnose cause, provide solutions |
| Network failure | Retry with exponential backoff |
| Invalid classification | Fall back to manual classification |

## Implementation Strategy

### MVP (First Implementation)
1. Basic multi-repo coordination
2. Simple conflict detection
3. Use existing script for execution
4. Basic reporting

### Enhancement Phase
1. Intelligent conflict resolution
2. Semantic versioning
3. PR generation
4. Advanced reporting

### Future Capabilities
1. Automated testing before deployment
2. Staged rollouts
3. Deployment scheduling
4. Integration with CI/CD

## Success Metrics

- **Deployment Success Rate**: >95%
- **Conflict Resolution Rate**: >80% automated
- **Time Savings**: 70% reduction vs manual
- **Error Recovery**: 100% graceful handling
- **User Satisfaction**: Clear, actionable feedback

## Configuration

### Agent Metadata
```yaml
name: claude-projects-deployment-coordinator
domain: claude-projects-development
type: specialist
version: 1.0.0
dependencies:
  - manifest-processor.sh
  - commit-to-remotes.sh
  - git
capabilities:
  - multi-repo-coordination
  - conflict-resolution
  - intelligent-classification
  - deployment-reporting
```

## Testing Strategy

### Unit Tests
- Classification accuracy
- Conflict detection
- Message generation

### Integration Tests
- Multi-repo operations
- Script integration
- Error handling

### End-to-End Tests
- Full deployment cycle
- Rollback procedures
- Report generation