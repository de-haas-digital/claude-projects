from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import MSO_ANCHOR, MSO_AUTO_SIZE

# Create a new presentation
prs = Presentation()

# Title Slide
title_slide_layout = prs.slide_layouts[0]
slide = prs.slides.add_slide(title_slide_layout)
title = slide.shapes.title
subtitle = slide.placeholders[1]
title.text = "DevOps Benefits"
subtitle.text = "Reducing Deployment Failures by 60%"

# Main Message Slide
slide = prs.slides.add_slide(prs.slide_layouts[5])
shapes = slide.shapes
title_shape = shapes.title
title_shape.text = "Key Finding"

# Add a large text box for the statistic
left = Inches(2)
top = Inches(2.5)
width = Inches(4)
height = Inches(2)
txBox = slide.shapes.add_textbox(left, top, width, height)
tf = txBox.text_frame
p = tf.paragraphs[0]
p.text = "DevOps reduces deployment failures by"
p.font.size = Pt(24)

p2 = tf.add_paragraph()
p2.text = "60%"
p2.font.size = Pt(60)
p2.font.color.rgb = RGBColor(0, 100, 200)

# Supporting Point 1 Slide
slide = prs.slides.add_slide(prs.slide_layouts[1])
shapes = slide.shapes
title_shape = shapes.title
title_shape.text = "Automated Testing"
body_shape = shapes.placeholders[1]
tf = body_shape.text_frame
tf.text = "Automated testing catches bugs early"
p = tf.add_paragraph()
p.text = "• Continuous integration pipelines"
p.level = 1
p = tf.add_paragraph()
p.text = "• Unit, integration, and acceptance tests"
p.level = 1
p = tf.add_paragraph()
p.text = "• Immediate feedback on code quality"
p.level = 1
p = tf.add_paragraph()
p.text = "• Reduced manual testing overhead"
p.level = 1

# Supporting Point 2 Slide
slide = prs.slides.add_slide(prs.slide_layouts[1])
shapes = slide.shapes
title_shape = shapes.title
title_shape.text = "Infrastructure as Code"
body_shape = shapes.placeholders[1]
tf = body_shape.text_frame
tf.text = "Infrastructure as code ensures consistency"
p = tf.add_paragraph()
p.text = "• Version-controlled infrastructure"
p.level = 1
p = tf.add_paragraph()
p.text = "• Repeatable deployments"
p.level = 1
p = tf.add_paragraph()
p.text = "• Environment parity"
p.level = 1
p = tf.add_paragraph()
p.text = "• Reduced configuration drift"
p.level = 1

# Supporting Point 3 Slide
slide = prs.slides.add_slide(prs.slide_layouts[1])
shapes = slide.shapes
title_shape = shapes.title
title_shape.text = "Continuous Monitoring"
body_shape = shapes.placeholders[1]
tf = body_shape.text_frame
tf.text = "Continuous monitoring prevents outages"
p = tf.add_paragraph()
p.text = "• Real-time system health tracking"
p.level = 1
p = tf.add_paragraph()
p.text = "• Proactive alert systems"
p.level = 1
p = tf.add_paragraph()
p.text = "• Performance metrics analysis"
p.level = 1
p = tf.add_paragraph()
p.text = "• Automated incident response"
p.level = 1

# Conclusion Slide
slide = prs.slides.add_slide(prs.slide_layouts[1])
shapes = slide.shapes
title_shape = shapes.title
title_shape.text = "DevOps Impact Summary"
body_shape = shapes.placeholders[1]
tf = body_shape.text_frame
tf.text = "60% reduction in deployment failures through:"

p = tf.add_paragraph()
p.text = "• Automated testing"
p.level = 1
p = tf.add_paragraph()
p.text = "• Infrastructure consistency"
p.level = 1
p = tf.add_paragraph()
p.text = "• Continuous monitoring"
p.level = 1

# Save the presentation
output_path = "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-21-slide-consultant-testing/99-artifacts/devops.pptx"
prs.save(output_path)
print(f"PowerPoint presentation saved to: {output_path}")