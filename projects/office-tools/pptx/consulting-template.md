# Classical Consulting PowerPoint Template System
*Version: 2025.01 | Style: Minimal Professional*

## 🎯 Design Philosophy

### Core Principles
- **Clarity First**: Content drives design, not vice versa
- **Professional Restraint**: Minimal colors, maximum impact
- **White Space**: Let the content breathe
- **Hierarchy**: Clear visual structure guides the eye

### Brand Identity
- **Primary**: Navy Blue #003366
- **Accent**: Teal #0099CC (sparingly used)
- **Typography**: Calibri or Arial
- **Layout**: 16:9 ratio, clean margins

### Color System
```javascript
const colors = {
  // Primary Palette
  navy: "003366",        // Main headers, emphasis
  teal: "0099CC",        // Accent only
  
  // Text Hierarchy
  charcoal: "333333",    // Body text
  gray: "666666",        // Secondary text
  lightGray: "999999",   // Captions
  
  // Backgrounds
  white: "FFFFFF",       // Primary
  offWhite: "F8F8F8",    // Subtle variation
  paleGray: "E8E8E8",    // Dividers
  
  // Charts (ordered)
  charts: ["003366", "0099CC", "666666", "999999", "CCCCCC", "333333"]
}
```

### Typography Scale
| Element | Size | Weight | Color | Usage |
|---------|------|--------|-------|--------|
| Cover Title | 44pt | Light | Navy | Title slides |
| Section Title | 36pt | Light | Navy | Dividers |
| Slide Title | 28pt | Regular | Navy | Content slides |
| Subtitle | 18pt | Light | Charcoal | Supporting titles |
| Body Text | 14pt | Regular | Charcoal | Main content |
| Bullet Level 1 | 14pt | Regular | Charcoal | Primary points |
| Bullet Level 2 | 12pt | Regular | Gray | Sub-points |
| Caption | 10pt | Regular | LightGray | Charts/sources |
| Footer | 9pt | Regular | LightGray | Page numbers |

## 📐 Grid System

```
Page Grid:
├─ Margins: 0.5" all sides
├─ Title area: 0.5" - 1.5" from top
├─ Content area: 1.75" - 5.25" from top
└─ Footer area: 5.4" - 5.625" from top

Column Grid (for multi-column layouts):
├─ 2-column: 4.75" each with 0.5" gutter
├─ 3-column: 3" each with 0.5" gutters
└─ 4-column: 2.19" each with 0.31" gutters
```

## 📑 Slide Templates

### 1. Title Slide
```
Background: White
Structure:
├─ Thin navy line: 0.02" at y:2.5
├─ Title: 44pt light navy at x:0.5 y:2
├─ Subtitle: 18pt light charcoal at x:0.5 y:3
├─ Date: 14pt light gray at x:0.5 y:4
└─ Logo/Firm: Bottom-right, minimal
```

### 2. Section Divider
```
Background: White
Structure:
├─ Section number: 48pt light gray at x:0.5 y:2.5
├─ Section title: 36pt light navy at x:1.5 y:2.5
└─ Thin teal accent line below
```

### 3. Content Slide
```
Background: White
Structure:
├─ Title: 28pt navy at x:0.5 y:0.5
├─ Thin gray line: Under title at y:1.25
├─ Content area: x:0.5 y:1.75 w:9 h:3.5
└─ Page number: Bottom-right
```

### 4. Executive Summary
```
Background: White
Structure:
├─ Title: "Executive Summary"
├─ Key messages: 3-4 boxes
│   ├─ Box: Pale gray background
│   ├─ Number: 24pt teal
│   └─ Text: 12pt charcoal
└─ Bottom line: Bold statement
```

### 5. Framework Slide
```
Background: White
Structure:
├─ Title: Standard position
├─ Framework diagram:
│   ├─ Shapes: Navy outlines, no fill
│   ├─ Arrows: Thin, gray
│   └─ Labels: 12pt charcoal
└─ Insight box: Light gray bg
```

### 6. Data Visualization
```
Background: White
Chart specifications:
├─ Type: Bar/line preferred
├─ Colors: Chart sequence
├─ Gridlines: Minimal, light gray
├─ Data labels: Direct labeling
└─ Legend: Integrated in title
```

### 7. Recommendation Slide
```
Background: White
Structure:
├─ Title: "Recommendations"
├─ Numbered items: 
│   ├─ Number: Teal circle
│   ├─ Heading: Bold navy
│   └─ Detail: Regular charcoal
└─ Next steps: Bottom section
```

## 💻 Implementation Code

