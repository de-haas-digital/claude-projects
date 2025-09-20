#!/usr/bin/env python3
"""
Create a simple Hello World PowerPoint presentation using python-pptx
"""

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN
from pptx.dml.color import RGBColor
import os

def create_hello_world_presentation():
    # Create a presentation object
    prs = Presentation()

    # Set presentation properties
    prs.core_properties.title = "Hello World Presentation"
    prs.core_properties.author = "Claude Code"

    # Slide 1: Title Slide
    slide_layout = prs.slide_layouts[0]  # Title Slide layout
    slide1 = prs.slides.add_slide(slide_layout)

    title = slide1.shapes.title
    subtitle = slide1.placeholders[1]

    title.text = "Hello World"
    subtitle.text = "AI-Generated PowerPoint Presentation\nSeptember 17, 2025"

    # Format title
    title.text_frame.paragraphs[0].font.size = Pt(44)
    title.text_frame.paragraphs[0].font.bold = True
    title.text_frame.paragraphs[0].font.color.rgb = RGBColor(9, 52, 94)  # Dark blue

    # Slide 2: Content Slide
    slide_layout = prs.slide_layouts[1]  # Title and Content layout
    slide2 = prs.slides.add_slide(slide_layout)

    title = slide2.shapes.title
    content = slide2.placeholders[1]

    title.text = "Welcome to AI-Generated Slides"

    # Add bullet points
    tf = content.text_frame
    tf.text = "This presentation demonstrates:"
    tf.paragraphs[0].font.size = Pt(24)

    p = tf.add_paragraph()
    p.text = "Automatic PowerPoint generation using Python"
    p.level = 1
    p.font.size = Pt(20)

    p = tf.add_paragraph()
    p.text = "Integration with Claude Code framework"
    p.level = 1
    p.font.size = Pt(20)

    p = tf.add_paragraph()
    p.text = "Simple and efficient slide creation"
    p.level = 1
    p.font.size = Pt(20)

    # Slide 3: Conclusion Slide
    slide_layout = prs.slide_layouts[0]  # Title Slide layout for conclusion
    slide3 = prs.slides.add_slide(slide_layout)

    title = slide3.shapes.title
    subtitle = slide3.placeholders[1]

    title.text = "Thank You"
    subtitle.text = "End of Hello World Presentation\n\nGenerated with python-pptx"

    # Format conclusion
    title.text_frame.paragraphs[0].font.size = Pt(54)
    title.text_frame.paragraphs[0].font.bold = True
    title.text_frame.paragraphs[0].alignment = PP_ALIGN.CENTER

    # Save the presentation
    output_path = os.path.join(os.path.dirname(__file__), "hello-world.pptx")
    prs.save(output_path)

    return output_path

if __name__ == "__main__":
    try:
        # Check if python-pptx is installed
        import pptx

        output_file = create_hello_world_presentation()
        print(f"✅ PowerPoint presentation created successfully!")
        print(f"📁 File location: {output_file}")
        print(f"📊 File size: {os.path.getsize(output_file):,} bytes")

    except ImportError:
        print("❌ Error: python-pptx is not installed")
        print("📦 To install, run: pip install python-pptx")
        print("\nAlternatively, you can install it with:")
        print("  python3 -m pip install python-pptx")

    except Exception as e:
        print(f"❌ Error creating presentation: {e}")
        print("Please ensure you have write permissions in the current directory")