from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

def add_title_slide(prs, title, subtitle):
    slide = prs.slides.add_slide(prs.slide_layouts[0])
    title_shape = slide.shapes.title
    title_shape.text = title
    subtitle_shape = slide.placeholders[1]
    subtitle_shape.text = subtitle

def add_content_slide(prs, title, content):
    slide = prs.slides.add_slide(prs.slide_layouts[1])
    title_shape = slide.shapes.title
    title_shape.text = title

    left = top = Inches(1)
    width = Inches(8)
    height = Inches(5.5)
    txBox = slide.shapes.add_textbox(left, top, width, height)
    tf = txBox.text_frame
    tf.word_wrap = True

    for item in content:
        p = tf.add_paragraph()
        p.text = item
        p.level = 0
        p.font.size = Pt(18)
        p.alignment = PP_ALIGN.LEFT

def main():
    prs = Presentation()

    # Title Slide
    add_title_slide(prs, "Cloud Migration Strategy", "Reducing IT costs by 40% while improving scalability")

    # Executive Summary Slide
    add_content_slide(prs, "Executive Summary", [
        "Main Finding: Cloud migration reduces IT costs by 40% while improving scalability and operational efficiency",
        "MECE Score: 85/100"
    ])

    # Supporting Point Slides
    add_content_slide(prs, "Cost Reduction Through Pay-as-You-Go Model", [
        "• AWS infrastructure saves 30% compared to on-premises",
        "• Eliminates upfront hardware investments",
        "• Reduces maintenance and operational overhead",
        "• Pay only for resources actually used"
    ])

    add_content_slide(prs, "Improved Scalability and Flexibility", [
        "• Scale resources up/down in minutes vs weeks",
        "• Automatic scaling based on demand",
        "• Global deployment capabilities",
        "• Support for diverse workloads and technologies"
    ])

    add_content_slide(prs, "Enhanced Security and Compliance", [
        "• 99.99% uptime with redundant systems",
        "• Built-in compliance frameworks (SOC, HIPAA, GDPR)",
        "• Advanced threat detection and monitoring",
        "• Automated security updates and patches"
    ])

    # Conclusion Slide
    add_content_slide(prs, "Conclusion", [
        "Reiteration: Cloud migration delivers 40% cost reduction while enhancing scalability, security, and operational efficiency",
        "Next Steps:",
        "• Conduct infrastructure assessment",
        "• Develop migration roadmap",
        "• Begin pilot project migration",
        "• Establish cloud governance framework"
    ])

    prs.save("/Users/stephan/GitHub/claude-projects/projects/claude-projects-development/mvp-oct-01/00-sprints/sprint-21-slide-consultant-testing/99-artifacts/cloud-migration.pptx")

if __name__ == "__main__":
    main()