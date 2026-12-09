# Blinkit Delivery SLA Diagnostic
## Part A — Requirements & KPI Definition

### 1. Project objective

Identify underperforming dark-store clusters, operating hours and product categories in Mumbai and Bengaluru to support targeted operational decisions and improve 10-minute delivery compliance.

### 2. Stakeholder grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | High | High | Manage Closely | Conduct weekly reviews and obtain approval for operational decisions. |
| Dark-store Managers | High | Low | Keep Informed | Share cluster-level performance and collect operational feedback. |
| Rider-fleet Lead | High | High | Manage Closely | Review rider allocation during underperforming hours. |
| Finance Team | Low | High | Keep Satisfied | Provide evidence supporting additional staffing expenditure. |
| Data Team | High | High | Manage Closely | Validate data accuracy, delivery times and KPI calculations. |
| Category Team | High | Low | Keep Informed | Share category-level performance and investigate delays. |
| Marketing Support Team | Low | Low | Monitor | Communicate relevant changes to promotional activities. |

**Official metric ownership:**

- Regional Operations Director: Official delivery compliance KPI and performance target.
- Data Team: Delivery timestamps, order status and validated delivery records.

The calculated KPI must reconcile with these official records.

### 3. Questions and playback

| Original question | Improved open-ended question | Why the original is poor |
|---|---|---|
| Do you want a bar chart or a line chart? | What operational decisions do you need to make using delivery performance data? | Focuses on visualization instead of the business problem. |
| Should it be real-time? | How frequently do you review delivery performance and take corrective action? | Assumes real-time reporting is necessary. |
| Do you need every late order listed? | What level of detail would help you identify where operational intervention is required? | Focuses on individual records rather than meaningful patterns. |

**Playback:**

The regional operations director initially requested a real-time dashboard displaying every late order across all stores. However, the actual requirement is to identify underperforming dark-store clusters and operating hours so that riders, staff and promotional activities can be managed effectively. Since operational decisions are made weekly, we will build a weekly diagnostic dashboard supported by cluster-level, hour-band and category-level compliance analysis.

### 4. Ask → Need → Build

| Ask | Need | Build |
|---|---|---|
| Real-time dashboard | Timely information for weekly operational decisions | Weekly performance dashboard |
| List every late order | Identify recurring delivery bottlenecks | Ranked cluster-hour-band analysis |
| Monitor all stores | Identify locations requiring intervention | Cluster-level compliance comparison |
| Understand delivery delays | Identify product categories associated with lower compliance | Category-level compliance analysis |
| Improve delivery performance | Track progress against the 80% target | KPI summary and daily compliance trend |

**Need statement:**

The Regional Operations Director needs to review delivery compliance by cluster and hour band weekly so that staffing, rider allocation and promotional decisions can be targeted toward underperforming segments.

### 5. KPI definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes, including exactly 10 minutes. |
| Question answered | What percentage of delivered orders meet the 10-minute delivery promise? |
| Formula | Number of delivered orders with delivery_minutes ≤ 10 divided by total delivered orders, multiplied by 100. |
| Counted on | Individual delivered orders. Cancelled orders are excluded. |
| Date used | order_date |
| Cut by | City, cluster, hour band, product category and date |
| Target | At least 80% compliance in every cluster and every hour band |
| Deadline | End of the next quarter |
| Starting point | Pending calculation in Part B, Task 3(a). |
| Owner | Regional Operations Director |
| Source | orders table in blinkit_sla.db |

**SQL formula:**

`SUM(within_sla) * 100.0 / COUNT(delivery_minutes)`

**Boundary note:**

An order delivered in exactly 10 minutes satisfies the delivery promise. Therefore, the official rule is delivery_minutes ≤ 10 rather than delivery_minutes < 10.

Using a strict less-than rule would incorrectly exclude orders delivered in exactly 10 minutes and produce a lower compliance figure.

The numerical difference between the two definitions will be documented after completing Part B, Task 3(a).

### 6. Decision log

The following entries represent proposed decisions based on the simulated project scenario, not actual stakeholder meetings.

| Date | Decision | Agreement roles | Why it matters |
|---|---|---|---|
| 2026-12-09 | Use delivery_minutes ≤ 10 as the official SLA rule. | Operations Director and Data Team | Ensures consistent treatment of orders delivered in exactly 10 minutes. |
| 2026-12-09 | Exclude cancelled orders from compliance calculations. | Operations Director and Data Team | Prevents cancelled orders from distorting delivery performance. |
| 2026-12-09 | Use weekly reporting instead of real-time reporting. | Operations Director | Aligns reporting frequency with operational decisions. |
| 2026-12-09 | Analyse compliance by cluster, hour band and category. | Operations Director, Rider-fleet Lead and Data Team | Helps identify specific segments requiring investigation. |

### 7. Out of scope

- **Real-time dashboard refresh:** Weekly reporting is sufficient for the director's operational decisions.
- **Individual rider performance monitoring:** The dataset does not contain rider-level information.
- **Automatic rider allocation:** The project provides decision support rather than automated workforce management.
- **Delivery-time prediction using machine learning:** The objective is descriptive and diagnostic analytics.
- **Root-cause confirmation:** The dataset does not contain sufficient information about traffic, staffing, inventory or picking times to establish causation.

### 8. Expected business outcome

The diagnostic will help operational teams identify low-performing delivery segments, prioritize investigations, evaluate resource allocation and monitor progress toward the 80% compliance target.

All data used in this project is simulated and does not represent actual Blinkit operations.