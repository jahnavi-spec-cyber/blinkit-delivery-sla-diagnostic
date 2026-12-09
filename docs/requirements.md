# Blinkit Delivery SLA Diagnostic — Requirements

## 1. Business Situation

The regional operations director initially requested:

> "Build me a real-time dashboard of every late order across all stores."

During requirement clarification, the actual business need was identified as understanding which dark-store clusters and time bands are consistently missing the delivery SLA. The director needs this information to decide whether to allocate additional riders or staff to specific locations or temporarily hold back new-customer promotions in underperforming areas.

Currently, management receives one weekly city-wide compliance figure and generally learns about cluster-level issues through customer complaints. This makes it difficult to identify and address specific problem areas.

A weekly diagnostic is sufficient because the organisation does not need to take daily action.

## 2. Stakeholder Analysis

| Stakeholder | Interest | Influence | Quadrant | Engagement Action |
|---|---|---|---|---|
| Regional Operations Director | Cares a lot | Can approve or block | Manage Closely | Confirm requirements and review findings |
| Dark Store Managers | Cares a lot | Can change operational work | Manage Closely | Share cluster-level findings and gather feedback |
| Rider Operations Team | Cares a lot | Can change rider allocation | Manage Closely | Use findings to review rider deployment |
| Data / Analytics Team | Cares a lot | Can influence data definitions and reporting | Manage Closely | Validate delivery data and official KPI calculations |
| Marketing Team | Cares a lot | Can change promotional activity | Keep Informed | Share relevant findings before promotion decisions |
| Customers | Cares a lot | Cannot directly change the analysis | Keep Informed | Consider delivery experience and complaints |
| Senior Leadership | Cares less about detailed analysis | Can approve or block major decisions | Keep Satisfied | Provide concise weekly performance summaries |

The Data / Analytics Team is responsible for validating the official delivery-time data and compliance calculations. The Regional Operations Director owns the operational KPI and decisions based on the results.

## 3. Improving the Initial Questions

**Question 1: "Do you want a bar chart or a line chart?"**

Improved question: "How would you like to compare delivery performance across clusters and time bands to identify where operational support is needed?"

Reason: The original question focuses on chart preference rather than the decision the dashboard must support.

**Question 2: "Should it be real-time?"**

Improved question: "How frequently do you need delivery performance information to make operational decisions?"

Reason: The original question assumes that real-time information is necessary without understanding the decision frequency.

**Question 3: "Do you need every late order listed?"**

Improved question: "What level of detail would help you identify recurring delivery problems and decide where resources should be allocated?"

Reason: The original question focuses on listing individual orders instead of identifying meaningful patterns.

### Playback of Requirements

The discussion clarified that the actual requirement is not a real-time list of every late order. The director needs a weekly view of delivery SLA compliance across dark-store clusters and hour bands. The dashboard should highlight underperforming areas, compare them with the 80% target and support decisions about rider allocation, staffing and promotional activity.

## 4. Ask → Need → Build

| Ask | Actual Need | Proposed Build |
|---|---|---|
| Show every late order | Identify clusters with recurring SLA problems | Cluster and time-band compliance view |
| Make the dashboard real-time | Review performance weekly | Weekly KPI summary and daily trend |
| Show all stores together | Identify locations requiring operational support | Ranked cluster performance and worst-performing combinations |

## 5. KPI Definition

| KPI Field | Definition |
|---|---|
| KPI Name | Delivery SLA Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes |
| Business Question | Are at least 80% of delivered orders arriving within 10 minutes in every cluster and hour band? |
| Formula | (Delivered orders with delivery_minutes <= 10 ÷ Total delivered orders) × 100 |
| Counted On | Delivered orders only; cancelled orders are excluded |
| Date Used | order_date |
| Source Table | orders table in blinkit_sla.db |
| Cut By | City, cluster, hour band, category and date |
| Target | At least 80% in every cluster and every hour band |
| Deadline | End of next quarter |
| Owner | Regional Operations Director |
| Starting Point | 79.01% overall SLA compliance in the simulated dataset |

## 6. SLA Boundary Definition

An order is considered on time when its delivery time is **less than or equal to 10 minutes (<=10)**. An order taking exactly 10 minutes is therefore counted as on time.

The delivered-order calculation using <=10 minutes gives an overall compliance of **79.01%**. If the condition were changed to strictly less than 10 minutes (<10), compliance would be **57.75%**.

This difference demonstrates why the SLA boundary must be clearly defined and consistently applied. Cancelled orders are excluded because they do not have a delivery time.

## 7. Decision Log

| Date | Decision | Roles Involved | Reason |
|---|---|---|---|
| 9 December 2026 | Use a weekly diagnostic instead of a real-time dashboard | Regional Operations Director and Analytics Team | Weekly reporting is sufficient for operational decisions |
| 9 December 2026 | Define on-time delivery as delivery_minutes <= 10 | Regional Operations Director and Analytics Team | Ensures consistent SLA measurement, including orders delivered in exactly 10 minutes |
| 9 December 2026 | Exclude cancelled orders from the compliance denominator | Analytics Team and Operations Team | Cancelled orders do not have a delivery time |

## 8. Out of Scope

1. **Real-time order tracking:** The requirement is for weekly operational analysis, not live order monitoring.
2. **Individual rider performance evaluation:** The available simulated dataset does not provide sufficient rider-level information.
3. **Customer-level analysis:** The project focuses on store clusters, time bands and delivery performance rather than individual customer behaviour.
4. **Identifying the causes of delays:** The analysis highlights patterns but cannot prove their causes without further operational investigation.

## 9. Starting Point — Part B Results

The simulated dataset contains 6,000 total orders, including 5,616 delivered orders and 384 cancelled orders.

The overall delivery SLA compliance is **79.01%**, calculated using the <=10-minute rule and delivered orders only. This is the baseline against which the 80% operational target will be assessed.