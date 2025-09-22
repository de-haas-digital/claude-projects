# T-Business PowerPoint Template System
*Version: 2025.03 | Based on: T_business_slide_library_en.pptx (177 slides)*

## 🎨 Visual Design Language

### Brand Identity
- **Primary**: Magenta #E20074 (Deutsche Telekom signature)
- **Logo**: "T-Business" white on magenta or magenta on white
- **Typography**: Arial (all weights)
- **Layout**: 16:9 ratio, 10" × 5.625"

### Color System
```javascript
const colors = {
  // Brand
  magenta: "E20074",
  magentaDark: "B7005C", 
  
  // Secondary Palette
  turquoise: "00B4C9",
  yellow: "FFCC00",
  blue: "0066CC",
  purple: "6633CC",
  green: "66B245",
  
  // Neutrals
  white: "FFFFFF",
  gray600: "666666",    // Text
  gray400: "999999",    // Secondary text
  gray200: "E5E5E5",    // Backgrounds
  
  // Chart sequence (in order)
  charts: ["E20074", "00B4C9", "FFCC00", "0066CC", "999999", "66B245"]
}
```

### Typography Scale
| Element | Size | Weight | Color | Usage |
|---------|------|--------|-------|--------|
| Presentation Title | 60pt | Bold | White | Title slides |
| Section Number | 72pt | Bold | White | Dividers |
| Section Title | 48pt | Regular | White | Dividers |
| Slide Title | 40pt | Regular | Gray600 | Content slides |
| Content Heading | 24pt | Bold | Gray600 | Sections |
| Body Text | 18pt | Regular | Gray600 | Main content |
| Bullet Points | 16pt | Regular | Gray600 | Lists |
| Caption | 14pt | Regular | Gray400 | Supporting |
| Footnote | 9pt | Regular | Gray400 | Footer |

## 📐 Slide Templates

### 1. Title Slide (Full Magenta)
```
Background: Magenta #E20074
Structure:
├─ Logo: T-Business (bottom-left, white)
├─ Title: 60pt bold white, left-aligned at x:1 y:1.8
└─ Subtitle: 24pt white, left-aligned at x:1 y:3.2
```

### 2. Section Divider
```
Background: Magenta #E20074
Structure:
├─ Number: 72pt bold white at x:1 y:2 (e.g., "01")
├─ Title: 48pt white at x:2.5 y:2
└─ Logo: T-Business (bottom-left)
```

### 3. Content Slide
```
Background: White
Structure:
├─ Accent: Magenta bar (0.15" wide) on left edge
├─ Title: 40pt gray600 at x:0.5 y:0.3
├─ Content area: x:0.5 y:1.8 w:9 h:3.5
└─ Footer: 9pt gray400 with page number
```

### 4. Key Message Slide
```
Background: Light Gray #E5E5E5
Structure:
├─ Accent bar: Magenta horizontal line at y:1.5
├─ Title: 24pt bold magenta
├─ Message: 20pt gray600
└─ Stats: 3 boxes with value (36pt magenta) + label (14pt gray)
```

### 5. Gradient Slide
```
Background: Split design
Structure:
├─ Left (60%): Magenta background
├─ Right (40%): Turquoise/gradient
├─ Title: On magenta side, white text
└─ Content: Can be on either side
```

### 6. Chart Slide
```
Base: Content slide layout
Chart specs:
├─ Colors: Use chart sequence
├─ Grid: Light gray
├─ Labels: 12pt gray600
└─ Legend: Bottom position
```

## 🔧 Implementation Code

```javascript
// Quick implementation starter
const TBusinessSlide = {
  // Add title slide
  title: (pres, title, subtitle) => {
    let slide = pres.addSlide();
    slide.background = { color: "E20074" };
    
    // Logo area
    slide.addShape(pres.shapes.RECTANGLE, {
      x: 0.5, y: 4.5, w: 2, h: 0.6,
      fill: { color: "FFFFFF" }
    });
    slide.addText("T-Business", {
      x: 0.5, y: 4.6, w: 2, h: 0.4,
      fontSize: 18, bold: true, color: "E20074",
      align: "center"
    });
    
    // Title
    slide.addText(title, {
      x: 1, y: 1.8, w: 8, h: 1.5,
      fontSize: 60, bold: true, color: "FFFFFF"
    });
    
    // Subtitle
    if (subtitle) {
      slide.addText(subtitle, {
        x: 1, y: 3.2, w: 8, h: 0.8,
        fontSize: 24, color: "FFFFFF"
      });
    }
    return slide;
  },
  
  // Add content slide
  content: (pres, title) => {
    let slide = pres.addSlide();
    slide.background = { color: "FFFFFF" };
    
    // Magenta accent
    slide.addShape(pres.shapes.RECTANGLE, {
      x: 0, y: 0, w: 0.15, h: 1.2,
      fill: { color: "E20074" }
    });
    
    // Title
    slide.addText(title, {
      x: 0.5, y: 0.3, w: 9, h: 0.8,
      fontSize: 40, color: "666666"
    });
    
    return slide;
  }
}
```

## 📋 Usage Instructions

### Basic Request Format
```
Create a T-Business presentation about [topic]:
1. Title: "[Main Title]" / "[Subtitle]"
2. Agenda with [X] sections
3. Section: "[Name]" with [content type]
4. [Additional slides as needed]
```

### Slide Type Keywords
- **"Title slide"** → Full magenta background
- **"Section"** or **"Divider"** → Number + section name
- **"Content"** → Standard white slide
- **"Key message"** → Gray background with stats
- **"Chart"** → With T-Business color sequence
- **"Thank you"** → Closing slide

### Example Request
```
Create T-Business presentation:
- Title: "Q4 Results 2024"
- Section 01: Financial Overview
- Chart showing quarterly revenue growth
- Key message with 3 KPIs
- Thank you slide
```

## ⚡ Quick Reference Card

**Essential Elements:**
- Magenta #E20074 = Brand identity
- Arial = All text
- 60/48/40pt = Title hierarchy
- White/Gray = Background options
- T-Business = Logo text

**File References:**
- Full template: `t-business-template.js`
- Simple example: `t-business-template-simple.js`
- Original: `T_business_slide_library_en.pptx`

---
*This is a complete T-Business template reference. No additional files needed.*
