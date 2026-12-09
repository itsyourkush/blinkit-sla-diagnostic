## Task

Draft a one-page business decision report using only the supplied analytical findings. Perform writing only, not numerical recomputation.

## Context

This project analyses synthetic Blinkit delivery data from 5 October to 1 November 2026. The audience is the Regional Operations Director.

| Metric | Value |
|---|---:|
| Total orders | 6000 |
| Delivered orders | 5616 |
| Cancelled orders | 384 |
| SLA target | 80% |
| Overall compliance | 79.01% |
| First seven days | 80.97% |
| Last seven days | 76.14% |
| Whitefield - Lunch | 42.63% |
| Andheri - Evening | 48.49% |
| Koramangala - Evening | 59.54% |
| Fruits & Vegetables | 62.40% |
| Cells below 60% | 3 |
| Cells below 80% | 8 |
| Total cluster-band cells | 24 |

## Constraints

- Maximum 350 words.
- Use only the supplied numerical findings.
- Do not recompute statistics.
- Exclude cancelled orders from SLA compliance.
- Do not invent operational causes.
- Include actionable recommendations and limitations.
- Identify the dataset as synthetic.

## Format

Use the following sections:

1. Headline
2. Audience and Timeline
3. Data Source and Period
4. Decision Required
5. What We Found
6. Evidence
7. Recommendation
8. Next Steps
9. Limitations

---

## AI-Assisted Drafting and Review

**AI tool:** ChatGPT

**Purpose:** Business report drafting, critical review and improvement of written communication.

**Approach:** The existing structured prompt was used to generate a fresh report draft from the supplied analytical findings. The draft was reviewed against the assignment requirements.

AI was used for writing and reviewing the report, not for recomputing the analytical results.

## First-Draft Problems and Prompt Corrections

### Problem 1 — Vague Evidence

**First-draft problem:**

The evidence section referred generally to SQL analysis, exported datasets and spreadsheet statistics without identifying specific repository files.

**Why this is a problem:**

The evaluator cannot easily trace individual business findings to their supporting analytical outputs.

**Prompt correction:**

For every major finding, include the exact repository file path that supports the claim. Use plain-text paths rather than external links.

**Required improvement:**

Identify relevant evidence files, including:

- `02_aggregation_joins.sql`
- `03_segments.sql`
- `04_trend.sql`
- `kpi_summary.csv`
- `cluster_band_cells.csv`
- `category_compliance.csv`
- `daily_compliance.csv`
- `sla_statistics.xlsx`

### Problem 2 — Missing Ownership and Deadlines

**First-draft problem:**

The next-steps section suggested operational investigation and monitoring but did not assign specific owner roles or due dates.

**Why this is a problem:**

Recommendations without ownership and deadlines are difficult to implement and monitor.

**Prompt correction:**

Provide a next-steps table containing a specific action, responsible owner role and proposed due date for every action.

**Required improvement:**

Assign responsibilities to City Operations Managers, the Category Manager, the Regional Operations Director and the Data Analyst.

### Problem 3 — Incomplete Statistical Limitations

**First-draft problem:**

The limitations section acknowledged synthetic data and unknown causes but did not address the uncertainty associated with daily delivery volumes.

**Why this is a problem:**

Individual daily compliance figures may fluctuate and should not automatically be interpreted as evidence of sustained operational deterioration.

**Prompt correction:**

State that approximately 200 delivered orders contribute to each day's result and that single-day compliance figures are noisy.

**Required improvement:**

Include the daily-noise limitation and prioritise weekly comparisons when discussing sustained performance changes.

### Problem 4 — Missing Explicit Comparison Benchmarks

**First-draft problem:**

The overall and category findings presented compliance percentages without consistently restating the relevant performance benchmark.

**Why this is a problem:**

A percentage alone does not communicate whether operational performance meets the required standard.

**Prompt correction:**

Explicitly identify the 80% SLA benchmark when discussing overall compliance, underperforming cells and category performance. Preserve the verified percentages.

**Required improvement:**

Clearly communicate the relationship between observed compliance and the operational target.

---

## Revised Prompt

### Task

Revise the initial one-page business decision report using the existing verified analytical findings.

