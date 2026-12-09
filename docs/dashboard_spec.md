# Blinkit Delivery SLA Diagnostic — Dashboard Specification

## 1. Project Overview

**Dashboard title:** Blinkit Delivery SLA Diagnostic

**Business objective:** Identify underperforming cluster-hour combinations and support weekly operational decisions regarding staffing, rider allocation and promotional activity.

**Target audience:** Regional Operations Director and operational managers.

**Analysis period:** 5 October 2026 to 1 November 2026.

**Data source:** Synthetic delivery data generated using Python and analysed using SQLite.

**SLA definition:** A delivered order meets the SLA if its delivery duration is less than or equal to 10 minutes.

**Performance benchmark:** At least 80% compliance in every cluster-hour combination.

### Implementation Status

- W1 Daily Trend: Chart implementation started in Tableau Public. Final annotations and settings require confirmation.
- W2 Cluster-Band Cells: Proposed configuration.
- W3 Worst N: Proposed configuration.
- W4 Category: Proposed configuration.
- W5 Big Numbers: Proposed configuration.
- Dashboard assembly and interactivity: Proposed configuration, not tested.
- Data story: Text specification completed.

The numerical findings below are assignment checkpoints and expected results from the Part B exports. Unbuilt views are not represented as completed Tableau visualisations.

---

## 2. W1 — Daily Trend

**Data source:** `daily_compliance.csv`

**Purpose:** Identify changes in daily SLA compliance over the analysis period.

### Worksheet Configuration

| Property | Configuration |
|---|---|
| Columns | DAY(order_date), continuous |
| Rows | AVG(compliance_pct) |
| Marks type | Line |
| Colour | Dark blue |
| Labels | Disabled |
| Tooltip | order_date, compliance_pct, delivered_orders |
| Filters | None |
| Sort | Chronological ascending |
| Y-axis | 0–100 |
| Reference line | 80% SLA Target |

### Expected Displayed Values

| Metric | Value |
|---|---:|
| Daily observations | 28 |
| First day — 5 October | 76.50% |
| Last day — 1 November | 73.91% |
| Lowest day — 31 October | 72.86% |
| First seven days | 80.97% |
| Last seven days | 76.14% |
| Weekly change | −4.83 percentage points |

### Required Point Annotation

Lowest SLA compliance: 72.86%  
31 October 2026  
7.14 percentage points below the 80% target.

### Required Area Annotation

Last seven days: 26 October – 1 November 2026.  
SLA compliance: 76.14%.  
Down 4.83 percentage points compared with the first seven days.

### Business Interpretation

Delivery SLA compliance declined between the first and last seven-day periods. Daily values may fluctuate because approximately 200 delivered orders contribute to each day's result. The cause of the decline is unknown.

---

## 3. W2 — Cluster-Band Cells

**Implementation status:** Proposed.

**Data source:** `cluster_band_cells.csv`

**Purpose:** Identify the weakest cluster-hour combinations.

### Worksheet Configuration

| Property | Configuration |
|---|---|
| Columns | AVG(compliance_pct) |
| Rows | cell_label |
| Marks type | Bar |
| Orientation | Horizontal |
| Colour | Bottleneck Highlight |
| Labels | AVG(compliance_pct), two decimal places |
| Filter | city |
| Sort | Compliance ascending |
| Tooltip | city, cluster, band, delivered_orders, compliance_pct, avg_minutes |
| Reference line | 80% |
| Annotations | None |

### Calculated Field — Bottleneck Highlight

```tableau
IF [rank_overall] <= 3 THEN
    "Bottleneck"
ELSE
    "Other Cells"
END
```

### Colour Configuration

- Bottleneck: Red (#DC2626).
- Other Cells: Grey (#B0B0B0).

### Expected Highlighted Values

| Rank | Cluster-Band Cell | Compliance | Gap from 80% |
|---:|---|---:|---:|
| 1 | Whitefield - Lunch | 42.63% | 37.37 pts |
| 2 | Andheri - Evening | 48.49% | 31.51 pts |
| 3 | Koramangala - Evening | 59.54% | 20.46 pts |

The unfiltered view contains 24 bars. Three cells are below 60%, eight are below 80%, and sixteen meet or exceed the target.

### Business Interpretation

Whitefield during lunch and Andheri during evening represent the weakest cluster-hour combinations in their respective cities. Koramangala during evening is the third-lowest segment.

These segments should receive priority operational investigation. The causes of their low compliance are unknown.

---

## 4. W3 — Worst N

**Implementation status:** Proposed.

**Data source:** `cluster_band_cells.csv`

**Purpose:** Allow management to dynamically examine the lowest-performing cluster-hour combinations.

### Parameter Configuration

| Property | Setting |
|---|---|
| Parameter name | Worst N |
| Data type | Integer |
| Current value | 3 |
| Allowable values | Range |
| Minimum | 3 |
| Maximum | 7 |
| Step size | 1 |

### Worksheet Configuration

| Property | Configuration |
|---|---|
| Columns | AVG(compliance_pct) |
| Rows | cell_label |
| Marks type | Bar |
| Colour | Red |
| Labels | AVG(compliance_pct) |
| Sort | Compliance ascending |
| Filter | Bottom N cell_label by AVG(compliance_pct) |
| Parameter control | Worst N |
| City filter | Excluded |
| Annotations | None |

### Bottom N Filter

1. Add `cell_label` to the Filters shelf.
2. Open the Top tab.
3. Select By field.
4. Select Bottom.
5. Select the Worst N parameter.
6. Select `compliance_pct` with Average aggregation.

### Expected Results — N = 3

| Rank | Cell | Compliance |
|---:|---|---:|
| 1 | Whitefield - Lunch | 42.63% |
| 2 | Andheri - Evening | 48.49% |
| 3 | Koramangala - Evening | 59.54% |

### Expected Results — N = 5

| Rank | Cell | Compliance |
|---:|---|---:|
| 1 | Whitefield - Lunch | 42.63% |
| 2 | Andheri - Evening | 48.49% |
| 3 | Koramangala - Evening | 59.54% |
| 4 | Pending CSV verification | Pending |
| 5 | Pending CSV verification | Pending |

The fourth and fifth values must be obtained directly from `cluster_band_cells.csv`. They have not been independently verified.

### Expected Dashboard Filter Action

When the Whitefield - Lunch bar is selected in W2, W3 should display:

| Cell | Compliance |
|---|---:|
| Whitefield - Lunch | 42.63% |

This interaction is specified but has not been tested in Tableau.

---

## 5. W4 — Category

**Implementation status:** Proposed.

**Data source:** `category_compliance.csv`

**Purpose:** Compare delivery SLA compliance across product categories.

### Worksheet Configuration

| Property | Configuration |
|---|---|
| Columns | AVG(compliance_pct) |
| Rows | category |
| Marks type | Bar |
| Orientation | Horizontal |
| Colour | Category Highlight |
| Labels | AVG(compliance_pct) |
| Sort | Compliance ascending |
| Filters | None |
| Reference line | 80% |
| Annotations | None |

### Calculated Field — Category Highlight

```tableau
IF [category] = "Fruits & Vegetables" THEN
    "Priority Category"
ELSE
    "Other Categories"
END
```

### Colour Configuration

- Priority Category: Red.
- Other Categories: Grey.

### Expected Displayed Values

| Category | Compliance |
|---|---:|
| Fruits & Vegetables | 62.40% |
| Household or Personal Care — verify CSV | 81.63% |
| Snacks