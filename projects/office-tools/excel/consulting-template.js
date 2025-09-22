const PptxGenJS = require("pptxgenjs");

// ============================================
// BRAND STYLE SYSTEM
// ============================================

// Color Palette
const colors = {
  // Primary brand colors
  primary: {
    main: "2E74B5",
    light: "4B93DB", 
    dark: "185087"
  },
  
  // Secondary colors  
  secondary: {
    main: "FF6B6B",
    light: "FF8E8E",
    dark: "E54949"
  },
  
  // Accent colors
  accent: {
    success: "4ABA95",
    warning: "FAAD32", 
    error: "DE4949",
    info: "4B93DB"
  },
  
  // Neutral colors
  neutral: {
    white: "FFFFFF",
    gray100: "F5F5F5",
    gray300: "E0E0E0",
    gray600: "757575",
    gray900: "212121",
    black: "000000"
  }
};

// Typography System
const typography = {
  // Font families
  fonts: {
    heading: "Arial",
    body: "Arial"
  },
  
  // Text styles
  styles: {
    h1: {
      fontSize: 44,
      bold: true,
      color: colors.primary.main,
      fontFace: "Arial"
    },
    h2: {
      fontSize: 36,
      bold: true,
      color: colors.primary.main,
      fontFace: "Arial"
    },
    h3: {
      fontSize: 24,
      bold: true,
      color: colors.neutral.gray900,
      fontFace: "Arial"
    },
    body: {
      fontSize: 18,
      color: colors.neutral.gray900,
      fontFace: "Arial"
    },
    caption: {
      fontSize: 14,
      color: colors.neutral.gray600,
      fontFace: "Arial",
      italic: true
    }
  }
};

// Spacing System (in inches)
const spacing = {
  xs: 0.125,   // 1/8"
  sm: 0.25,    // 1/4"
  md: 0.5,     // 1/2"
  lg: 0.75,    // 3/4"
  xl: 1.0,     // 1"
  xxl: 1.5     // 1.5"
};

// ============================================
// REUSABLE COMPONENTS
// ============================================

// Add branded header to slide
function addBrandedHeader(slide, title, subtitle = null) {
  // Company logo area (top left)
  slide.addShape(PptxGenJS.shapes.RECTANGLE, {
    x: 0,
    y: 0,
    w: 2,
    h: 0.8,
    fill: { color: colors.primary.main }
  });
  
  // Logo text (replace with actual logo image)
  slide.addText("LOGO", {
    x: 0,
    y: 0,
    w: 2,
    h: 0.8,
    fontSize: 18,
    bold: true,
    color: colors.neutral.white,
    align: "center",
    valign: "middle"
  });
  
  // Title
  slide.addText(title, {
    x: 2.5,
    y: 0.15,
    w: 7,
    h: 0.5,
    ...typography.styles.h2
  });
  
  // Subtitle (if provided)
  if (subtitle) {
    slide.addText(subtitle, {
      x: 2.5,
      y: 0.65,
      w: 7,
      h: 0.3,
      fontSize: 16,
      color: colors.neutral.gray600,
      fontFace: typography.fonts.body
    });
  }
  
  // Decorative line
  slide.addShape(PptxGenJS.shapes.LINE, {
    x: spacing.md,
    y: 1.2,
    w: 9,
    h: 0,
    line: { 
      color: colors.primary.light,
      width: 3
    }
  });
}

// Add branded footer
function addBrandedFooter(slide, pageNum) {
  const footerY = 5.3;
  
  // Footer background
  slide.addShape(PptxGenJS.shapes.RECTANGLE, {
    x: 0,
    y: footerY,
    w: 10,
    h: 0.325,
    fill: { color: colors.neutral.gray100 }
  });
  
  // Copyright text
  slide.addText("© 2024 Your Company. All rights reserved.", {
    x: spacing.md,
    y: footerY + 0.05,
    w: 5,
    h: 0.225,
    fontSize: 10,
    color: colors.neutral.gray600,
    fontFace: typography.fonts.body
  });
  
  // Page number
  slide.addText(`${pageNum}`, {
    x: 8.5,
    y: footerY + 0.05,
    w: 1,
    h: 0.225,
    fontSize: 10,
    color: colors.neutral.gray600,
    fontFace: typography.fonts.body,
    align: "center"
  });
}

