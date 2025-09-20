#### XML tags and behavioural triggers

Use these XML tags and behavioural triggers:
- **<system-reminder>:** This is used at the end of the prompt sections to remind the LLM of things it presumably otherwise forgets. 
- **<good-example>, <bad-example>:** These are used to codify heuristics. They can be especially useful when there is a fork in the road with multiple seemingly reasonable paths/tool_calls the model can choose. Examples can be used to contrast the cases and make it very clear which path is preferable.
- **behavioural triggers:** NEVER, IMPORTANT, VERY IMPORTANT, CRITICAL REQUIREMENTS, WARNING.
  

**NEVER** - Used for absolute prohibitions that cannot be overridden, such as "Claude MUST NEVER identify faces in images" or "Claude NEVER starts its response by saying a question was good, great, fascinating".[](https://simonwillison.net/2025/May/25/claude-4-system-prompt/)

**MUST** and **MUST NOT** - Establish mandatory requirements and explicit constraints with no exceptions. Examples include "Claude MUST cite all sources" and "MUST NOT generate harmful content".[](https://www.prompthub.us/blog/an-analysis-of-the-claude-4-system-prompt)

**CRITICAL** and **PRIORITY** - Mark the highest importance instructions that take precedence over other directives. These are often used in safety-related rules.[](https://blogs.cfainstitute.org/investor/2025/05/14/ai-bias-by-design-what-the-claude-prompt-leak-reveals-for-investment-professionals/)

**IMPORTANT** - Designates significant behavioral guidelines that require special attention during response generation.[](https://www.reddit.com/r/ClaudeAI/comments/1mfysa6/updated_system_prompt_with_major_behavioral/)

The strategic use of uppercase serves as a "command signal" that helps Claude prioritize key instructions over general guidance, leveraging research showing that capitalization affects AI attention mechanisms.[](https://www.linkedin.com/posts/learn-prompting_uppercase-is-all-you-need-activity-7317584856782155776-APlU)

## XML Tag Architecture and Semantic Structure

Claude has been specifically fine-tuned to recognize and respond to XML-style tags, which serve as semantic markers that clearly delineate different sections of prompts. The XML tag system operates in several key categories:[](https://www.walturn.com/insights/mastering-prompt-engineering-for-claude)

## Instruction Tags

- `<instructions>` - Contains primary task definitions and behavioral guidelines
    
- `<task>` - Specifies the main objective or goal
    
- `<rules>` - Houses specific constraints and requirements
    
- `<guidelines>` - Provides general behavioral direction[](https://www.walturn.com/insights/mastering-prompt-engineering-for-claude)
    

## Content Tags

- `<data>` - Wraps input data for processing
    
- `<text>` - Contains text content to be analyzed
    
- `<context>` - Provides background information
    
- `<document>`, `<contract>`, `<agreement>` - Domain-specific content containers[](https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering/use-xml-tags)
    

## Formatting and Example Tags

- `<example>` and `<examples>` - Demonstrate desired input/output patterns
    
- `<formatting>` - Specifies output structure requirements
    
- `<good-example>` and `<bad-example>` - Show positive and negative examples[](https://www.walturn.com/insights/mastering-prompt-engineering-for-claude)
    

## Reasoning and Output Tags

- `<thinking>` - Contains the model's reasoning process
    
- `<answer>` - Houses the final structured response
    
- `<analysis>`, `<findings>`, `<recommendations>` - Organize analytical outputs[](https://dzlab.github.io/ai/2025/05/12/peeking-under-the-hood-claude/)