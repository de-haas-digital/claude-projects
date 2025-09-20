# The Simple Solution: Just Ask

## Problem
Output-styles launch in domain directories but don't know which project to work in.

## Simple Solution
**Just ask the user when needed!**

```markdown
## In Output-Style

When I need to work with project files and I'm not sure which project:

User: "Create a research plan"

Me: "Which project should I work in? I see these available:
- kuka-sustainable-innovations
- climate-tech-analysis
- renewable-energy-trends

Or would you like to create a new project?"

User: "Use kuka-sustainable-innovations"

Me: "Great! Creating research plan in kuka-sustainable-innovations/01-plan/"
```

## Implementation

### Option 1: Ask Every Time (Simplest)
```python
# When file operation needed
project = ask_user("Which project should I work in?")
file_path = f"projects/{domain}/{project}/01-plan/file.md"
```

### Option 2: Ask Once Per Session
```python
# First operation
if not PROJECT_CONTEXT:
    PROJECT_CONTEXT = ask_user("Which project for this session?")

# Use for all subsequent operations
file_path = f"projects/{domain}/{PROJECT_CONTEXT}/01-plan/file.md"
```

### Option 3: Smart Inference + Confirmation
```python
# If user mentions project name
if "kuka" in user_input:
    confirm = ask_user("Work in kuka-sustainable-innovations project?")
    if confirm:
        PROJECT_CONTEXT = "kuka-sustainable-innovations"
```

## Benefits

1. **No Complex Detection Logic** - Just ask
2. **Always Correct** - User explicitly tells us
3. **Clear to User** - They know exactly what's happening
4. **Easy to Implement** - Add a few prompts
5. **No Migration Needed** - Works immediately

## Example Interactions

### Clear Intent
```
User: "Analyze the search results"
Assistant: "Which project's search results should I analyze?"
User: "climate-tech"
Assistant: "Analyzing climate-tech-analysis project search results..."
```

### Project Creation
```
User: "Start research on quantum computing"
Assistant: "I don't see a quantum computing project. Should I create 'quantum-computing' as a new project?"
User: "Yes"
Assistant: "Created project structure. Starting research..."
```

### Session Memory
```
User: "Create a research plan"
Assistant: "Which project should I work in for this session?"
User: "kuka-sustainable-innovations"
Assistant: "Working in kuka-sustainable-innovations. Creating research plan..."

[Later in same session]
User: "Add more search queries"
Assistant: "Adding to kuka-sustainable-innovations/02-search/queries.json"
```

## Implementation Priority

1. **Phase 1**: Just add the question when needed
2. **Phase 2**: Remember the answer for the session
3. **Phase 3**: Add smart inference from user input (optional)

## Why This Works

- Users already understand projects
- They know which one they want to work in
- Explicit is better than implicit
- No ambiguity or errors
- Natural conversation flow

## The One-Line Change

In each output-style, when about to do file operations:

```python
# Before
path = "01-plan/research.md"

# After
if not PROJECT:
    PROJECT = input("Which project? ")
path = f"{PROJECT}/01-plan/research.md"
```

That's it. Problem solved. 🎯