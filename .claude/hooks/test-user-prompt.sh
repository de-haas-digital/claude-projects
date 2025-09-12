#!/bin/bash
# Simple test hook for UserPromptSubmit
echo "🧪 TEST: UserPromptSubmit hook triggered at $(date)" >> /tmp/user-prompt-test.log
echo "Args: $*" >> /tmp/user-prompt-test.log
env | grep -E "(prompt|user|message)" >> /tmp/user-prompt-test.log 2>/dev/null || echo "No prompt env vars" >> /tmp/user-prompt-test.log
exit 0