```javascript
// Consulting Template Implementation
const ConsultingSlide = {
  // Initialize presentation
  init: (pres) => {
    pres.layout = 'LAYOUT_16_9';
    pres.defineSlideMaster({
      title: 'CONSULTING_MASTER',
      margin: [0.5, 0.5, 0.5, 0.5]
    });
  },

  // Title slide
  title: (pres, title, subtitle, date) => {
    let slide = pres.addSlide();
    slide.background = { color: "FFFFFF" };
    
    // Accent line
    slide.addShape(pres.shapes.RECTANGLE, {
      x: 0.5, y: 2.5, w: 9, h: 0.02,
      fill: { color: "003366" }
    });
    
    // Title
    slide.addText(title, {
      x: 0.5, y: 2, w: 9, h: 0.5,
      fontSize: 44, color: "003366",
      fontFace: "Calibri Light"
    });
    
    // Subtitle
    if (subtitle) {
      slide.addText(subtitle, {
        x: 0.5, y: 3, w: 9, h: 0.5,
        fontSize: 18, color: "333333",
        fontFace: "Calibri Light"
      });
    }
    
    // Date
    if (date) {
      slide.addText(date, {
        x: 0.5, y: 4, w: 9, h: 0.3,
        fontSize: 14, color: "999999"
      });
    }
    
    return slide;
  },

  // Content slide with bullets
  bullets: (pres, title, points) => {
    let slide = pres.addSlide();
    slide.background = { color: "FFFFFF" };
    
    // Title
    slide.addText(title, {
      x: 0.5, y: 0.5, w: 9, h: 0.5,
      fontSize: 28, color: "003366"
    });
    
    // Title underline
    slide.addShape(pres.shapes.RECTANGLE, {
      x: 0.5, y: 1.25, w: 9, h: 0.01,
      fill: { color: "E8E8E8" }
    });
    
    // Bullet points
    let bulletArray = points.map(point => ({
      text: point,
      options: {
        bullet: { type: 'bullet', color: "003366" },
        fontSize: 14,
        color: "333333",
        indentLevel: 0
      }
    }));
    
    slide.addText(bulletArray, {
      x: 0.5, y: 1.75, w: 9, h: 3.5
    });
    
    // Page number
    slide.addText(slide.number, {
      x: 9, y: 5.4, w: 0.5, h: 0.2,
      fontSize: 9, color: "999999",
      align: "right"
    });
    
    return slide;
  },

  // Executive summary
  execSummary: (pres, keyPoints) => {
    let slide = pres.addSlide();
    slide.background = { color: "FFFFFF" };
    
    // Title
    slide.addText("Executive Summary", {
      x: 0.5, y: 0.5, w: 9, h: 0.5,
      fontSize: 28, color: "003366"
    });
    
    // Key message boxes
    keyPoints.forEach((point, idx) => {
      let yPos = 1.75 + (idx * 0.9);
      
      // Box background
      slide.addShape(pres.shapes.RECTANGLE, {
        x: 0.5, y: yPos, w: 9, h: 0.8,
        fill: { color: "F8F8F8" },
        line: { color: "E8E8E8", width: 0.5 }
      });
      
      // Number
      slide.addText(`${idx + 1}`, {
        x: 0.75, y: yPos + 0.2, w: 0.5, h: 0.4,
        fontSize: 24, color: "0099CC", bold: true
      });
      
      // Text
      slide.addText(point, {
        x: 1.5, y: yPos + 0.2, w: 7.75, h: 0.4,
        fontSize: 12, color: "333333"
      });
    });
    
    return slide;
  }
}
```

## 📊 Chart Guidelines

### Bar Charts
```javascript
{
  chartType: 'bar',
  colors: ['003366'],  // Single color preferred
  gridLines: { 
    major: { line: { color: 'E8E8E8', width: 0.5 } }
  },
  dataLabels: {
    showValue: true,
    position: 'outEnd',
    fontSize: 10,
    color: '333333'
  }
}
```

### Line Charts
```javascript
{
  chartType: 'line',
  colors: ['003366', '0099CC', '666666'],
  lineWidth: 2,
  markers: { size: 4, shape: 'circle' },
  gridLines: { horizontal: true, vertical: false }
}
```

## 🎯 Usage Guidelines

### Do's
- **Use white space** generously
- **Limit colors** to 2-3 per slide
- **One message** per slide
- **Direct labeling** on charts
- **Consistent alignment** throughout

### Don'ts
- No gradients or shadows
- No decorative elements
- No bold colors beyond accent
- No centered text (except titles)
- No animation/transitions

## 📝 Quick Reference

### Slide Creation Sequence
1. **Title Slide** → Clean, professional entry
2. **Executive Summary** → 3-4 key messages
3. **Situation** → Current state analysis
4. **Complication** → Challenges identified
5. **Resolution** → Recommendations
6. **Implementation** → Roadmap/timeline
7. **Appendix** → Supporting details

### Example Request Format
```
Create consulting presentation:
- Title: "Digital Transformation Strategy"
- Executive Summary: 3 key findings
- Current State: Market analysis chart
- Recommendations: 5 strategic initiatives
- Implementation: Timeline view
- Questions slide
```

### Visual Hierarchy Checklist
- [ ] Navy for primary emphasis
- [ ] Teal for selective highlighting only
- [ ] Gray scale for supporting content
- [ ] White space comprises 40%+ of slide
- [ ] Maximum 3 font sizes per slide
- [ ] Consistent left alignment

## 🔧 Advanced Patterns

### The McKinsey Rule
- 3 points per slide maximum
- Each point = one complete thought
- Supporting data on separate slides

### The Pyramid Principle
```
Main Message
├─ Supporting Point 1
│  ├─ Evidence A
│  └─ Evidence B
├─ Supporting Point 2
│  ├─ Evidence C
│  └─ Evidence D
└─ Supporting Point 3
   ├─ Evidence E
   └─ Evidence F
```

### Data-to-Insight Ratio
- 30% data visualization
- 70% insight and implications
- Always answer "So what?"

---
*This template embodies consulting best practices: clarity, professionalism, and impact through simplicity.*
