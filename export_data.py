
import sqlite3
import csv
from pathlib import Path

# Project directory and database path
BASE_DIR = Path(__file__).resolve().parent
DB_PATH = BASE_DIR / "blinkit_sla.db"

# Check whether the database exists
if not DB_PATH.is_file():
    raise FileNotFoundError("blinkit_sla.db not found")

# Connect to SQLite
conn = sqlite3.connect(DB_PATH)


# Reusable function to export SQL results
def export_csv(filename, query):

    cursor = conn.execute(query)

    headers = [column[0] for column in cursor.description]

    rows = cursor.fetchall()

    file_path = BASE_DIR / filename

    with open(file_path, "w", newline="", encoding="utf-8") as file:

        writer = csv.writer(file)

        writer.writerow(headers)

        writer.writerows(rows)

    print(f"{filename}: {len(rows)} rows exported")


# Reusable CTE for cell segmentation and ranking

cells_cte = """
WITH cells AS (
    SELECT
        s.city,
        s.cluster,
        h.band,
        s.cluster || ' - ' || h.band AS cell_label,

        COUNT(o.delivery_minutes) AS delivered_orders,

        SUM(o.within_sla) AS within_sla_orders,

        ROUND(
            SUM(o.within_sla) * 100.0 /
            COUNT(o.delivery_minutes), 2
        ) AS compliance_pct,

        ROUND(AVG(o.delivery_minutes), 2) AS avg_minutes

    FROM orders AS o

    INNER JOIN dark_stores AS s
        ON o.store_id = s.store_id

    INNER JOIN hour_bands AS h
        ON STRFTIME('%H', o.order_ts) = h.hour_text

    WHERE o.status = 'Delivered'

    GROUP BY s.city, s.cluster, h.band

    HAVING COUNT(o.delivery_minutes) >= 150
),

ranked_cells AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY city
            ORDER BY compliance_pct ASC
        ) AS rank_in_city,

        RANK() OVER (
            ORDER BY compliance_pct ASC
        ) AS rank_overall

    FROM cells
)
"""


# 1. Cluster and hour-band performance

cluster_query = cells_cte + """
SELECT
    city,
    cluster,
    band,
    cell_label,
    delivered_orders,
    within_sla_orders,
    compliance_pct,
    avg_minutes,
    rank_overall

FROM ranked_cells

ORDER BY rank_overall;
"""


# 2. Daily compliance

daily_query = """
SELECT
    order_date,

    COUNT(delivery_minutes) AS delivered_orders,

    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct

FROM orders

WHERE status = 'Delivered'

GROUP BY order_date

ORDER BY order_date;
"""


# 3. Product category compliance

category_query = """
SELECT
    category,

    COUNT(delivery_minutes) AS delivered_orders,

    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct

FROM orders

GROUP BY category

ORDER BY compliance_pct ASC;
"""


# 4. KPI summary

kpi_query = """
SELECT

    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS overall_compliance_pct,

    (
        SELECT ROUND(
            SUM(within_sla) * 100.0 /
            COUNT(delivery_minutes), 2
        )
        FROM orders
        WHERE status = 'Delivered'
        AND order_date BETWEEN
            '2026-10-05' AND '2026-10-11'
    ) AS first_7_days_pct,

    (
        SELECT ROUND(
            SUM(within_sla) * 100.0 /
            COUNT(delivery_minutes), 2
        )
        FROM orders
        WHERE status = 'Delivered'
        AND order_date BETWEEN
            '2026-10-26' AND '2026-11-01'
    ) AS last_7_days_pct

FROM orders;
"""


# 5. Individual delivery times for focus cells

focus_query = cells_cte + """
, focus_cells AS (

    SELECT city, cluster, band

    FROM ranked_cells

    WHERE rank_in_city = 1

    OR rank_overall = (
        SELECT MAX(rank_overall)
        FROM ranked_cells
    )
)

SELECT
    o.order_id,
    s.city,
    s.cluster,
    h.band,
    o.delivery_minutes

FROM orders AS o

INNER JOIN dark_stores AS s
    ON o.store_id = s.store_id

INNER JOIN hour_bands AS h
    ON STRFTIME('%H', o.order_ts) = h.hour_text

INNER JOIN focus_cells AS f
    ON s.city = f.city
    AND s.cluster = f.cluster
    AND h.band = f.band

WHERE o.status = 'Delivered'

ORDER BY s.cluster, h.band, o.order_id;
"""


# Execute all five exports

try:

    export_csv("cluster_band_cells.csv", cluster_query)

    export_csv("daily_compliance.csv", daily_query)

    export_csv("category_compliance.csv", category_query)

    export_csv("kpi_summary.csv", kpi_query)

    export_csv("focus_delivery_minutes.csv", focus_query)

finally:

    conn.close()

print("\nAll five CSV files exported successfully.")
