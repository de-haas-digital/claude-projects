from pptx import Presentation
from pptx.util import Inches, Pt

# Create a new presentation
prs = Presentation()

# Add the first slide (Title Slide)
slide1_layout = prs.slide_layouts[0]
slide1 = prs.slides.add_slide(slide1_layout)
title1 = slide1.shapes.title
subtitle1 = slide1.placeholders[1]
title1.text = "Hello World Test"
subtitle1.text = "Testing Agent Workflow"

# Add the second slide (Content Slide)
slide2_layout = prs.slide_layouts[1]
slide2 = prs.slides.add_slide(slide2_layout)
title2 = slide2.shapes.title
title2.text = "The Problem"
content2 = slide2.shapes.placeholders[1]
tf2 = content2.text_frame
tf2.text = "Agent provides script as text"
p2 = tf2.add_paragraph()
p2.text = "Doesn't save the script file"
p2.level = 1
p3 = tf2.add_paragraph()
p3.text = "Doesn't execute the script"
p3.level = 1

# Add the third slide (Content Slide)
slide3_layout = prs.slide_layouts[1]
slide3 = prs.slides.add_slide(slide3_layout)
title3 = slide3.shapes.title
title3.text = "The Solution"
content3 = slide3.shapes.placeholders[1]
tf3 = content3.text_frame
tf3.text = "Use MCP to generate script"
p4 = tf3.add_paragraph()
p4.text = "Save with Write tool"
p4.level = 1
p5 = tf3.add_paragraph()
p5.text = "Execute with Bash tool"
p5.level = 1

# Save the presentation
output_path = "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-21-slide-consultant-testing/99-artifacts/workflow-test.pptx"
prs.save(output_path)
print(f"Presentation saved to: {output_path}")