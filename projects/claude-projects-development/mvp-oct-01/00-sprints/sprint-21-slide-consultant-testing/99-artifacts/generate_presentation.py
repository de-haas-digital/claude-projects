from pptx import Presentation
from pptx.util import Pt

# Create a new presentation
prs = Presentation()

# Add the title slide
title_slide_layout = prs.slide_layouts[0]
slide = prs.slides.add_slide(title_slide_layout)
title = slide.shapes.title
subtitle = slide.placeholders[1]
title.text = "Hello World"
subtitle.text = "A simple test presentation"

# Add the second slide
bullet_slide_layout = prs.slide_layouts[1]
slide = prs.slides.add_slide(bullet_slide_layout)
shapes = slide.shapes
title_shape = shapes.title
body_shape = shapes.placeholders[1]
title_shape.text = "Welcome"

tf = body_shape.text_frame
tf.text = "This is slide 2"

p = tf.add_paragraph()
p.text = "Created with python-pptx"
p.level = 1

p = tf.add_paragraph()
p.text = "Testing the simple-pptx-generator agent"
p.level = 1

# Save the presentation
output_path = "/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-21-slide-consultant-testing/99-artifacts/simple-test.pptx"
prs.save(output_path)
print(f"Presentation saved to: {output_path}")