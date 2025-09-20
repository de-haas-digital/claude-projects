#!/usr/bin/env python3
"""
Create Hello World 2 PowerPoint - Enhanced version with more styling
"""

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN, MSO_ANCHOR
from pptx.dml.color import RGBColor
from pptx.enum.dml import MSO_THEME_COLOR
import os
from datetime import datetime

def create_hello_world_2_presentation():
    # Create a presentation object
    prs = Presentation()

    # Set presentation properties
    prs.core_properties.title = "Hello World 2.0"
    prs.core_properties.author = "Claude Code"
    prs.core_properties.comments = "Enhanced AI-generated presentation with improved styling"

    # Slide 1: Enhanced Title Slide
    slide_layout = prs.slide_layouts[0]
    slide1 = prs.slides.add_slide(slide_layout)

    title = slide1.shapes.title
    subtitle = slide1.placeholders[1]

    title.text = "Hello World 2.0"
    subtitle.text = "Next Generation AI-Powered Presentations\n\n🚀 Enhanced with Python-pptx\n📅 " + datetime.now().strftime("%B %d, %Y")

    # Enhanced title formatting
    title.text_frame.paragraphs[0].font.size = Pt(48)
    title.text_frame.paragraphs[0].font.bold = True
    title.text_frame.paragraphs[0].font.color.rgb = RGBColor(0, 102, 204)  # Bright blue

    # Slide 2: Feature Overview
    slide_layout = prs.slide_layouts[1]
    slide2 = prs.slides.add_slide(slide_layout)

    title = slide2.shapes.title
    content = slide2.placeholders[1]

    title.text = "🎯 Key Features"

    tf = content.text_frame
    tf.text = "Direct filesystem generation:"
    tf.paragraphs[0].font.size = Pt(24)
    tf.paragraphs[0].font.bold = True

    features = [
        ("✅ Real .pptx files", "No container isolation issues"),
        ("🚀 Instant creation", "Files appear directly in your project"),
        ("🎨 Full formatting control", "Customize fonts, colors, layouts"),
        ("💯 100% local", "No API calls or external dependencies"),
        ("🔧 Python-powered", "Leveraging python-pptx library")
    ]

    for feature, description in features:
        p = tf.add_paragraph()
        p.text = feature
        p.level = 0
        p.font.size = Pt(20)
        p.font.color.rgb = RGBColor(0, 102, 204)

        p = tf.add_paragraph()
        p.text = f"  → {description}"
        p.level = 1
        p.font.size = Pt(16)
        p.font.color.rgb = RGBColor(64, 64, 64)

    # Slide 3: Technical Implementation
    slide_layout = prs.slide_layouts[1]
    slide3 = prs.slides.add_slide(slide_layout)

    title = slide3.shapes.title
    content = slide3.placeholders[1]

    title.text = "💡 How It Works"

    tf = content.text_frame
    tf.text = "The Solution Pipeline:"
    tf.paragraphs[0].font.size = Pt(24)
    tf.paragraphs[0].font.bold = True

    steps = [
        "1️⃣ Claude analyzes content structure",
        "2️⃣ Applies McKinsey pyramid principles",
        "3️⃣ Generates Python script with content",
        "4️⃣ Executes script locally via python-pptx",
        "5️⃣ Creates .pptx file in your filesystem"
    ]

    for step in steps:
        p = tf.add_paragraph()
        p.text = step
        p.level = 0
        p.font.size = Pt(18)
        p.font.color.rgb = RGBColor(0, 51, 102)

    # Slide 4: Success Metrics
    slide_layout = prs.slide_layouts[1]
    slide4 = prs.slides.add_slide(slide_layout)

    title = slide4.shapes.title
    content = slide4.placeholders[1]

    title.text = "📊 Success Achieved"

    tf = content.text_frame
    tf.text = "Problem Solved:"
    tf.paragraphs[0].font.size = Pt(24)
    tf.paragraphs[0].font.bold = True
    tf.paragraphs[0].font.color.rgb = RGBColor(0, 128, 0)

    achievements = [
        "✓ No more container isolation",
        "✓ No MCP API limitations",
        "✓ Direct file creation confirmed",
        "✓ Framework-slide-consultant can now deliver",
        "✓ Ready for production use"
    ]

    for achievement in achievements:
        p = tf.add_paragraph()
        p.text = achievement
        p.level = 0
        p.font.size = Pt(20)
        p.font.color.rgb = RGBColor(0, 102, 51)

    # Slide 5: Conclusion
    slide_layout = prs.slide_layouts[0]
    slide5 = prs.slides.add_slide(slide_layout)

    title = slide5.shapes.title
    subtitle = slide5.placeholders[1]

    title.text = "🎉 Eureka!"
    subtitle.text = "We found the way!\n\nPython-pptx + Claude Code = Success\n\nReady to generate any presentation"

    title.text_frame.paragraphs[0].font.size = Pt(60)
    title.text_frame.paragraphs[0].font.bold = True
    title.text_frame.paragraphs[0].font.color.rgb = RGBColor(255, 140, 0)  # Orange

    subtitle.text_frame.paragraphs[0].font.size = Pt(22)

    # Save the presentation
    output_path = os.path.join(os.path.dirname(__file__), "hello-world-2.pptx")
    prs.save(output_path)

    return output_path

if __name__ == "__main__":
    try:
        output_file = create_hello_world_2_presentation()
        print(f"✅ PowerPoint 'Hello World 2.0' created successfully!")
        print(f"📁 File location: {output_file}")
        print(f"📊 File size: {os.path.getsize(output_file):,} bytes")
        print(f"\n🎯 This enhanced version includes:")
        print("  • 5 slides with improved styling")
        print("  • Color-coded content")
        print("  • Feature highlights")
        print("  • Technical implementation details")
        print("  • Success metrics")

    except Exception as e:
        print(f"❌ Error creating presentation: {e}")