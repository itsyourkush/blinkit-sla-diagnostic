# Blinkit Delivery SLA — Business Decision Report

## Headline

Overall SLA compliance stands at 79.01% against the 80% target, with Whitefield–Lunch recording just 42.63%.

## Audience and Timeline

Regional Operations Director and City Operations Managers. Weekly operational review, with improvement targeted by the end of the next quarter.

## Data Source and Period

Synthetic SQLite dataset covering 5 October–1 November 2026, containing 6,000 orders, including 5,616 delivered and 384 cancelled orders.

## Decision Required

The Regional Operations Director must decide whether to reallocate riders, adjust store staffing or restrict promotions in underperforming cluster-hour segments.

## What We Found

- Overall compliance is 79.01%, falling 0.99 percentage points below the 80% target.
- Compliance declined from 80.97% in the first seven days to 76.14% in the last seven days.
- Whitefield–Lunch (42.63%), Andheri–Evening (48.49%) and Koramangala–Evening (59.54%) are the three weakest cells.
- Fruits & Vegetables records 62.40% compliance, 17.60 percentage points below target.
- Eight of 24 cluster-hour cells miss the 80% target, including three below 60%.

## Evidence

- Overall performance: `02_aggregation_joins.sql`, `kpi_summary.csv`
- Weekly deterioration: `04_trend.sql`, `daily_compliance.csv`
- Bottlenecks: `03_segments.sql`, `cluster_band_cells.csv`
- Category performance: `category_compliance.csv`
- Statistical validation: `sla_statistics.xlsx`

## Recommendation

- Review rider allocation during Whitefield–Lunch and pilot additional capacity if shortages are confirmed.
- Assess staffing and order-processing capacity during Andheri–Evening.
- Review promotional scheduling during Koramangala–Evening before approving additional demand.
- Investigate Fruits & Vegetables picking, packing and inventory workflows.

## Next Steps

| Action | Owner | Due Date |
|---|---|---|
| Investigate bottleneck cells | City Operations Managers | 14 December 2026 |
| Review category workflows | Category Manager | 16 December 2026 |
| Approve corrective pilots | Regional Operations Director | 18 December 2026 |
| Evaluate pilot performance | Data Analyst | 28 December 2026 |

## Limitations

Synthetic data does not represent actual Blinkit operations. Cancelled orders are excluded from compliance calculations. Daily results are noisy, with approximately 200 delivered orders per day. Staffing shortages, demand surges and inventory issues are possible explanations, but cause unknown. Remaining Tableau implementation and interaction testing are pending.