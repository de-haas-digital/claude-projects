# PowerPoint Styling Quick Reference Guide

## Basic Style Structure

```javascript
const PptxGenJS = require("pptxgenjs");

// Create your brand style object
const brandStyle = {
  // Color palette (NO # symbols!)
  colors: {
    primary: "2E74B5",      // Main brand color
    secondary: "FF6B6B",    // Secondary accent
    text: "363636",         // Dark gray for text
    textLight: "757575",    // Light gray for secondary text
    background: "FFFFFF",   // White background
    accent: "4ABA95"        // Green for success/highlights
  },
  
  // Typography
  fonts: {
    heading: "Arial",       // Or your brand font
    body: "Arial"          // Consistent with heading
  },
  
  // Standard sizes
  sizes: {
    h1: 44,                // Main titles
    h2: 36,                // Slide headers  
    h3: 24,                // Section headers
    body: 18,              // Body text (minimum)
    caption: 14            // Small text/footnotes
  }
};
```

## Applying Styles to Text

```javascript
// Title with brand styling
slide.addText("Your Title Here", {
  x: 0.5,
  y: 0.5,
  w: 9,
  h: 1,
  fontSize: brandStyle.sizes.h1,
  bold: true,
  color: brandStyle.colors.primary,
  fontFace: brandStyle.fonts.heading,
  align: "left"  // or "center", "right"
});

// Body text with styling
slide.addText("Your body content here", {
  x: 0.5,
  y: 1.8,
  w: 9,
  h: 3,
  fontSize: brandStyle.sizes.body,
  color: brandStyle.colors.text,
  fontFace: brandStyle.fonts.body,
  lineSpacing: 150  // 1.5x line height
});
```

## Creating Consistent Slide Layouts

```javascript
// Function to add consistent header to all slides
function addSlideHeader(slide, title, subtitle = "") {
  // Background bar
  slide.addShape(pres.shapes.RECTANGLE, {
    x: 0,
    y: 0,
    w: 10,
    h: 1,
    fill: { color: brandStyle.colors.primary }
  });
  
  // Title on colored background
  slide.addText(title, {
    x: 0.5,
    y: 0.2,
    w: 9,
    h: 0.6,
    fontSize: 32,
    bold: true,
    color: "FFFFFF",  // White text on dark background
    fontFace: brandStyle.fonts.heading
  });
  
  // Optional subtitle
  if (subtitle) {
    slide.addText(subtitle, {
      x: 0.5,
      y: 1.2,
      w: 9,
      h: 0.4,
      fontSize: 18,
      color: brandStyle.colors.textLight,
      fontFace: brandStyle.fonts.body
    });
  }
}

// Usage
let slide = pres.addSlide();
addSlideHeader(slide, "Q4 Results", "Financial Overview");
```

## Common Style Patterns

### 1. Two-Column Layout
```javascript
// Left column
slide.addText("Left Column Content", {
  x: 0.5,
  y: 2,
  w: 4.5,
  h: 3,
  fontSize: 18,
  color: brandStyle.colors.text
});

// Right column  
slide.addText("Right Column Content", {
  x: 5.5,
  y: 2,
  w: 4,
  h: 3,
  fontSize: 18,
  color: brandStyle.colors.text
});
```

### 2. Styled Bullet Lists
```javascript
slide.addText([
  { text: "First Point", options: { bullet: true } },
  { text: "Second Point", options: { bullet: true } },
  { text: "Third Point", options: { bullet: true } }
], {
  x: 0.5,
  y: 2,
  w: 9,
  h: 2,
  fontSize: 18,
  color: brandStyle.colors.text,
  fontFace: brandStyle.fonts.body,
  lineSpacing: 150,
  paraSpaceAfter: 12  // Space between bullets
});
```