Perform writing and editing only. Do not recompute statistics or introduce unsupported numerical results.

### Context

The project analyses synthetic Blinkit delivery operations between 5 October and 1 November 2026.

The intended audience is the Regional Operations Director.

Use the numerical input table supplied in the original prompt.

The report should support decisions concerning rider allocation, staffing and promotional scheduling in underperforming cluster-hour combinations.

### Constraints

- Keep the report within 350 words.
- Preserve the supplied analytical findings.
- Use the inclusive ten-minute SLA definition.
- Exclude cancelled orders from compliance calculations.
- Explicitly identify the 80% performance benchmark.
- Include no more than five findings.
- Provide exact repository evidence paths.
- Include at least three verb-led recommendations tied to specific cells or categories.
- Assign owner roles and proposed due dates to all next steps.
- State that daily results are noisy because approximately 200 delivered orders contribute to each day.
- Use the phrase "cause unknown" where causal evidence is unavailable.
- Do not claim that staffing shortages, rider shortages or inventory problems have been proven.
- Clearly identify the data as synthetic.
- Disclose incomplete Tableau implementation and interaction testing.

### Format

Produce a concise Markdown report with the following labelled sections:

1. Headline
2. Audience and Timeline
3. Data Source and Period
4. Decision Required
5. What We Found
6. Evidence
7. Recommendation
8. Next Steps
9. Limitations

---

## Validation Note

### 1. Title

Blinkit Delivery SLA Diagnostic — AI-Assisted Business Report Validation

### 2. Sources

The report is supported by the following project files:

- `docs/requirements.md`
- `blinkit_sla.db`
- `verify.sql`
- `02_aggregation_joins.sql`
- `03_segments.sql`
- `04_trend.sql`
- `cluster_band_cells.csv`
- `daily_compliance.csv`
- `category_compliance.csv`
- `kpi_summary.csv`
- `sla_statistics.xlsx`
- `docs/one_page_report.md`

### 3. AI Usage

ChatGPT was used to generate a fresh report draft from the existing structured prompt, identify writing deficiencies and propose revised instructions.

The AI was not used to replace the original SQL calculations or spreadsheet statistical formulas.

### 4. Checks Actually Performed

During the AI-assisted review, the committed GitHub files were inspected to confirm:

- Overall compliance of 79.01% in `kpi_summary.csv`.
- First-seven-days compliance of 80.97%.
- Last-seven-days compliance of 76.14%.
- Whitefield - Lunch compliance of 42.63%.
- Andheri - Evening compliance of 48.49%.
- Koramangala - Evening compliance of 59.54%.
- Fruits & Vegetables compliance of 62.40%.
- The presence of 24 cluster-hour cells.
- Three cells below 60% and eight cells below 80%.
- The presence of labelled report sections, evidence paths, recommendations, owner roles, due dates and limitations in the committed business report.

The first draft was compared against the assignment requirements and the existing committed business report.

Independent execution of the SQLite queries, spreadsheet formula inspection and Tableau interaction testing were not performed during this AI-assisted review.

### 5. Changes Made

The revised prompt addresses four observed first-draft deficiencies:

- Vague evidence references.
- Missing ownership and deadlines.
- Incomplete statistical limitations.
- Inconsistent comparison benchmarks.

The existing committed report already contains these improvements. The revised prompt formalises them for reproducible future drafting.

The owner roles and deadlines are proposed operational planning decisions rather than observed historical facts.

### 6. Analysis Limits

- The dataset is synthetic and does not represent actual Blinkit operational performance.
- The analysis establishes descriptive patterns, not causal relationships.
- Cancelled orders are excluded from delivery SLA compliance.
- Daily results may be noisy because of limited daily sample sizes.
- The available data cannot establish staffing, inventory or rider-related causes.
- Remaining Tableau visualisations and dashboard interactions have not been fully implemented or tested.
- AI-generated recommendations require human operational review before implementation.

## Final Review Status

The AI-assisted review and prompt revision are documented.

The existing business report is retained because it already incorporates the identified improvements. This review was conducted after that report was committed and does not represent an earlier historical drafting sequence.

The project findings should be interpreted within the limitations of the synthetic dataset.