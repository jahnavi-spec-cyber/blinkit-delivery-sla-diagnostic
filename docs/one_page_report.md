# Blinkit Delivery SLA Diagnostic — Report

## Objective

The aim of this project was to understand how well delivery orders were meeting the 10-minute SLA and identify the stores, clusters and time bands where performance could be improved. The analysis was carried out to understand where regional operations teams might need to focus their attention.

## Data and Method

The project uses a simulated dataset of 6,000 orders across 13 dark stores in Mumbai and Bengaluru, covering 5 October to 1 November 2026. Out of these, 5,616 orders were delivered and 384 were cancelled. Cancelled orders were excluded from the SLA calculations.

An order was considered on time if it was delivered within 10 minutes. SQL and spreadsheet analysis were used to study overall compliance, compare store and time-band performance, and identify differences across product categories.

## Key Findings

- Overall SLA compliance was 79.01%, which was 0.99 percentage points below the target of 80%.
- Evening had the lowest time-band compliance at 69.17%, compared with the 80% target. Morning performed best at 89.92%.
- Whitefield had the lowest cluster compliance at 72.63%, while Thane had the highest at 85.03%. Both were compared against the 80% SLA target.
- Whitefield–Lunch recorded 42.63% compliance, while Andheri–Evening recorded 48.49%. Both were considerably below the 80% target.
- Fruits & Vegetables had the lowest category compliance at 62.40%, compared with the 80% target.

The reasons behind these performance differences are unknown from the available data and would need further investigation.

## Recommendations

1. **Review** rider availability and allocation in Evening and Lunch time bands, especially in low-performing clusters.
2. **Investigate** the operational factors affecting Whitefield–Lunch and Andheri–Evening before deciding on corrective action.
3. **Monitor** Fruits & Vegetables performance more closely and examine whether additional operational support is needed.
4. **Compare** weekly SLA results against the 80% target to check whether performance is improving over time.

## Limitations

The dataset is simulated and does not represent actual Blinkit operations. Daily compliance figures can be noisy because approximately 200 orders are delivered per day, so a single day's result may not represent the overall pattern. The analysis identifies performance gaps but cannot establish their causes. Actual operational data and further investigation would be needed before making final decisions.
