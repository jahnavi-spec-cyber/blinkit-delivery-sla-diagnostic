\# Blinkit Delivery SLA Diagnostic – Dashboard Specification



\## 1. Dashboard Purpose



The dashboard is designed to help the Regional Operations Director identify dark-store clusters and time bands where delivery SLA performance is below the target of 80%. It supports weekly operational decisions about resource allocation and promotional activity.



\## 2. Dashboard Views



\### W1 – Daily SLA Compliance Trend

\- \*\*Source:\*\* `daily\_compliance.csv`

\- \*\*Chart:\*\* Line chart.

\- \*\*X-axis:\*\* Order date.

\- \*\*Y-axis:\*\* Daily SLA compliance percentage.

\- \*\*Annotation:\*\* Highlight the lowest daily compliance of 72.86% on 31 October 2026.

\- \*\*Additional annotation:\*\* Show the last seven days' compliance of 76.14%.



\### W2 – Cluster and Time-Band Compliance

\- \*\*Source:\*\* `cluster\_band\_cells.csv`

\- \*\*Chart:\*\* Horizontal bar chart.

\- \*\*Dimension:\*\* Cluster and time band.

\- \*\*Measure:\*\* Compliance percentage.

\- \*\*Sorting:\*\* Ascending order.

\- \*\*Highlight:\*\* The three lowest-performing combinations:

&#x20; - Whitefield – Lunch: 42.63%

&#x20; - Andheri – Evening: 48.49%

&#x20; - Koramangala – Evening: 59.54%



\### W3 – Worst-Performing Combinations

\- \*\*Source:\*\* `cluster\_band\_cells.csv`

\- \*\*Chart:\*\* Horizontal bar chart.

\- \*\*Parameter:\*\* Integer parameter called Worst N.

\- \*\*Default value:\*\* 3.

\- \*\*Range:\*\* 3–7.

\- \*\*Function:\*\* Displays the lowest-performing cluster and time-band combinations.

\- \*\*Interaction:\*\* Clicking a bar in W2 filters W3 to the selected combination.

\- \*\*Filter exclusion:\*\* The city filter does not affect W3, allowing it to retain the overall lowest-performing combinations.



\### W4 – Category-Wise Compliance

\- \*\*Source:\*\* `category\_compliance.csv`

\- \*\*Chart:\*\* Horizontal bar chart.

\- \*\*Dimension:\*\* Product category.

\- \*\*Measure:\*\* Compliance percentage.

\- \*\*Sorting:\*\* Ascending order.

\- \*\*Highlight:\*\* Fruits \& Vegetables, with compliance of 62.40%.



\### W5 – Key Performance Indicators

\- \*\*Source:\*\* `kpi\_summary.csv`

\- \*\*Display:\*\* Three big-number indicators.

\- \*\*Overall compliance:\*\* 79.01%.

\- \*\*First seven days:\*\* 80.97%.

\- \*\*Last seven days:\*\* 76.14%.



\## 3. Dashboard Layout



\- Fixed dashboard size: 1200 × 768 pixels.

\- Title: Blinkit Delivery SLA Diagnostic.

\- Place the three KPI indicators at the top.

\- Place the daily trend below the KPI indicators.

\- Position cluster and time-band compliance alongside the worst-performing combinations.

\- Place category-wise compliance at the bottom.

\- Display a city filter that applies to W2 only.



\## 4. Dashboard Interactions



1\. Selecting a cluster and time-band bar in W2 filters W3.

2\. Selecting a city filters W2.

3\. W1, W3, W4 and W5 remain unaffected by the city filter.

4\. The Worst N parameter allows users to display between three and seven low-performing combinations.



\## 5. Five-Point Dashboard Story



1\. Overall SLA compliance is 79.01%, below the 80% target.

2\. Compliance declined from 80.97% in the first seven days to 76.14% in the last seven days.

3\. Whitefield – Lunch has the lowest compliance at 42.63%.

4\. Andheri – Evening records 48.49% compliance.

5\. Fruits \& Vegetables has the lowest category compliance at 62.40%.



\## 6. Limitations



The dataset is simulated and does not represent actual Blinkit operational performance. The analysis identifies performance differences but cannot establish their causes. Daily compliance figures may fluctuate because of differences in daily order volumes. Further operational investigation is required before making resource-allocation decisions.

