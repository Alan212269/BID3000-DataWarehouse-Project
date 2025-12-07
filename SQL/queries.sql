-- Query #1 — Time-based analysis (Monthly Revenue Trend)
-- Purpose: Summarize total revenue by Year and Month to observe growth patterns.
SELECT dd.year, dd.month, SUM(fo.revenue) AS total_revenue
FROM dw.fact_order fo
JOIN dw.dim_date dd ON dd.date_id = fo.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

-- Query #2 — Multi-level aggregation with ROLLUP
-- Purpose: Show revenue by Year and Month, plus automatic monthly and yearly totals.
-- How to read: Regular rows = year+month; NULL in month = yearly total; both NULL = grand total.
SELECT
  dd.year,
  dd.month,
  SUM(fo.revenue) AS total_revenue
FROM dw.fact_order fo
JOIN dw.dim_date dd ON dd.date_id = fo.date_id
GROUP BY ROLLUP (dd.year, dd.month)
ORDER BY dd.year NULLS LAST, dd.month NULLS LAST;

-- Query #3 — Window function (ranking)
-- Purpose: Rank sellers by monthly revenue to find top performers each month.
-- Tip: Add WHERE rev_rank <= 10 to keep only Top 10 per month.
WITH seller_monthly AS (
  SELECT
    dd.year,
    dd.month,
    fo.seller_id,
    SUM(fo.revenue) AS revenue
  FROM dw.fact_order fo
  JOIN dw.dim_date dd ON dd.date_id = fo.date_id
  GROUP BY dd.year, dd.month, fo.seller_id
)
SELECT
  year,
  month,
  seller_id,
  revenue,
  RANK() OVER (PARTITION BY year, month ORDER BY revenue DESC) AS rev_rank
FROM seller_monthly
ORDER BY year, month, rev_rank;

-- Query #4 — Complex filter (compare against overall average)
-- Purpose: Find sellers whose late-delivery rate is ABOVE the global average late rate.
-- Business value: Targets underperforming logistics for coaching or SLA review.
SELECT
  fo.seller_id,
  ROUND(AVG((fr.delivery_delay_days > 0)::int)::numeric, 4) AS seller_late_rate
FROM dw.fact_order fo
JOIN dw.fact_review fr ON fr.order_id = fo.order_id
GROUP BY fo.seller_id
HAVING AVG((fr.delivery_delay_days > 0)::int) >
       (SELECT AVG((fr2.delivery_delay_days > 0)::int) FROM dw.fact_review fr2)
ORDER BY seller_late_rate DESC;

-- Query #5 — Business metric #1 (AOV)
-- Purpose: Average Order Value (AOV) by Year-Month = total revenue / distinct orders.
-- Business value: Measures revenue quality per order; use with marketing and pricing strategy.
SELECT
  dd.year,
  dd.month,
  ROUND(
    SUM(fo.revenue)::numeric / NULLIF(COUNT(DISTINCT fo.order_id), 0),
    2
  ) AS avg_order_value
FROM dw.fact_order fo
JOIN dw.dim_date dd ON dd.date_id = fo.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

-- Query #6 — Business metric #2 (Late delivery rate over time)
-- Purpose: Late Delivery Rate by Year-Month (share of orders with delivery_delay_days > 0).
-- Business value: Tracks operational reliability; correlate with peaks to plan capacity.
SELECT
  dd.year,
  dd.month,
  ROUND(AVG((fr.delivery_delay_days > 0)::int)::numeric, 4) AS late_rate
FROM dw.fact_review fr
JOIN dw.dim_date dd ON dd.date_id = fr.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;
