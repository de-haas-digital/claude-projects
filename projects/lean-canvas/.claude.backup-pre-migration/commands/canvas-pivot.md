---
name: canvas-pivot
description: Manage canvas pivots and major changes
agent: lean-canvas-iterator
parameters:
  - pivot_type: customer|problem|solution|platform (optional)
usage: "/canvas-pivot [pivot-type]"
---

# Canvas Pivot Command

## Purpose
Structured pivot management and decision support for major canvas changes.

## Usage
```bash
/canvas-pivot
/canvas-pivot customer
/canvas-pivot problem
/canvas-pivot solution
/canvas-pivot platform
```

## Parameters
- **pivot_type** (optional): Type of pivot to execute
  - `customer`: Customer segment pivot
  - `problem`: Problem pivot (different problem, same customer)
  - `solution`: Solution pivot (different solution, same problem)
  - `platform`: Platform pivot (same solution, different application)

## Workflow
1. Analyze validation results and pivot signals
2. Evaluate current canvas performance and market feedback
3. Guide pivot decision-making with evidence-based analysis
4. Update canvas with new strategic direction
5. Maintain comprehensive pivot history and rationale
6. Set up new validation framework for pivoted direction

## Pivot Decision Framework
- **Quantitative Signals**: Low validation scores, poor metrics
- **Qualitative Feedback**: Customer interview insights
- **Market Analysis**: Competitive landscape changes
- **Strategic Assessment**: Business model viability

## Types of Pivots Supported
- **Customer Segment Pivot**: Same solution, different market
- **Problem Pivot**: Same market, different problem
- **Solution Pivot**: Same problem, different solution
- **Business Model Pivot**: Same solution, different monetization
- **Platform Pivot**: Application change (app to platform, etc.)
- **Architecture Pivot**: High cost vs low cost solution

## Integration
- **Agent**: lean-canvas-iterator manages pivot execution
- **Evidence-Based**: Uses validation data to guide pivot decisions
- **History Tracking**: Maintains complete pivot decision history