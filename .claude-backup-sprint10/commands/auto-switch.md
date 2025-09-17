---
name: auto-switch  
description: "Automatically detects domain mismatch and provides one-click switching"
---

# Auto-Switch Command

Detects domain mismatches and provides the easiest possible switching experience.

## Usage
- `/auto-switch` - Analyze context and execute recommended switch

## Implementation Strategy

Since Claude Code built-in commands cannot be executed programmatically from shell scripts, this command provides the next best thing: **intelligent detection + one-click execution guidance**.

## Workflow

```bash
#!/bin/bash

# Read domain context from hook analysis
if [[ -f "/tmp/claude-context/domain-context.json" ]]; then
    SUGGESTED_DOMAIN=$(cat /tmp/claude-context/domain-context.json | grep -o '"suggested_domain": "[^"]*"' | cut -d'"' -f4)
    CONFIDENCE=$(cat /tmp/claude-context/domain-context.json | grep -o '"confidence": "[^"]*"' | cut -d'"' -f4)
    
    if [[ -n "$SUGGESTED_DOMAIN" && "$SUGGESTED_DOMAIN" != "null" ]]; then
        echo "🚀 AUTO-SWITCH DETECTED"
        echo ""
        echo "Domain mismatch detected with $CONFIDENCE confidence."
        echo "Execute this command to switch:"
        echo ""
        echo "    /output-style $SUGGESTED_DOMAIN"
        echo ""
        echo "Or copy/paste: /output-style $SUGGESTED_DOMAIN"
        
        # Create a temporary "quick switch" file for easy copying
        echo "/output-style $SUGGESTED_DOMAIN" > /tmp/claude-context/quick-switch.txt
        echo ""
        echo "💡 Quick switch saved to /tmp/claude-context/quick-switch.txt"
        
    else
        echo "🤔 No automatic switch recommendation available."
    fi
else
    echo "📝 No domain context available. Make a request first."
fi
```

## Bridge Pattern

This command acts as a **bridge** between:
1. Hook-generated context (domain analysis)
2. User action (executing the switch)

**Key Innovation**: While we cannot execute `/output-style` automatically, we can make it as easy as possible for the user to execute the correct command.

## Future Enhancement

If Claude Code ever provides APIs for programmatic command execution, this bridge could be enhanced to trigger automatic switches.