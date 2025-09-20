#!/usr/bin/env node

// Simple PowerPoint generation script using python-pptx equivalent for Node.js
// This creates a basic "Hello World" presentation

const fs = require('fs');
const path = require('path');

// Since we can't use binary PowerPoint libraries directly with Write tool,
// let's create an HTML-based presentation that can be converted to PowerPoint

const htmlPresentation = `<!DOCTYPE html>
<html>
<head>
    <title>Hello World Presentation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: white;
        }
        .slide {
            width: 100vw;
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            page-break-after: always;
            background: white;
            border: 1px solid #ccc;
            margin-bottom: 20px;
        }
        .slide h1 {
            font-size: 72px;
            color: #09345E;
            margin: 0;
            text-align: center;
        }
        .slide h2 {
            font-size: 48px;
            color: #185087;
            margin: 20px 0;
            text-align: center;
        }
        .slide p {
            font-size: 24px;
            color: #333;
            text-align: center;
            margin: 10px 0;
        }
        @media print {
            .slide {
                page-break-after: always;
                margin: 0;
                border: none;
            }
        }
    </style>
</head>
<body>
    <!-- Slide 1: Title Slide -->
    <div class="slide">
        <h1>Hello World</h1>
        <p>AI-Generated Presentation</p>
        <p>September 17, 2025</p>
    </div>

    <!-- Slide 2: Content Slide -->
    <div class="slide">
        <h2>Welcome to AI-Generated Slides</h2>
        <p>This presentation was created using Claude Code</p>
        <p>Framework: claude-projects-development</p>
    </div>

    <!-- Slide 3: Conclusion Slide -->
    <div class="slide">
        <h2>Thank You</h2>
        <p>End of Hello World Presentation</p>
    </div>
</body>
</html>`;

// Write the HTML presentation
const htmlPath = path.join(__dirname, 'hello-world-presentation.html');
fs.writeFileSync(htmlPath, htmlPresentation);

console.log('✅ HTML presentation created at:', htmlPath);
console.log('📝 To convert to PowerPoint:');
console.log('1. Open the HTML file in a browser');
console.log('2. Print to PDF');
console.log('3. Use online converter (PDF to PPTX)');
console.log('4. Or import into PowerPoint manually');

// Create a simple markdown version for easy PowerPoint creation
const markdownPresentation = `# Hello World Presentation

---

## Slide 1: Title
**Hello World**
- AI-Generated Presentation
- September 17, 2025

---

## Slide 2: Content
**Welcome to AI-Generated Slides**
- This presentation was created using Claude Code
- Framework: claude-projects-development

---

## Slide 3: Conclusion
**Thank You**
- End of Hello World Presentation

---

## Instructions for PowerPoint Creation:
1. Copy each slide section
2. Create new PowerPoint presentation
3. Paste content into slides
4. Format as desired
`;

const mdPath = path.join(__dirname, 'hello-world-slides.md');
fs.writeFileSync(mdPath, markdownPresentation);

console.log('✅ Markdown version created at:', mdPath);
console.log('📋 Copy content from markdown file to create PowerPoint manually');