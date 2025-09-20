from pptx import Presentation
from pptx.util import Pt, Cm, Inches
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN, MSO_ANCHOR
from pptx.enum.chart import XL_CHART_TYPE, XL_LEGEND_POSITION
from pptx.chart.data import CategoryChartData
from datetime import datetime

# Classical Consulting Template Color System
colors = {
    # Primary Palette
    "navy": "003366",        # Main headers, emphasis
    "teal": "0099CC",        # Accent only

    # Text Hierarchy
    "charcoal": "333333",    # Body text
    "gray": "666666",        # Secondary text
    "lightGray": "999999",   # Captions

    # Backgrounds
    "white": "FFFFFF",       # Primary
    "offWhite": "F8F8F8",    # Subtle variation
    "paleGray": "E8E8E8",    # Dividers

    # Charts (ordered)
    "charts": ["003366", "0099CC", "666666", "999999", "CCCCCC", "333333"]
}

# Create a new presentation
prs = Presentation()
prs.slide_width = Inches(10)
prs.slide_height = Inches(5.625)

# Slide 1: Title Slide (Minimal, Professional)
slide = prs.slides.add_slide(prs.slide_layouts[6])  # Blank layout

# White background
slide.background.fill.solid()
slide.background.fill.fore_color.rgb = RGBColor.from_string(colors["white"])

# Thin navy accent line
accent_line = slide.shapes.add_shape(1, Inches(0.5), Inches(2.5), Inches(9), Pt(1))
accent_line.fill.solid()
accent_line.fill.fore_color.rgb = RGBColor.from_string(colors["navy"])
accent_line.line.fill.background()

# Title - Light weight
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(2), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Strategic Cost Optimization Initiative"
title_frame.paragraphs[0].font.name = "Calibri Light"
title_frame.paragraphs[0].font.size = Pt(44)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Subtitle
subtitle_box = slide.shapes.add_textbox(Inches(0.5), Inches(3), Inches(9), Inches(0.5))
subtitle_frame = subtitle_box.text_frame
subtitle_frame.text = "Executive Briefing"
subtitle_frame.paragraphs[0].font.name = "Calibri Light"
subtitle_frame.paragraphs[0].font.size = Pt(18)
subtitle_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["charcoal"])

# Date
date_box = slide.shapes.add_textbox(Inches(0.5), Inches(4), Inches(9), Inches(0.3))
date_frame = date_box.text_frame
date_frame.text = "January 2025"
date_frame.paragraphs[0].font.name = "Calibri"
date_frame.paragraphs[0].font.size = Pt(14)
date_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["lightGray"])

# Slide 2: Executive Summary
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Executive Summary"
title_frame.paragraphs[0].font.name = "Calibri"
title_frame.paragraphs[0].font.size = Pt(28)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Title underline
underline = slide.shapes.add_shape(1, Inches(0.5), Inches(1.25), Inches(9), Pt(0.5))
underline.fill.solid()
underline.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
underline.line.fill.background()

# Key findings boxes
findings = [
    "Operating costs can be reduced by 25% within 18 months",
    "Digital automation presents $15M in annual savings opportunity",
    "Organizational restructuring will improve efficiency by 35%"
]

for idx, finding in enumerate(findings):
    y_pos = Inches(1.75 + idx * 0.9)

    # Box background
    box_shape = slide.shapes.add_shape(1, Inches(0.5), y_pos, Inches(9), Inches(0.8))
    box_shape.fill.solid()
    box_shape.fill.fore_color.rgb = RGBColor.from_string(colors["offWhite"])
    box_shape.line.color.rgb = RGBColor.from_string(colors["paleGray"])
    box_shape.line.width = Pt(0.5)

    # Number (teal accent)
    num_box = slide.shapes.add_textbox(Inches(0.75), y_pos + Inches(0.2), Inches(0.5), Inches(0.4))
    num_frame = num_box.text_frame
    num_frame.text = str(idx + 1)
    num_frame.paragraphs[0].font.name = "Calibri"
    num_frame.paragraphs[0].font.size = Pt(24)
    num_frame.paragraphs[0].font.bold = True
    num_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["teal"])

    # Text
    text_box = slide.shapes.add_textbox(Inches(1.5), y_pos + Inches(0.25), Inches(7.5), Inches(0.3))
    text_frame = text_box.text_frame
    text_frame.text = finding
    text_frame.paragraphs[0].font.name = "Calibri"
    text_frame.paragraphs[0].font.size = Pt(12)
    text_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["charcoal"])

