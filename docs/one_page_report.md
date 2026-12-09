\# Blinkit Delivery SLA Diagnostic — Report



\## Objective

The purpose of this analysis is to identify delivery performance gaps across stores, clusters and time bands so that regional operations managers can make better decisions about rider allocation and operational support.



\## Data and Method

The analysis uses a simulated dataset of 6,000 orders across 13 dark stores in Mumbai and Bengaluru, covering 5 October to 1 November 2026. Of these, 5,616 orders were delivered and 384 were cancelled. Cancelled orders were excluded from SLA calculations.



An order is considered on time when its delivery time is \*\*10 minutes or less\*\*. SQL queries and spreadsheet analysis were used to calculate overall compliance, compare clusters and time bands, and examine delivery-time statistics.



\## Key Findings

\- Overall delivery SLA compliance was \*\*79.01%\*\*, slightly below the target of 80%.

\- Evening had the lowest time-band compliance at \*\*69.17%\*\*, while Morning performed best at \*\*89.92%\*\*.

\- Whitefield had the lowest cluster compliance at \*\*72.63%\*\*, while Thane had the highest at \*\*85.03%\*\*.

\- The Whitefield–Lunch combination recorded \*\*42.63%\*\* compliance, and Andheri–Evening recorded \*\*48.49%\*\*.

\- Fruits \& Vegetables had the lowest category compliance at \*\*62.40%\*\* among the categories included in the category comparison.



\## Recommendations

1\. Review rider availability and allocation in low-performing clusters, particularly during Evening and Lunch.

2\. Investigate operational factors affecting Whitefield–Lunch and Andheri–Evening.

3\. Monitor category-level performance, especially Fruits \& Vegetables.

4\. Review SLA compliance weekly and compare performance against the 80% target.



\## Limitations

The dataset is simulated and does not represent actual Blinkit operations. The analysis identifies performance patterns but cannot establish the causes of delays. Further investigation using actual operational data would be required before implementing changes.