### 3. Call-Out Box
```javascript
// Background shape
slide.addShape(pres.shapes.ROUNDED_RECTANGLE, {
  x: 1,
  y: 2,
  w: 8,
  h: 1.5,
  fill: { color: brandStyle.colors.primary, transparency: 10 },
  line: { color: brandStyle.colors.primary, width: 2 },
  rectRadius: 0.1
});

// Text in box
slide.addText("Important: This is a key message", {
  x: 1.3,
  y: 2.3,
  w: 7.4,
  h: 0.9,
  fontSize: 20,
  bold: true,
  color: brandStyle.colors.primary,
  align: "center",
  valign: "middle"
});
```

### 4. Footer with Page Numbers
```javascript
function addFooter(slide, pageNum, totalPages) {
  // Company name (left)
  slide.addText("© 2024 Your Company", {
    x: 0.5,
    y: 5.2,
    w: 4,
    h: 0.3,
    fontSize: 10,
    color: brandStyle.colors.textLight
  });
  
  // Page number (right)
  slide.addText(`${pageNum} / ${totalPages}`, {
    x: 8,
    y: 5.2,
    w: 1.5,
    h: 0.3,
    fontSize: 10,
    color: brandStyle.colors.textLight,
    align: "right"
  });
}
```

## Complete Example: Styled Slide

```javascript
const pres = new PptxGenJS();
pres.layout = 'LAYOUT_16x9';

// Create a professional slide
let slide = pres.addSlide();
slide.background = { color: brandStyle.colors.background };

// Add header
addSlideHeader(slide, "Key Achievements", "2024 Highlights");

// Add three metric cards
const metrics = [
  { value: "+45%", label: "Revenue Growth", color: brandStyle.colors.primary },
  { value: "2.3M", label: "Active Users", color: brandStyle.colors.secondary },
  { value: "98%", label: "Satisfaction", color: brandStyle.colors.accent }
];

metrics.forEach((metric, index) => {
  const x = 0.5 + (index * 3.2);
  const y = 2.5;
  
  // Metric value (large)
  slide.addText(metric.value, {
    x: x,
    y: y,
    w: 3,
    h: 1,
    fontSize: 48,
    bold: true,
    color: metric.color,
    align: "center"
  });
  
  // Metric label
  slide.addText(metric.label, {
    x: x,
    y: y + 1,
    w: 3,
    h: 0.5,
    fontSize: 16,
    color: brandStyle.colors.text,
    align: "center"
  });
});

// Add footer
addFooter(slide, 1, 10);

// Save
pres.writeFile({ fileName: "styled-presentation.pptx" });
```

## Pro Tips

1. **Consistency**: Define your styles once and reuse everywhere
2. **Hierarchy**: Use size and color to show importance
3. **Contrast**: Dark text on light backgrounds, light text on dark
4. **Spacing**: Don't crowd elements - use white space
5. **Alignment**: Align to invisible grid lines for professional look

## Color Combinations That Work

```javascript
// Professional Blue Theme
const blueTheme = {
  primary: "2E74B5",
  secondary: "FF6B6B", 
  success: "4ABA95",
  warning: "FAAD32",
  text: "2C3E50",
  background: "FFFFFF"
};

// Modern Purple Theme  
const purpleTheme = {
  primary: "7971D9",
  secondary: "E884A6",
  success: "4ABA95", 
  warning: "FAAD32",
  text: "333333",
  background: "FAF9F5"
};

// Corporate Green Theme
const greenTheme = {
  primary: "196E59",
  secondary: "F56D40",
  success: "4ABA95",
  warning: "FAAD32", 
  text: "212121",
  background: "FAFAFA"
};
```

## Chart Styling

```javascript
// Consistent chart colors
slide.addChart(pres.ChartType.bar, chartData, {
  x: 1,
  y: 2,
  w: 8,
  h: 3,
  chartColors: [
    brandStyle.colors.primary,
    brandStyle.colors.secondary,
    brandStyle.colors.accent,
    "FAAD32",  // Additional colors as needed
    "7971D9",
    "E884A6"
  ],
  showLegend: true,
  legendPos: 'b',  // bottom
  showTitle: false, // Add title separately for better control
  dataLabelColor: "FFFFFF",
  dataLabelFontSize: 12
});
```

Remember: Always test your presentations on different screens and projectors to ensure colors and text remain readable!