# Slide 3: Current State Analysis - Chart
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Current State: Rising Operational Costs"
title_frame.paragraphs[0].font.name = "Calibri"
title_frame.paragraphs[0].font.size = Pt(28)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Title underline
underline = slide.shapes.add_shape(1, Inches(0.5), Inches(1.25), Inches(9), Pt(0.5))
underline.fill.solid()
underline.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
underline.line.fill.background()

# Chart data
chart_data = CategoryChartData()
chart_data.categories = ['Q1 2024', 'Q2 2024', 'Q3 2024', 'Q4 2024']
chart_data.add_series('Operating Costs ($M)', (42, 48, 54, 58))

# Add chart
x, y, cx, cy = Inches(0.75), Inches(1.75), Inches(8.5), Inches(3)
chart = slide.shapes.add_chart(
    XL_CHART_TYPE.COLUMN_CLUSTERED, x, y, cx, cy, chart_data
).chart

# Style the chart with consulting colors
chart.has_legend = False  # Clean look, no legend needed for single series

# Apply navy color to columns
series = chart.series[0]
fill = series.format.fill
fill.solid()
fill.fore_color.rgb = RGBColor.from_string(colors["navy"])

# Add data labels
series.has_data_labels = True
data_labels = series.data_labels
data_labels.font.size = Pt(10)
data_labels.font.name = "Calibri"
data_labels.font.color.rgb = RGBColor.from_string(colors["charcoal"])
data_labels.position = 2  # Above

# Style axes
category_axis = chart.category_axis
category_axis.tick_labels.font.size = Pt(10)
category_axis.tick_labels.font.name = "Calibri"
category_axis.tick_labels.font.color.rgb = RGBColor.from_string(colors["gray"])

value_axis = chart.value_axis
value_axis.tick_labels.font.size = Pt(10)
value_axis.tick_labels.font.name = "Calibri"
value_axis.tick_labels.font.color.rgb = RGBColor.from_string(colors["gray"])
value_axis.has_major_gridlines = True
value_axis.major_gridlines.format.line.fill.solid()
value_axis.major_gridlines.format.line.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
value_axis.major_gridlines.format.line.width = Pt(0.5)

# Add insight text
insight_box = slide.shapes.add_textbox(Inches(0.75), Inches(4.9), Inches(8.5), Inches(0.3))
insight_frame = insight_box.text_frame
insight_frame.text = "38% increase in operational costs over 4 quarters requires immediate action"
insight_frame.paragraphs[0].font.name = "Calibri"
insight_frame.paragraphs[0].font.size = Pt(11)
insight_frame.paragraphs[0].font.italic = True
insight_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["gray"])

# Slide 4: Framework
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Cost Optimization Framework"
title_frame.paragraphs[0].font.name = "Calibri"
title_frame.paragraphs[0].font.size = Pt(28)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Title underline
underline = slide.shapes.add_shape(1, Inches(0.5), Inches(1.25), Inches(9), Pt(0.5))
underline.fill.solid()
underline.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
underline.line.fill.background()

# Four pillars
pillars = [
    ("Technology", "AI & Automation\n• Predictive analytics\n• Process automation\n• Cloud migration"),
    ("Process", "Optimization\n• Workflow redesign\n• Lean methodology\n• Waste elimination"),
    ("People", "Efficiency\n• Skills development\n• Performance mgmt\n• Resource allocation"),
    ("Governance", "Control\n• Cost monitoring\n• Budget discipline\n• ROI tracking")
]

for idx, (pillar_name, pillar_desc) in enumerate(pillars):
    x_pos = Inches(0.75 + idx * 2.25)

    # Pillar box (outline only)
    pillar_box = slide.shapes.add_shape(1, x_pos, Inches(2), Inches(2), Inches(2.5))
    pillar_box.fill.background()  # No fill
    pillar_box.line.color.rgb = RGBColor.from_string(colors["navy"])
    pillar_box.line.width = Pt(1)

    # Pillar name (teal accent)
    name_box = slide.shapes.add_textbox(x_pos, Inches(2.1), Inches(2), Inches(0.3))
    name_frame = name_box.text_frame
    name_frame.text = pillar_name
    name_frame.paragraphs[0].alignment = PP_ALIGN.CENTER
    name_frame.paragraphs[0].font.name = "Calibri"
    name_frame.paragraphs[0].font.size = Pt(14)
    name_frame.paragraphs[0].font.bold = True
    name_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["teal"])

    # Pillar description
    desc_box = slide.shapes.add_textbox(x_pos + Inches(0.1), Inches(2.5), Inches(1.8), Inches(1.8))
    desc_frame = desc_box.text_frame
    desc_frame.text = pillar_desc
    desc_frame.word_wrap = True
    for paragraph in desc_frame.paragraphs:
        paragraph.font.name = "Calibri"
        paragraph.font.size = Pt(10)
        paragraph.font.color.rgb = RGBColor.from_string(colors["charcoal"])

