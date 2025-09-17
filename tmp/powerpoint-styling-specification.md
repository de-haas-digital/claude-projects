# PowerPoint Styling, Fonts & Branding Specification

## Table of Contents
1. [Font Styling & Typography](#font-styling--typography)
2. [Color Systems & Branding](#color-systems--branding)
3. [Layout & Spacing](#layout--spacing)
4. [Master Slides & Templates](#master-slides--templates)
5. [Consistent Styling Patterns](#consistent-styling-patterns)
6. [Implementation Examples](#implementation-examples)

## Font Styling & Typography

### Font Properties
PowerPoint supports these font properties:
```javascript
{
  fontFace: "Arial",        // Font family name
  fontSize: 24,             // Size in points (pt)
  bold: true,               // Bold weight
  italic: true,             // Italic style
  underline: true,          // Underline decoration
  strike: true,             // Strikethrough
  color: "363636",          // Text color (hex without #)
  transparency: 50,         // 0-100 (0=opaque, 100=transparent)
  highlight: "FFFF00",      // Background highlight color
  subscript: true,          // Subscript text
  superscript: true,        // Superscript text
  charSpacing: 2,           // Character spacing in points
  lineSpacing: 150,         // Line height percentage (100 = normal)
  paraSpaceAfter: 12,       // Space after paragraph (points)
  paraSpaceBefore: 12       // Space before paragraph (points)
}
```

### Typography Hierarchy
Professional presentations use consistent type hierarchy:

```javascript
const typography = {
  // Title slides
  mainTitle: {
    fontSize: 44,
    bold: true,
    fontFace: "Arial",
    color: "2E74B5"
  },
  
  // Slide headers
  slideTitle: {
    fontSize: 36,
    bold: true,
    fontFace: "Arial",
    color: "2E74B5"
  },
  
  // Section headers within content
  sectionHeader: {
    fontSize: 24,
    bold: true,
    fontFace: "Arial",
    color: "363636"
  },
  
  // Body text
  body: {
    fontSize: 18,
    fontFace: "Arial",
    color: "363636"
  },
  
  // Captions and footnotes
  caption: {
    fontSize: 14,
    fontFace: "Arial",
    color: "666666",
    italic: true
  },
  
  // Emphasis text
  emphasis: {
    fontSize: 18,
    bold: true,
    fontFace: "Arial",
    color: "FF6B6B"
  }
};
```

### Font Pairing Guidelines
Choose one pairing for your entire presentation:

```javascript
const fontPairings = {
  // Classic/Corporate
  corporate: {
    heading: "Arial",
    body: "Arial"  // Most universally supported
  },
  
  // Modern/Clean
  modern: {
    heading: "Tahoma",
    body: "Verdana"  // Cross-platform compatible
  },
  
  // Elegant/Editorial
  editorial: {
    heading: "Georgia",      // Serif
    body: "Verdana"         // Sans-serif contrast
  },
  
  // Minimal/Tech
  tech: {
    heading: "Trebuchet MS",
    body: "Arial"  // Clean and readable
  }
};
```

## Color Systems & Branding

### Complete Color Palette
```javascript
const brandColors = {
  // Primary brand colors
  primary: {
    main: "2E74B5",      // Primary blue
    light: "4B93DB",     // Lighter variant
    dark: "185087",      // Darker variant
    contrast: "FFFFFF"   // Text on primary
  },
  
  // Secondary colors
  secondary: {
    main: "FF6B6B",      // Secondary red
    light: "FF8E8E",
    dark: "E54949",
    contrast: "FFFFFF"
  },
  
  // Accent colors
  accent: {
    success: "4ABA95",   // Green
    warning: "FAAD32",   // Yellow
    error: "DE4949",     // Red
    info: "4B93DB"       // Blue
  },
  
  // Neutral colors
  neutral: {
    white: "FFFFFF",
    gray100: "F5F5F5",   // Lightest gray
    gray200: "EEEEEE",
    gray300: "E0E0E0",
    gray400: "BDBDBD",
    gray500: "9E9E9E",
    gray600: "757575",
    gray700: "616161",
    gray800: "424242",
    gray900: "212121",
    black: "000000"
  }
};
```

### Color Usage Rules
```javascript
const colorUsage = {
  // Text colors
  text: {
    primary: brandColors.neutral.gray900,    // Main text
    secondary: brandColors.neutral.gray700,  // Secondary text
    disabled: brandColors.neutral.gray500,   // Disabled text
    inverse: brandColors.neutral.white       // Text on dark bg
  },
  
  // Background colors
  background: {
    default: brandColors.neutral.white,
    paper: brandColors.neutral.gray100,
    dark: brandColors.primary.main,
    accent: brandColors.secondary.light
  },
  
  // Chart colors (in order of use)
  charts: [
    brandColors.primary.main,
    brandColors.secondary.main,
    brandColors.accent.success,
    brandColors.accent.warning,
    "6BC9AA",  // Aqua
    "7971D9",  // Violet
    "E884A6",  // Magenta
    "F78E6A"   // Orange
  ]
};
```

## Layout & Spacing

### Spacing System
Use consistent spacing throughout:
```javascript
const spacing = {
  // Base unit: 0.25"
  xs: 0.125,   // 1/8"
  sm: 0.25,    // 1/4"
  md: 0.5,     // 1/2"
  lg: 0.75,    // 3/4"
  xl: 1.0,     // 1"
  xxl: 1.5,    // 1.5"
  xxxl: 2.0    // 2"
};

// Usage example
const margins = {
  slide: spacing.md,           // 0.5" from edges
  betweenElements: spacing.sm, // 0.25" between elements
  textPadding: spacing.sm,     // 0.25" inside text boxes
  sectionGap: spacing.xl       // 1" between major sections
};
```

### Grid System
Use a consistent grid for alignment:
```javascript
const grid = {
  columns: 12,
  columnWidth: 0.75,  // 10" / 12 columns ≈ 0.75"
  gutterWidth: 0.25,  // Space between columns
  
  // Helper function to calculate positions
  getX: (col) => spacing.md + (col * (0.75 + 0.25)),
  getWidth: (span) => (span * 0.75) + ((span - 1) * 0.25)
};

// Example: 3-column layout
const threeColLayout = {
  col1: { x: grid.getX(0), w: grid.getWidth(4) },  // Cols 1-4
  col2: { x: grid.getX(4), w: grid.getWidth(4) },  // Cols 5-8
  col3: { x: grid.getX(8), w: grid.getWidth(4) }   // Cols 9-12
};
```

## Master Slides & Templates

### Creating Reusable Styles
```javascript
class PresentationTheme {
  constructor(brandColors) {
    this.colors = brandColors;
    this.fonts = fontPairings.corporate;
    this.spacing = spacing;
  }
  
  // Apply consistent background to all slides
  applyBackground(slide, type = 'default') {
    const backgrounds = {
      default: { color: this.colors.neutral.white },
      dark: { color: this.colors.primary.main },
      gradient: { 
        color: this.colors.primary.light,
        transparency: 20 
      },
      image: { 
        path: "background.jpg",
        transparency: 30
      }
    };
    
    slide.background = backgrounds[type];
  }
  
  // Add consistent header to slides
  addHeader(slide, title, subtitle = null) {
    // Title
    slide.addText(title, {
      x: this.spacing.md,
      y: this.spacing.md,
      w: 9,
      h: 1,
      fontSize: 36,
      bold: true,
      fontFace: this.fonts.heading,
      color: this.colors.primary.main,
      align: "left"
    });
    
    // Optional subtitle
    if (subtitle) {
      slide.addText(subtitle, {
        x: this.spacing.md,
        y: 1.5,
        w: 9,
        h: 0.5,
        fontSize: 18,
        fontFace: this.fonts.body,
        color: this.colors.text.secondary,
        align: "left"
      });
    }
    
    // Decorative line
    slide.addShape(pres.shapes.LINE, {
      x: this.spacing.md,
      y: subtitle ? 2.2 : 1.7,
      w: 9,
      h: 0,
      line: { 
        color: this.colors.primary.main, 
        width: 2 
      }
    });
  }
  
  // Add footer with page numbers
  addFooter(slide, pageNum, totalPages) {
    const footerY = 5.2;
    
    // Company name
    slide.addText("Your Company Name", {
      x: this.spacing.md,
      y: footerY,
      w: 3,
      h: 0.3,
      fontSize: 10,
      fontFace: this.fonts.body,
      color: this.colors.text.secondary
    });
    
    // Page number
    slide.addText(`${pageNum} / ${totalPages}`, {
      x: 6.5,
      y: footerY,
      w: 3,
      h: 0.3,
      fontSize: 10,
      fontFace: this.fonts.body,
      color: this.colors.text.secondary,
      align: "right"
    });
  }
}
```

## Consistent Styling Patterns

### Button Styles
```javascript
const buttonStyles = {
  primary: {
    fill: { color: brandColors.primary.main },
    line: { color: brandColors.primary.main },
    textColor: brandColors.neutral.white,
    hover: { color: brandColors.primary.dark }
  },
  
  secondary: {
    fill: { color: brandColors.neutral.white },
    line: { color: brandColors.primary.main, width: 2 },
    textColor: brandColors.primary.main
  },
  
  ghost: {
    fill: { transparency: 100 },
    line: { transparency: 100 },
    textColor: brandColors.primary.main
  }
};

// Create button function
function addButton(slide, text, style = 'primary', x, y) {
  const btnStyle = buttonStyles[style];
  const btnWidth = 2.5;
  const btnHeight = 0.6;
  
  // Button shape
  slide.addShape(pres.shapes.ROUNDED_RECTANGLE, {
    x: x,
    y: y,
    w: btnWidth,
    h: btnHeight,
    fill: btnStyle.fill,
    line: btnStyle.line,
    rectRadius: 0.1
  });
  
  // Button text
  slide.addText(text, {
    x: x,
    y: y,
    w: btnWidth,
    h: btnHeight,
    fontSize: 16,
    bold: true,
    color: btnStyle.textColor,
    align: "center",
    valign: "middle",
    fontFace: "Arial"
  });
}
```

### Card/Box Styles
```javascript
const cardStyles = {
  default: {
    fill: { color: brandColors.neutral.white },
    line: { color: brandColors.neutral.gray300, width: 1 },
    shadow: {
      type: 'outer',
      color: '000000',
      opacity: 10,
      blur: 5,
      offset: 2
    }
  },
  
  highlighted: {
    fill: { color: brandColors.primary.main },
    line: { transparency: 100 },
    textColor: brandColors.neutral.white
  },
  
  outlined: {
    fill: { transparency: 100 },
    line: { color: brandColors.primary.main, width: 2 }
  }
};
```

### Icon Integration
```javascript
const iconStyles = {
  // Standard icon properties
  default: {
    size: 0.4,  // 0.4" square
    color: brandColors.primary.main
  },
  
  // In-text icons
  inline: {
    size: 0.3,
    color: brandColors.text.primary,
    verticalAlign: -0.05  // Slight adjustment for alignment
  },
  
  // Large feature icons
  feature: {
    size: 1.0,
    color: brandColors.primary.light
  }
};
```

## Implementation Examples

### Complete Slide Example
```javascript
// Initialize theme
const theme = new PresentationTheme(brandColors);
const pres = new PptxGenJS();

// Title Slide
let titleSlide = pres.addSlide();
theme.applyBackground(titleSlide, 'dark');

// Add logo
titleSlide.addImage({
  path: "logo-white.png",
  x: 0.5,
  y: 0.5,
  w: 1.5,
  h: 0.5
});

// Main title
titleSlide.addText("Annual Report 2024", {
  x: 1,
  y: 2,
  w: 8,
  h: 1,
  fontSize: 48,
  bold: true,
  color: brandColors.neutral.white,
  fontFace: theme.fonts.heading,
  align: "center"
});

// Subtitle
titleSlide.addText("Building Tomorrow, Today", {
  x: 1,
  y: 3.2,
  w: 8,
  h: 0.5,
  fontSize: 24,
  color: brandColors.neutral.gray300,
  fontFace: theme.fonts.body,
  align: "center"
});

// Content Slide
let contentSlide = pres.addSlide();
theme.applyBackground(contentSlide);
theme.addHeader(contentSlide, "Key Achievements", "Fiscal Year 2024");

// Add styled cards
const achievements = [
  { icon: "trending-up", value: "+45%", label: "Revenue Growth" },
  { icon: "users", value: "2.3M", label: "Active Users" },
  { icon: "globe", value: "52", label: "Countries" }
];

achievements.forEach((item, index) => {
  const cardX = 0.5 + (index * 3.2);
  const cardY = 2.8;
  
  // Card background
  slide.addShape(pres.shapes.ROUNDED_RECTANGLE, {
    x: cardX,
    y: cardY,
    w: 3,
    h: 2,
    fill: cardStyles.default.fill,
    line: cardStyles.default.line,
    rectRadius: 0.1,
    shadow: cardStyles.default.shadow
  });
  
  // Icon (would need actual icon file)
  slide.addImage({
    path: `icons/${item.icon}.png`,
    x: cardX + 1.25,
    y: cardY + 0.3,
    w: 0.5,
    h: 0.5
  });
  
  // Value
  slide.addText(item.value, {
    x: cardX,
    y: cardY + 0.9,
    w: 3,
    h: 0.5,
    fontSize: 36,
    bold: true,
    color: brandColors.primary.main,
    align: "center",
    fontFace: theme.fonts.heading
  });
  
  // Label
  slide.addText(item.label, {
    x: cardX,
    y: cardY + 1.4,
    w: 3,
    h: 0.3,
    fontSize: 14,
    color: brandColors.text.secondary,
    align: "center",
    fontFace: theme.fonts.body
  });
});

theme.addFooter(contentSlide, 2, 10);
```

### Style Guidelines Summary

1. **Consistency is Key**
   - Use the same font pairings throughout
   - Stick to your defined color palette
   - Maintain consistent spacing

2. **Hierarchy Matters**
   - Clear size differences between heading levels
   - Use color and weight to show importance
   - Keep body text readable (18pt minimum)

3. **White Space is Your Friend**
   - Don't overcrowd slides
   - Use margins and padding consistently
   - Group related elements

4. **Brand Integration**
   - Use brand colors strategically
   - Include logo consistently
   - Maintain professional appearance

5. **Accessibility**
   - Ensure sufficient color contrast
   - Use large enough fonts
   - Avoid color as the only differentiator
