What is the strategy and the priorities of KUKA. What are the three commercially viable, technically feasible innovations aligned with its strategy and priorities and that KUKA can implement within the next 3-5 years to simultaneously advance sustainability goals and strengthen business performance?


What is the strategy and the priorities of MIELE. What are the three commercially viable, technically feasible innovations aligned with its strategy and priorities and that MIELE can implement within the next 3-5 years to simultaneously advance sustainability goals and strengthen business performance in their core industrial automation markets, with measurable environmental impact and clear ROI pathways?


Please help to improve the Universal Project Structure. Goal is to make the sprint folder required in which our lightweight PM and sprint execution will be hosted and the remaining structure a little more flexible where and how deliverable are located. E.g. deep-search delivers it's main output into 99-research but has in it's phase folders very little deliverables and uses it more to coordinate its phases. Whereas othe future output-styles like the double doamand would clearly deliver in phases. Consider the below structure as a first tought that need your thinking to be solid or / and changed.



Let's analyze our existing projects to build our design on.

projects/{DOMAIN}/{PROJECT}/
├── 00-pm/                    # Project management (REQUIRED)
│   ├── 01-status.md         # Current status
│   ├── 02-charter.md        # Project charter
│   ├── 03-stakeholders.md   # Stakeholder map
│   ├── 04-requirements.md   # Requirements
├── 00-sprints/              # Sprint management (REQUIRED)
│       └── sprint-{N}/      # Individual sprints with their workflow 
│           ├── 01-{STEP}/              # First workflow step
│           ├── 02-{STEP}/              # Second workflow step
│           ├── 03-{STEP}/              # Third workflow step (if needed)
├── 01-{PHASE}/              # Deliverables of first methodology phase
├── 02-{PHASE}/              # Deliverables of second methodology phase
├── 03-{PHASE}/              # Deliverables of third methodology phase (if needed)
└── 99-research/             # Continuous research (if needed)


create a communication output-style considering:
- creating messages according to our current lean canvas /Users/stephan/GitHub/claude-projects/projects/lean-canvas/claude-projects/02-canvas/current-canvas.md
	- users: SMBs, boutique consulting companies, knowledge workers, 
	- customers: above users that upgrade to customers and developers from customers 
that:

- documents the framework repo components considering:
    - why they need claude-projects (or become a partner)
    - what use cases they can use it for
    - how they use it for these use cases
    - how they install it to test it
    - deployment options
    - Why they want to upgrade to customers and what partnership options exist
    
- documents the builder repo components considering:
    - what use cases they can use it for (developing claude-projects)
    - what services the partners are providing
    - how they use it for these use cases
    - how they install it to test it
    - how to contribute to claude-projects 
- takes care of our special installation architecture and the role of README's therein (sprints 24-28)
  
using copy-editor and editorial capabilities to create targeted and polished communication.



As part of this sprint also remove the /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/agents/claude-projects-documentation-generator.md from the /Users/stephan/GitHub/claude-projects/projects/claude-projects-development/.claude/output-styles/claude-projects-builder.md and our repo. 

--- 

Please create a customer presentation using the template from ˜{{TEMPLATE}}:

TITLE: "{{MAIN}}" / "{{SUB}}"

STRUCTURE:
1. Title slide (magenta background)
2. Agenda - 3 sections
3. Section 01: Current State
   - Bullet points about challenges
4. Chart: Quarterly growth metrics
5. Key message: "85% efficiency improvement" with 3 stats
6. Section 02: Implementation 
   - Timeline visual
7. Thank you slide

Follow all customer brand guidelines from the TEMPLATE.

Using {{TEMPLATE}}, create a [NUMBER]-slide presentation about [TOPIC]. Include title, sections, content slides.