// Create styled card
function addCard(slide, x, y, width, height, content) {
  // Card shadow
  slide.addShape(PptxGenJS.shapes.ROUNDED_RECTANGLE, {
    x: x + 0.03,
    y: y + 0.03,
    w: width,
    h: height,
    fill: { color: "000000", transparency: 90 },
    line: { transparency: 100 },
    rectRadius: 0.1
  });
  
  // Card body
  slide.addShape(PptxGenJS.shapes.ROUNDED_RECTANGLE, {
    x: x,
    y: y,
    w: width,
    h: height,
    fill: { color: colors.neutral.white },
    line: { color: colors.neutral.gray300, width: 1 },
    rectRadius: 0.1
  });
  
  return { x, y, w: width, h: height };
}

// ============================================
// CREATE PRESENTATION
// ============================================

let pres = new PptxGenJS();
pres.layout = 'LAYOUT_16x9';
pres.author = 'Your Name';
pres.company = 'Your Company';
pres.title = 'Branded Presentation Example';

// ============================================
// SLIDE 1: Title Slide
// ============================================
let titleSlide = pres.addSlide();
titleSlide.background = { color: colors.primary.main };

// Geometric decoration
slide.addShape(PptxGenJS.shapes.RECTANGLE, {
  x: 7,
  y: 0,
  w: 3,
  h: 5.625,
  fill: { color: colors.primary.dark, transparency: 50 }
});

// Main title
titleSlide.addText("Brand Style", {
  x: 1,
  y: 1.5,
  w: 8,
  h: 1,
  fontSize: 64,
  bold: true,
  color: colors.neutral.white,
  fontFace: typography.fonts.heading
});

// Subtitle
titleSlide.addText("Professional PowerPoint Styling", {
  x: 1,
  y: 2.7,
  w: 8,
  h: 0.5,
  fontSize: 28,
  color: colors.neutral.gray100,
  fontFace: typography.fonts.body
});

// Tagline
titleSlide.addText("Consistency • Clarity • Impact", {
  x: 1,
  y: 4,
  w: 8,
  h: 0.4,
  fontSize: 18,
  color: colors.neutral.gray300,
  fontFace: typography.fonts.body,
  italic: true
});

// ============================================
// SLIDE 2: Typography Showcase
// ============================================
let typographySlide = pres.addSlide();
typographySlide.background = { color: colors.neutral.white };
addBrandedHeader(typographySlide, "Typography System", "Consistent hierarchy across all content");

// Typography examples
const typeExamples = [
  { text: "Heading 1 - 44pt Bold", style: typography.styles.h1, y: 1.8 },
  { text: "Heading 2 - 36pt Bold", style: typography.styles.h2, y: 2.5 },
  { text: "Heading 3 - 24pt Bold", style: typography.styles.h3, y: 3.1 },
  { text: "Body Text - 18pt Regular", style: typography.styles.body, y: 3.6 },
  { text: "Caption Text - 14pt Italic", style: typography.styles.caption, y: 4.0 }
];

typeExamples.forEach(example => {
  slide.addText(example.text, {
    x: spacing.md,
    y: example.y,
    w: 9,
    h: 0.5,
    ...example.style
  });
});

addBrandedFooter(typographySlide, 2);

// ============================================
// SLIDE 3: Color Palette
// ============================================
let colorSlide = pres.addSlide();
colorSlide.background = { color: colors.neutral.white };
addBrandedHeader(colorSlide, "Brand Colors", "Consistent color usage");

// Color swatches
const colorSets = [
  { name: "Primary", colors: [colors.primary.dark, colors.primary.main, colors.primary.light], y: 2 },
  { name: "Secondary", colors: [colors.secondary.dark, colors.secondary.main, colors.secondary.light], y: 3.2 },
  { name: "Accents", colors: [colors.accent.success, colors.accent.warning, colors.accent.error], y: 4.4 }
];

colorSets.forEach(set => {
  // Label
  slide.addText(set.name, {
    x: spacing.md,
    y: set.y,
    w: 2,
    h: 0.5,
    ...typography.styles.h3
  });
  
  // Color swatches
  set.colors.forEach((color, index) => {
    const swatchX = 2.5 + (index * 2.2);
    
    // Color box
    slide.addShape(PptxGenJS.shapes.ROUNDED_RECTANGLE, {
      x: swatchX,
      y: set.y,
      w: 2,
      h: 0.8,
      fill: { color: color },
      line: { color: colors.neutral.gray300 },
      rectRadius: 0.05
    });
    
    // Color code
    slide.addText(`#${color}`, {
      x: swatchX,
      y: set.y + 0.3,
      w: 2,
      h: 0.2,
      fontSize: 12,
      color: colors.neutral.white,
      align: "center",
      bold: true
    });
  });
});

