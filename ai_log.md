\# AI Usage Log – Blinkit Delivery SLA Diagnostic



\## 1. AI Tool Used



ChatGPT was used as an AI assistance tool during the project for requirements interpretation, SQL analysis guidance, spreadsheet formula support, dashboard planning and report drafting.



\## 2. Prompt Used



\*\*Task:\*\* Help develop a Delivery SLA Diagnostic for a simulated quick-commerce dataset.



\*\*Context:\*\* The project requires identifying delivery compliance issues across cities, dark-store clusters, time bands and product categories.



\*\*Constraints:\*\*

\- Use only the supplied simulated dataset.

\- Define on-time delivery as delivery within 10 minutes or less.

\- Include delivered orders only in SLA calculations.

\- Do not modify the original dataset or generator.

\- Use a weekly reporting approach.

\- Identify operational patterns without claiming unsupported causes.



\*\*Format:\*\* Provide structured requirements, SQL analysis guidance, spreadsheet statistics, dashboard specifications, a one-page management report and an AI usage log.



\## 3. Issues in the Initial AI-Assisted Draft and Corrections



\*\*Issue 1: Incorrect boundary interpretation\*\*



The initial explanation did not sufficiently distinguish between delivery times of exactly 10 minutes and delivery times strictly below 10 minutes.



\*\*Correction:\*\* The SLA definition was clarified to include delivery times of 10 minutes or less. Separate calculations were maintained for strictly under 10 minutes.



\*\*Issue 2: Incorrect weekly aggregation\*\*



A simple average of daily compliance percentages can produce different results from a weighted calculation based on delivered orders.



\*\*Correction:\*\* Weekly compliance was calculated using total on-time delivered orders divided by total delivered orders for the relevant seven-day period.



\*\*Issue 3: Unsupported operational explanations\*\*



Some potential reasons for low compliance could be interpreted as established causes.



\# AI Usage Log – Blinkit Delivery SLA Diagnostic



\## 1. AI Tool Used



ChatGPT was used as an AI assistance tool during the project for requirements interpretation, SQL analysis guidance, spreadsheet formula support, dashboard planning and report drafting.



\## 2. Prompt Used



\*\*Task:\*\* Help develop a Delivery SLA Diagnostic for a simulated quick-commerce dataset.



\*\*Context:\*\* The project requires identifying delivery compliance issues across cities, dark-store clusters, time bands and product categories.



\*\*Constraints:\*\*

\- Use only the supplied simulated dataset.

\- Define on-time delivery as delivery within 10 minutes or less.

\- Include delivered orders only in SLA calculations.

\- Do not modify the original dataset or generator.

\- Use a weekly reporting approach.

\- Identify operational patterns without claiming unsupported causes.



\*\*Format:\*\* Provide structured requirements, SQL analysis guidance, spreadsheet statistics, dashboard specifications, a one-page management report and an AI usage log.



\## 3. Issues in the Initial AI-Assisted Draft and Corrections



\*\*Issue 1: Incorrect boundary interpretation\*\*



The initial explanation did not sufficiently distinguish between delivery times of exactly 10 minutes and delivery times strictly below 10 minutes.



\*\*Correction:\*\* The SLA definition was clarified to include delivery times of 10 minutes or less. Separate calculations were maintained for strictly under 10 minutes.



\*\*Issue 2: Incorrect weekly aggregation\*\*



A simple average of daily compliance percentages can produce different results from a weighted calculation based on delivered orders.



\*\*Correction:\*\* Weekly compliance was calculated using total on-time delivered orders divided by total delivered orders for the relevant seven-day period.



\*\*Issue 3: Unsupported operational explanations\*\*



Some potential reasons for low compliance could be interpreted as established causes.



\*\*Correction:\*\* Recommendations were rewritten to focus on investigation and validation. The analysis does not claim to establish operational causes.



\## 4. Validation Note



The following checks were performed manually:



\- Confirmed 6,000 total orders.

\- Confirmed 5,616 delivered orders and 384 cancelled orders.

\- Checked the overall SLA compliance of 79.01%.

\- Verified first-seven-day compliance of 80.97%.

\- Verified last-seven-day compliance of 76.14%.

\- Checked the three lowest-performing cluster-time combinations.

\- Checked spreadsheet counts of 3 cells below 60% and 8 cells below 80%.

\- Reviewed the consistency of the KPI definitions and dashboard findings.



\## 5. Changes Made



The final analysis uses the SQL outputs and original CSV exports as the basis for reporting. Spreadsheet calculations and dashboard specifications were checked against the available results. AI-generated suggestions were reviewed and adjusted before inclusion.



\## 6. Limitations



AI was used as an assistance tool and not as a replacement for data validation. The dataset is simulated, so the findings cannot be treated as actual Blinkit operational results. The analysis identifies patterns and areas requiring investigation but does not establish their causes.

