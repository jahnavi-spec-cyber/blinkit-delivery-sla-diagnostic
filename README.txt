# Blinkit Delivery SLA Diagnostic

## Project Overview
This project analyses simulated Blinkit delivery data to identify delivery SLA performance gaps across cities, dark-store clusters, hour bands and product categories.

The objective is to help regional operations managers identify underperforming areas and make informed decisions about rider allocation, staffing and operational support.

## Business Problem
The initial request was to build a real-time dashboard of every late order. Requirement clarification identified a more focused need: weekly monitoring of delivery SLA compliance across clusters and hour bands.

## KPI Definition
- **KPI:** Delivery SLA Compliance
- **SLA:** Delivery within 10 minutes (<=10 minutes)
- **Target:** At least 80% in every cluster and hour band
- **Calculation:** Delivered orders within SLA / Total delivered orders × 100
- **Cancelled orders:** Excluded from the calculation

## Dataset
The project uses simulated data generated with Python and SQLite.
- Total orders: 6,000
- Delivered orders: 5,616
- Cancelled orders: 384
- Dark stores: 13
- Period: 5 October–1 November 2026
- Cities: Mumbai and Bengaluru

The dataset does not represent actual Blinkit operational records.

## Key Findings
- Overall SLA compliance: 79.01%
- Lowest-performing cluster: Whitefield (72.63%)
- Lowest-performing time band: Evening (69.17%)
- Lowest-performing cluster-time combination: Whitefield–Lunch (42.63%)

## Repository Structure
- `data/` — SQLite database and CSV exports
- `sql/` — SQL queries and verification scripts
- `docs/` — Requirements, dashboard specification and one-page report
- `spreadsheet/` — Spreadsheet analysis and instructions
- `ai_log.md` — AI usage, corrections and validation record

## Tools Used
Python, SQLite, Google Sheets, Tableau Public and GitHub.

## Limitations
The data is simulated. The findings identify patterns for diagnostic purposes and should not be treated as evidence of actual Blinkit performance or as proof of the causes of delivery delays.