addBrandedFooter(colorSlide, 3);

// ============================================
// SLIDE 4: Component Examples
// ============================================
let componentSlide = pres.addSlide();
componentSlide.background = { color: colors.neutral.gray100 };
addBrandedHeader(componentSlide, "UI Components", "Reusable styled elements");

// Card examples
const card1 = addCard(componentSlide, 0.5, 2, 3, 2.5);
slide.addText("Feature Card", {
  x: card1.x + spacing.sm,
  y: card1.y + spacing.sm,
  w: card1.w - (spacing.sm * 2),
  h: 0.5,
  ...typography.styles.h3
});
slide.addText("Cards provide visual separation and hierarchy for grouped content.", {
  x: card1.x + spacing.sm,
  y: card1.y + 0.9,
  w: card1.w - (spacing.sm * 2),
  h: 1.5,
  ...typography.styles.body,
  fontSize: 16
});

// Button examples
const buttonY = 2.2;
const buttons = [
  { text: "Primary", style: "primary", x: 4 },
  { text: "Secondary", style: "secondary", x: 6.5 }
];

buttons.forEach(btn => {
  if (btn.style === "primary") {
    slide.addShape(PptxGenJS.shapes.ROUNDED_RECTANGLE, {
      x: btn.x,
      y: buttonY,
      w: 2,
      h: 0.6,
      fill: { color: colors.primary.main },
      line: { color: colors.primary.main },
      rectRadius: 0.05
    });
    slide.addText(btn.text, {
      x: btn.x,
      y: buttonY,
      w: 2,
      h: 0.6,
      fontSize: 16,
      bold: true,
      color: colors.neutral.white,
      align: "center",
      valign: "middle"
    });
  } else {
    slide.addShape(PptxGenJS.shapes.ROUNDED_RECTANGLE, {
      x: btn.x,
      y: buttonY,
      w: 2,
      h: 0.6,
      fill: { color: colors.neutral.white },
      line: { color: colors.primary.main, width: 2 },
      rectRadius: 0.05
    });
    slide.addText(btn.text, {
      x: btn.x,
      y: buttonY,
      w: 2,
      h: 0.6,
      fontSize: 16,
      bold: true,
      color: colors.primary.main,
      align: "center",
      valign: "middle"
    });
  }
});

// Status indicators
const statusY = 3.2;
const statuses = [
  { label: "Success", color: colors.accent.success },
  { label: "Warning", color: colors.accent.warning },
  { label: "Error", color: colors.accent.error }
];

statuses.forEach((status, index) => {
  const statusX = 4 + (index * 1.5);
  
  // Status dot
  slide.addShape(PptxGenJS.shapes.OVAL, {
    x: statusX,
    y: statusY,
    w: 0.2,
    h: 0.2,
    fill: { color: status.color }
  });
  
  // Status label
  slide.addText(status.label, {
    x: statusX + 0.3,
    y: statusY - 0.05,
    w: 1,
    h: 0.3,
    fontSize: 12,
    color: colors.neutral.gray600
  });
});

addBrandedFooter(componentSlide, 4);

// ============================================
// SLIDE 5: Best Practices
// ============================================
let practicesSlide = pres.addSlide();
practicesSlide.background = { color: colors.neutral.white };
addBrandedHeader(practicesSlide, "Styling Best Practices");

// Best practices list
const practices = [
  "✓ Use consistent fonts throughout the presentation",
  "✓ Maintain proper color contrast for readability", 
  "✓ Keep minimum 18pt font size for body text",
  "✓ Use white space to avoid overcrowding",
  "✓ Align elements to a consistent grid",
  "✓ Limit color palette to 3-5 main colors"
];

practices.forEach((practice, index) => {
  slide.addText(practice, {
    x: spacing.xl,
    y: 2 + (index * 0.5),
    w: 8,
    h: 0.4,
    fontSize: 20,
    color: colors.neutral.gray900,
    fontFace: typography.fonts.body
  });
});

addBrandedFooter(practicesSlide, 5);

// ============================================
// SAVE PRESENTATION
// ============================================
pres.writeFile({ fileName: "branded-presentation-example.pptx" })
  .then(() => {
    console.log("✅ Branded presentation created successfully!");
  })
  .catch(error => {
    console.error("❌ Error:", error);
  });