# Slide 5: Recommendations
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Strategic Recommendations"
title_frame.paragraphs[0].font.name = "Calibri"
title_frame.paragraphs[0].font.size = Pt(28)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Title underline
underline = slide.shapes.add_shape(1, Inches(0.5), Inches(1.25), Inches(9), Pt(0.5))
underline.fill.solid()
underline.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
underline.line.fill.background()

# Recommendations
recommendations = [
    ("Implement AI-Powered Analytics Platform", "$5M savings"),
    ("Automate Core Business Processes", "$4M savings"),
    ("Migrate Infrastructure to Cloud", "$3M savings"),
    ("Restructure Organization for Efficiency", "$2M savings"),
    ("Establish Cost Control Governance", "$1M savings")
]

for idx, (rec_title, rec_value) in enumerate(recommendations):
    y_pos = Inches(1.6 + idx * 0.6)

    # Number circle (teal)
    circle = slide.shapes.add_shape(9, Inches(0.75), y_pos, Inches(0.35), Inches(0.35))  # Circle
    circle.fill.solid()
    circle.fill.fore_color.rgb = RGBColor.from_string(colors["teal"])
    circle.line.fill.background()

    # Number text
    num_box = slide.shapes.add_textbox(Inches(0.75), y_pos + Inches(0.05), Inches(0.35), Inches(0.25))
    num_frame = num_box.text_frame
    num_frame.text = str(idx + 1)
    num_frame.paragraphs[0].alignment = PP_ALIGN.CENTER
    num_frame.paragraphs[0].font.name = "Calibri"
    num_frame.paragraphs[0].font.size = Pt(12)
    num_frame.paragraphs[0].font.bold = True
    num_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["white"])

    # Recommendation text
    text_box = slide.shapes.add_textbox(Inches(1.25), y_pos, Inches(6), Inches(0.35))
    text_frame = text_box.text_frame
    text_frame.text = rec_title
    text_frame.paragraphs[0].font.name = "Calibri"
    text_frame.paragraphs[0].font.size = Pt(12)
    text_frame.paragraphs[0].font.bold = True
    text_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

    # Value text
    value_box = slide.shapes.add_textbox(Inches(7.5), y_pos, Inches(2), Inches(0.35))
    value_frame = value_box.text_frame
    value_frame.text = rec_value
    value_frame.paragraphs[0].alignment = PP_ALIGN.RIGHT
    value_frame.paragraphs[0].font.name = "Calibri"
    value_frame.paragraphs[0].font.size = Pt(12)
    value_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["gray"])

# Total line
total_line = slide.shapes.add_shape(1, Inches(0.75), Inches(4.8), Inches(8.75), Pt(0.5))
total_line.fill.solid()
total_line.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
total_line.line.fill.background()

# Total text
total_box = slide.shapes.add_textbox(Inches(6), Inches(4.9), Inches(1.5), Inches(0.3))
total_frame = total_box.text_frame
total_frame.text = "Total Annual:"
total_frame.paragraphs[0].alignment = PP_ALIGN.RIGHT
total_frame.paragraphs[0].font.name = "Calibri"
total_frame.paragraphs[0].font.size = Pt(12)
total_frame.paragraphs[0].font.bold = True
total_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

total_value_box = slide.shapes.add_textbox(Inches(7.5), Inches(4.9), Inches(2), Inches(0.3))
total_value_frame = total_value_box.text_frame
total_value_frame.text = "$15M savings"
total_value_frame.paragraphs[0].alignment = PP_ALIGN.RIGHT
total_value_frame.paragraphs[0].font.name = "Calibri"
total_value_frame.paragraphs[0].font.size = Pt(12)
total_value_frame.paragraphs[0].font.bold = True
total_value_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["teal"])

# Slide 6: Implementation Roadmap
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Title
title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.5), Inches(9), Inches(0.5))
title_frame = title_box.text_frame
title_frame.text = "Implementation Roadmap 2025-2026"
title_frame.paragraphs[0].font.name = "Calibri"
title_frame.paragraphs[0].font.size = Pt(28)
title_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Title underline
underline = slide.shapes.add_shape(1, Inches(0.5), Inches(1.25), Inches(9), Pt(0.5))
underline.fill.solid()
underline.fill.fore_color.rgb = RGBColor.from_string(colors["paleGray"])
underline.line.fill.background()

