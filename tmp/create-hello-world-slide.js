const PptxGenJS = require("pptxgenjs");
const fs = require("fs");
const path = require("path");

// Create presentation
let pres = new PptxGenJS();
pres.layout = 'LAYOUT_16x9';  // Standard 16:9 layout (10" × 5.625")
pres.author = 'Stephan';
pres.title = 'Hello World Presentation';

// Add slide with white background
let slide = pres.addSlide();
slide.background = { color: "FFFFFF" };

// Define color palette
const colorPalette = {
  blue700: "185087",
  blue800: "09345E"
};

// Main title
slide.addText("Hello World!", {
  x: 0.5,
  y: 2,
  w: 9,
  h: 1.5,
  fontSize: 72,
  bold: true,
  color: colorPalette.blue800,
  fontFace: "Arial",
  align: "center",
  valign: "middle"
});

// Add a subtitle
slide.addText("Created with PptxGenJS", {
  x: 0.5,
  y: 3.8,
  w: 9,
  h: 0.5,
  fontSize: 24,
  color: colorPalette.blue700,
  fontFace: "Arial",
  align: "center"
});

// Save to the current directory
const outputPath = path.join(__dirname, "hello-world-slide.pptx");
pres.writeFile({ fileName: outputPath })
  .then(() => {
    console.log(`✅ Presentation created successfully at: ${outputPath}`);
  })
  .catch(error => {
    console.error("❌ Error creating presentation:", error);
  });
