# AI Usage Log – Blinkit Delivery SLA Diagnostic

## 1. AI Tool Used

ChatGPT was used during the project to understand the requirements, get guidance on SQL queries and spreadsheet formulas, plan the dashboard and improve the presentation of the final report.

The analysis and final decisions were reviewed against the available dataset and calculation outputs.

## 2. Prompt Used

**Task:** Help develop a Delivery SLA Diagnostic for a simulated quick-commerce dataset.

**Context:** The project focuses on identifying delivery performance gaps across cities, dark stores, clusters, time bands and product categories.

**Constraints:**
- Use only the supplied simulated dataset.
- Define on-time delivery as 10 minutes or less.
- Include only delivered orders in SLA calculations.
- Do not modify the original dataset or data generator.
- Use a weekly reporting approach.
- Do not present possible operational explanations as confirmed causes.

**Format:** Provide SQL analysis guidance, spreadsheet calculations, dashboard specifications, a one-page report and supporting project documentation.

## 3. Issues in the Initial AI-Assisted Draft and Corrections

**Issue 1: Incorrect boundary interpretation**

The initial explanation did not clearly distinguish between delivery times of exactly 10 minutes and delivery times strictly below 10 minutes.

**Prompt fix:** "Treat delivery times of 10 minutes or less as on-time for SLA calculations. Keep a separate calculation for orders strictly below 10 minutes."

**Correction:** The SLA definition was clarified, and the two calculations were kept separate.

**Issue 2: Incorrect weekly aggregation**

A simple average of daily compliance percentages may give a different result from calculating compliance using the total number of delivered orders.

**Prompt fix:** "Calculate weekly SLA compliance using total on-time delivered orders divided by total delivered orders. Do not use a simple average of daily percentages."

**Correction:** Weekly compliance was calculated using the weighted order counts.

**Issue 3: Unsupported operational explanations**

Some suggested reasons for low compliance could be interpreted as confirmed causes, even though the dataset did not contain enough information to establish them.

**Prompt fix:** "Use only findings supported by the dataset. Clearly state when a cause is unknown and present recommendations as areas for further investigation."

**Correction:** The report and recommendations were revised to avoid unsupported explanations.

## 4. Validation Note

The following details were checked during the final review:

- **Dataset:** Confirmed 6,000 total orders, including 5,616 delivered orders and 384 cancelled orders.
- **Sources used:** Original simulated dataset, SQLite database, SQL query outputs, CSV exports and spreadsheet calculations.
- **AI assistance:** Used for SQL guidance, formula support, dashboard planning and report drafting.
- **Manual checks:** Verified overall SLA compliance of 79.01%, first-seven-day compliance of 80.97% and last-seven-day compliance of 76.14%.
- **Corrections made:** Checked the three lowest-performing cluster-time combinations, reviewed the counts of 3 cells below 60% and 8 cells below 80%, and corrected the SLA boundary and weekly aggregation explanations.
- **Limitations:** The dataset is simulated, and the analysis identifies performance differences but cannot establish their operational causes.

## 5. Changes Made After Review

The final documentation was revised after checking the SQL and spreadsheet results. Unsupported explanations were removed, calculations were reviewed, and the dashboard and report wording was adjusted to match the available data.

AI suggestions were treated as guidance rather than automatically accepted as final results.

## 6. Limitations

AI assistance does not replace manual checking or data validation. Since the