# Timeline
phases = [
    ("Phase 1: Foundation", "Q1-Q2 2025", ["Technology assessment", "Process mapping", "Team formation"]),
    ("Phase 2: Implementation", "Q3-Q4 2025", ["System deployment", "Process redesign", "Training program"]),
    ("Phase 3: Optimization", "Q1-Q2 2026", ["Performance tuning", "Scale operations", "Continuous improvement"])
]

for idx, (phase_name, phase_time, phase_tasks) in enumerate(phases):
    y_pos = Inches(1.75 + idx * 1.1)

    # Timeline bar
    bar = slide.shapes.add_shape(1, Inches(0.75), y_pos, Inches(8.5), Inches(0.8))
    bar.fill.solid()
    if idx == 0:
        bar.fill.fore_color.rgb = RGBColor.from_string(colors["navy"])
    elif idx == 1:
        bar.fill.fore_color.rgb = RGBColor.from_string(colors["teal"])
    else:
        bar.fill.fore_color.rgb = RGBColor.from_string(colors["gray"])
    bar.line.fill.background()

    # Phase name
    name_box = slide.shapes.add_textbox(Inches(0.9), y_pos + Inches(0.1), Inches(3), Inches(0.3))
    name_frame = name_box.text_frame
    name_frame.text = phase_name
    name_frame.paragraphs[0].font.name = "Calibri"
    name_frame.paragraphs[0].font.size = Pt(12)
    name_frame.paragraphs[0].font.bold = True
    name_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["white"])

    # Phase time
    time_box = slide.shapes.add_textbox(Inches(0.9), y_pos + Inches(0.35), Inches(3), Inches(0.2))
    time_frame = time_box.text_frame
    time_frame.text = phase_time
    time_frame.paragraphs[0].font.name = "Calibri"
    time_frame.paragraphs[0].font.size = Pt(10)
    time_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["white"])

    # Phase tasks
    tasks_text = " • ".join(phase_tasks)
    tasks_box = slide.shapes.add_textbox(Inches(4), y_pos + Inches(0.25), Inches(5), Inches(0.3))
    tasks_frame = tasks_box.text_frame
    tasks_frame.text = tasks_text
    tasks_frame.paragraphs[0].font.name = "Calibri"
    tasks_frame.paragraphs[0].font.size = Pt(10)
    tasks_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["white"])

# Slide 7: Questions
slide = prs.slides.add_slide(prs.slide_layouts[6])

# Clean white background
slide.background.fill.solid()
slide.background.fill.fore_color.rgb = RGBColor.from_string(colors["white"])

# Centered "Questions?" text
questions_box = slide.shapes.add_textbox(Inches(2), Inches(2.3), Inches(6), Inches(1))
questions_frame = questions_box.text_frame
questions_frame.text = "Questions?"
questions_frame.paragraphs[0].alignment = PP_ALIGN.CENTER
questions_frame.paragraphs[0].font.name = "Calibri Light"
questions_frame.paragraphs[0].font.size = Pt(48)
questions_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["navy"])

# Subtle teal accent line below
accent = slide.shapes.add_shape(1, Inches(4), Inches(3.5), Inches(2), Pt(2))
accent.fill.solid()
accent.fill.fore_color.rgb = RGBColor.from_string(colors["teal"])
accent.line.fill.background()

# Contact info (optional)
contact_box = slide.shapes.add_textbox(Inches(3), Inches(4), Inches(4), Inches(0.5))
contact_frame = contact_box.text_frame
contact_frame.text = "consulting@example.com"
contact_frame.paragraphs[0].alignment = PP_ALIGN.CENTER
contact_frame.paragraphs[0].font.name = "Calibri"
contact_frame.paragraphs[0].font.size = Pt(12)
contact_frame.paragraphs[0].font.color.rgb = RGBColor.from_string(colors["lightGray"])

# Save the presentation
timestamp = datetime.now().strftime("%Y%m%d-%H%M%S")
output_path = f'presentation-strategic-cost-optimization-{timestamp}.pptx'
prs.save(output_path)
print(f"✅ Consulting presentation created successfully: {output_path}")
print(f"   - Total Slides: 7")
print(f"   - Template: Classical Consulting")
print(f"   - Primary Color: Navy #003366")
print(f"   - Accent Color: Teal #0099CC")
print(f"   - Typography: Calibri")
print(f"   - Style: Minimal, Professional")