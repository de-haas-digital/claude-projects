import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter
from openpyxl.chart import BarChart, LineChart, Reference
from datetime import datetime
import os

def create_business_case_excel():
    try:
        # Create a new workbook
        workbook = openpyxl.Workbook()

        # Remove default sheet
        workbook.remove(workbook.active)

        # Define color constants based on template
        PRIMARY_COLOR = "2E74B5"
        SECONDARY_COLOR = "FF6B6B"
        SUCCESS_COLOR = "4ABA95"
        WARNING_COLOR = "FAAD32"
        ERROR_COLOR = "DE4949"
        LIGHT_BLUE = "E3F2FD"

        # Define font styles
        heading_font = Font(name="Arial", size=14, bold=True, color="FFFFFF")
        subheading_font = Font(name="Arial", size=12, bold=True, color=PRIMARY_COLOR)
        body_font = Font(name="Arial", size=11)
        data_font = Font(name="Arial", size=10)

        # Define fill styles
        header_fill = PatternFill(start_color=PRIMARY_COLOR, end_color=PRIMARY_COLOR, fill_type="solid")
        alt_row_fill = PatternFill(start_color=LIGHT_BLUE, end_color=LIGHT_BLUE, fill_type="solid")
        success_fill = PatternFill(start_color=SUCCESS_COLOR, end_color=SUCCESS_COLOR, fill_type="solid")
        warning_fill = PatternFill(start_color=WARNING_COLOR, end_color=WARNING_COLOR, fill_type="solid")
        error_fill = PatternFill(start_color=ERROR_COLOR, end_color=ERROR_COLOR, fill_type="solid")

        # Define alignment and border styles
        align_center = Alignment(horizontal="center", vertical="center")
        align_left = Alignment(horizontal="left", vertical="center")
        align_right = Alignment(horizontal="right", vertical="center")
        border_style = Border(
            left=Side(style="thin"),
            right=Side(style="thin"),
            top=Side(style="thin"),
            bottom=Side(style="thin")
        )

        # Project data
        project_name = "AI Customer Service Chatbot Implementation"
        initial_investment = 150000
        annual_operating_costs = 45000
        expected_annual_savings = 120000
        additional_revenue = 30000
        project_timeline = 3
        implementation_time = 6
        discount_rate = 0.08

        # Calculate key financial metrics
        annual_net_benefit = expected_annual_savings + additional_revenue - annual_operating_costs
        three_year_total_benefits = annual_net_benefit * 3
        roi_percentage = ((three_year_total_benefits - initial_investment) / initial_investment) * 100
        payback_period = initial_investment / annual_net_benefit

        # NPV calculation
        npv = -initial_investment
        for year in range(1, 4):
            npv += annual_net_benefit / ((1 + discount_rate) ** year)

        # ===== EXECUTIVE SUMMARY SHEET =====
        exec_sheet = workbook.create_sheet("Executive Summary")

        # Title
        exec_sheet.merge_cells("A1:H1")
        exec_sheet["A1"] = "AI Customer Service Chatbot - Business Case Executive Summary"
        exec_sheet["A1"].font = heading_font
        exec_sheet["A1"].fill = header_fill
        exec_sheet["A1"].alignment = align_center

        # Project overview section
        exec_sheet["A3"] = "PROJECT OVERVIEW"
        exec_sheet["A3"].font = subheading_font
        exec_sheet.merge_cells("A3:H3")

        project_data = [
            ["Project Name:", project_name],
            ["Implementation Timeline:", f"{implementation_time} months"],
            ["Analysis Period:", f"{project_timeline} years"],
            ["Initial Investment:", f"${initial_investment:,.0f}"],
            ["Annual Operating Costs:", f"${annual_operating_costs:,.0f}"]
        ]

        for i, (label, value) in enumerate(project_data):
            row = i + 4
            exec_sheet[f"A{row}"] = label
            exec_sheet[f"B{row}"] = value
            exec_sheet[f"A{row}"].font = body_font
            exec_sheet[f"B{row}"].font = body_font

        # Key financial metrics section
        exec_sheet["A10"] = "KEY FINANCIAL METRICS"
        exec_sheet["A10"].font = subheading_font
        exec_sheet.merge_cells("A10:H10")

        financial_metrics = [
            ["3-Year ROI:", f"{roi_percentage:.1f}%"],
            ["Payback Period:", f"{payback_period:.1f} years"],
            ["Net Present Value:", f"${npv:,.0f}"],
            ["Annual Net Benefit:", f"${annual_net_benefit:,.0f}"],
            ["Total 3-Year Benefit:", f"${three_year_total_benefits:,.0f}"]
        ]

        for i, (label, value) in enumerate(financial_metrics):
            row = i + 11
            exec_sheet[f"A{row}"] = label
            exec_sheet[f"B{row}"] = value
            exec_sheet[f"A{row}"].font = body_font
            exec_sheet[f"B{row}"].font = body_font

            # Color code positive/negative values
            if "ROI" in label or "NPV" in label or "Benefit" in label:
                if "%" in str(value) and float(value.replace("%", "")) > 0:
                    exec_sheet[f"B{row}"].font = Font(name="Arial", size=11, color=SUCCESS_COLOR, bold=True)
                elif "$" in str(value) and float(value.replace("$", "").replace(",", "")) > 0:
                    exec_sheet[f"B{row}"].font = Font(name="Arial", size=11, color=SUCCESS_COLOR, bold=True)

        # Recommendation section
        exec_sheet["A17"] = "RECOMMENDATION"
        exec_sheet["A17"].font = subheading_font
        exec_sheet.merge_cells("A17:H17")

        recommendation = "PROCEED WITH PROJECT - Strong financial case with positive ROI and manageable payback period"
        exec_sheet["A18"] = recommendation
        exec_sheet["A18"].font = Font(name="Arial", size=12, bold=True, color=SUCCESS_COLOR)
        exec_sheet.merge_cells("A18:H18")

        # ===== FINANCIAL ANALYSIS SHEET =====
        fin_sheet = workbook.create_sheet("Financial Analysis")

        # Title
        fin_sheet.merge_cells("A1:I1")
        fin_sheet["A1"] = "Financial Analysis - Cash Flow Projection"
        fin_sheet["A1"].font = heading_font
        fin_sheet["A1"].fill = header_fill
        fin_sheet["A1"].alignment = align_center

        # Cash flow table headers
        headers = ["Year", "Initial Investment", "Operating Costs", "Annual Savings", "Additional Revenue", "Net Cash Flow", "Cumulative Cash Flow", "Discounted CF", "Cumulative NPV"]

        for i, header in enumerate(headers):
            cell = fin_sheet[f"{get_column_letter(i+1)}3"]
            cell.value = header
            cell.font = heading_font
            cell.fill = header_fill
            cell.alignment = align_center
            cell.border = border_style

        # Cash flow data
        cumulative_cash_flow = 0
        cumulative_npv = 0

        for year in range(4):  # Years 0-3
            row = year + 4

            # Year
            fin_sheet[f"A{row}"] = year

            # Initial Investment (Year 0 only)
            investment = -initial_investment if year == 0 else 0
            fin_sheet[f"B{row}"] = investment

            # Operating Costs (Years 1-3)
            op_costs = -annual_operating_costs if year > 0 else 0
            fin_sheet[f"C{row}"] = op_costs

            # Annual Savings (Years 1-3)
            savings = expected_annual_savings if year > 0 else 0
            fin_sheet[f"D{row}"] = savings

            # Additional Revenue (Years 1-3)
            revenue = additional_revenue if year > 0 else 0
            fin_sheet[f"E{row}"] = revenue

            # Net Cash Flow
            net_cf = investment + op_costs + savings + revenue
            fin_sheet[f"F{row}"] = net_cf

            # Cumulative Cash Flow
            cumulative_cash_flow += net_cf
            fin_sheet[f"G{row}"] = cumulative_cash_flow

            # Discounted Cash Flow
            discounted_cf = net_cf / ((1 + discount_rate) ** year) if year > 0 else net_cf
            fin_sheet[f"H{row}"] = discounted_cf

            # Cumulative NPV
            cumulative_npv += discounted_cf
            fin_sheet[f"I{row}"] = cumulative_npv

            # Apply formatting
            for col in range(1, 10):
                cell = fin_sheet[f"{get_column_letter(col)}{row}"]
                cell.font = data_font
                cell.border = border_style
                cell.alignment = align_right if col > 1 else align_center

                # Format currency
                if col > 1:
                    cell.number_format = "$#,##0"

                # Color code positive/negative values
                if col in [6, 7, 8, 9] and isinstance(cell.value, (int, float)):
                    if cell.value > 0:
                        cell.font = Font(name="Arial", size=10, color=SUCCESS_COLOR)
                    elif cell.value < 0:
                        cell.font = Font(name="Arial", size=10, color=ERROR_COLOR)

                # Alternate row colors
                if row % 2 == 0:
                    cell.fill = alt_row_fill

        # ===== COST-BENEFIT DETAILS SHEET =====
        cb_sheet = workbook.create_sheet("Cost-Benefit Details")

        # Title
        cb_sheet.merge_cells("A1:F1")
        cb_sheet["A1"] = "Cost-Benefit Analysis Details"
        cb_sheet["A1"].font = heading_font
        cb_sheet["A1"].fill = header_fill
        cb_sheet["A1"].alignment = align_center

        # Cost breakdown
        cb_sheet["A3"] = "COST BREAKDOWN"
        cb_sheet["A3"].font = subheading_font
        cb_sheet.merge_cells("A3:F3")

        cost_headers = ["Cost Category", "Year 0", "Annual (Year 1-3)", "3-Year Total"]
        for i, header in enumerate(cost_headers):
            cell = cb_sheet[f"{get_column_letter(i+1)}4"]
            cell.value = header
            cell.font = heading_font
            cell.fill = header_fill
            cell.alignment = align_center
            cell.border = border_style

        cost_data = [
            ["Software License & Implementation", initial_investment * 0.7, 0, initial_investment * 0.7],
            ["Hardware & Infrastructure", initial_investment * 0.2, 0, initial_investment * 0.2],
            ["Training & Change Management", initial_investment * 0.1, 0, initial_investment * 0.1],
            ["Annual Software Maintenance", 0, annual_operating_costs * 0.6, annual_operating_costs * 0.6 * 3],
            ["Support & Monitoring", 0, annual_operating_costs * 0.4, annual_operating_costs * 0.4 * 3]
        ]

        for i, (category, year0, annual, total) in enumerate(cost_data):
            row = i + 5
            cb_sheet[f"A{row}"] = category
            cb_sheet[f"B{row}"] = year0
            cb_sheet[f"C{row}"] = annual
            cb_sheet[f"D{row}"] = total

            for col in range(1, 5):
                cell = cb_sheet[f"{get_column_letter(col)}{row}"]
                cell.font = data_font
                cell.border = border_style
                if col > 1:
                    cell.number_format = "$#,##0"
                    cell.alignment = align_right
                else:
                    cell.alignment = align_left

        # Benefits breakdown
        cb_sheet["A12"] = "BENEFIT BREAKDOWN"
        cb_sheet["A12"].font = subheading_font
        cb_sheet.merge_cells("A12:F12")

        benefit_headers = ["Benefit Category", "Annual Amount", "3-Year Total", "Description"]
        for i, header in enumerate(benefit_headers):
            cell = cb_sheet[f"{get_column_letter(i+1)}13"]
            cell.value = header
            cell.font = heading_font
            cell.fill = header_fill
            cell.alignment = align_center
            cell.border = border_style

        benefit_data = [
            ["Reduced Support Staff Costs", expected_annual_savings, expected_annual_savings * 3, "Automation reduces need for human agents"],
            ["Improved Customer Retention", additional_revenue, additional_revenue * 3, "Better service leads to higher retention"],
            ["24/7 Service Availability", 0, 0, "Continuous service without overtime costs"],
            ["Faster Response Times", 0, 0, "Immediate responses improve satisfaction"]
        ]

        for i, (category, annual, total, description) in enumerate(benefit_data):
            row = i + 14
            cb_sheet[f"A{row}"] = category
            cb_sheet[f"B{row}"] = annual
            cb_sheet[f"C{row}"] = total
            cb_sheet[f"D{row}"] = description

            for col in range(1, 5):
                cell = cb_sheet[f"{get_column_letter(col)}{row}"]
                cell.font = data_font
                cell.border = border_style
                if col in [2, 3]:
                    cell.number_format = "$#,##0"
                    cell.alignment = align_right
                    if cell.value > 0:
                        cell.font = Font(name="Arial", size=10, color=SUCCESS_COLOR)
                else:
                    cell.alignment = align_left

        # ===== RISK ASSESSMENT SHEET =====
        risk_sheet = workbook.create_sheet("Risk Assessment")

        # Title
        risk_sheet.merge_cells("A1:G1")
        risk_sheet["A1"] = "Risk Assessment Matrix"
        risk_sheet["A1"].font = heading_font
        risk_sheet["A1"].fill = header_fill
        risk_sheet["A1"].alignment = align_center

        # Risk table headers
        risk_headers = ["Risk", "Impact (1-5)", "Probability (1-5)", "Risk Score", "Risk Level", "Mitigation Strategy"]
        for i, header in enumerate(risk_headers):
            cell = risk_sheet[f"{get_column_letter(i+1)}3"]
            cell.value = header
            cell.font = heading_font
            cell.fill = header_fill
            cell.alignment = align_center
            cell.border = border_style

        # Risk data
        risks = [
            ["Technology adoption delays", 4, 3, 12, "Medium", "Phased rollout with training"],
            ["Staff resistance to change", 3, 4, 12, "Medium", "Change management program"],
            ["Integration challenges", 4, 2, 8, "Low", "Technical proof of concept"],
            ["Vendor reliability issues", 5, 2, 10, "Medium", "SLA agreements and backup plans"],
            ["Budget overruns", 3, 3, 9, "Medium", "Contingency budget allocation"],
            ["Security vulnerabilities", 5, 1, 5, "Low", "Security audit and testing"],
            ["Performance issues", 4, 2, 8, "Low", "Load testing and monitoring"]
        ]

        for i, (risk, impact, probability, score, level, mitigation) in enumerate(risks):
            row = i + 4
            risk_sheet[f"A{row}"] = risk
            risk_sheet[f"B{row}"] = impact
            risk_sheet[f"C{row}"] = probability
            risk_sheet[f"D{row}"] = score
            risk_sheet[f"E{row}"] = level
            risk_sheet[f"F{row}"] = mitigation

            for col in range(1, 7):
                cell = risk_sheet[f"{get_column_letter(col)}{row}"]
                cell.font = data_font
                cell.border = border_style
                cell.alignment = align_center if col in [2, 3, 4, 5] else align_left

                # Color code risk levels
                if col == 5:  # Risk Level column
                    if level == "Low":
                        cell.fill = success_fill
                        cell.font = Font(name="Arial", size=10, color="FFFFFF", bold=True)
                    elif level == "Medium":
                        cell.fill = warning_fill
                        cell.font = Font(name="Arial", size=10, color="000000", bold=True)
                    elif level == "High":
                        cell.fill = error_fill
                        cell.font = Font(name="Arial", size=10, color="FFFFFF", bold=True)

        # ===== IMPLEMENTATION TIMELINE SHEET =====
        timeline_sheet = workbook.create_sheet("Implementation Timeline")

        # Title
        timeline_sheet.merge_cells("A1:F1")
        timeline_sheet["A1"] = "Implementation Timeline"
        timeline_sheet["A1"].font = heading_font
        timeline_sheet["A1"].fill = header_fill
        timeline_sheet["A1"].alignment = align_center

        # Timeline headers
        timeline_headers = ["Phase", "Duration", "Start Month", "End Month", "Key Deliverables", "Resources Required"]
        for i, header in enumerate(timeline_headers):
            cell = timeline_sheet[f"{get_column_letter(i+1)}3"]
            cell.value = header
            cell.font = heading_font
            cell.fill = header_fill
            cell.alignment = align_center
            cell.border = border_style

        # Timeline data
        timeline_data = [
            ["Planning & Analysis", "1 month", "Month 1", "Month 1", "Requirements, vendor selection", "Project manager, analysts"],
            ["System Setup", "2 months", "Month 2", "Month 3", "Infrastructure, basic configuration", "IT team, vendor support"],
            ["Integration & Testing", "2 months", "Month 4", "Month 5", "System integration, UAT", "Developers, testers"],
            ["Training & Rollout", "1 month", "Month 6", "Month 6", "User training, go-live", "Trainers, support staff"]
        ]

        for i, (phase, duration, start, end, deliverables, resources) in enumerate(timeline_data):
            row = i + 4
            timeline_sheet[f"A{row}"] = phase
            timeline_sheet[f"B{row}"] = duration
            timeline_sheet[f"C{row}"] = start
            timeline_sheet[f"D{row}"] = end
            timeline_sheet[f"E{row}"] = deliverables
            timeline_sheet[f"F{row}"] = resources

            for col in range(1, 7):
                cell = timeline_sheet[f"{get_column_letter(col)}{row}"]
                cell.font = data_font
                cell.border = border_style
                cell.alignment = align_left

                # Alternate row colors
                if row % 2 == 0:
                    cell.fill = alt_row_fill

        # Auto-adjust column widths for all sheets
        for sheet in workbook.worksheets:
            for column in sheet.columns:
                max_length = 0
                column_letter = get_column_letter(column[0].column)
                for cell in column:
                    try:
                        if len(str(cell.value)) > max_length:
                            max_length = len(str(cell.value))
                    except:
                        pass
                adjusted_width = min(max_length + 2, 50)
                sheet.column_dimensions[column_letter].width = adjusted_width

        # Get current directory and create full path
        current_dir = os.getcwd()
        filename = os.path.join(current_dir, "excel-chatbot-business-case-20250917.xlsx")

        # Save the workbook
        workbook.save(filename)

        print(f"✅ Excel file created successfully at: {filename}")
        print(f"📊 Executive Summary: ROI of {roi_percentage:.1f}% with {payback_period:.1f} year payback")
        print(f"💰 NPV: ${npv:,.0f} over 3 years")
        print(f"📈 File contains 5 comprehensive sheets with professional formatting")
        print(f"🎯 Ready for executive presentation")

        return filename

    except Exception as error:
        print(f"❌ Error creating Excel file: {error}")
        import traceback
        traceback.print_exc()
        return None

if __name__ == "__main__":
    create_business_case_excel()