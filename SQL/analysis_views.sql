-- 1) Revenue by month
CREATE OR REPLACE VIEW dw.v_revenue_by_month AS
SELECT
  dd.year,
  dd.month,
  SUM(fo.revenue) AS total_revenue
FROM dw.fact_order fo
JOIN dw.dim_date dd ON dd.date_id = fo.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

-- 2) Avg review by state
CREATE OR REPLACE VIEW dw.v_avg_review_by_state AS
SELECT
  dc.state,
  ROUND(AVG(fr.review_score)::numeric, 2) AS avg_review
FROM dw.fact_review fr
JOIN dw.dim_customer dc ON dc.customer_id = fr.customer_id
GROUP BY dc.state
ORDER BY avg_review DESC;

-- 3) Late delivery rate by month
CREATE OR REPLACE VIEW dw.v_late_delivery_rate AS
SELECT
  dd.year,
  dd.month,
  AVG( (fr.delivery_delay_days > 0)::int ) AS late_rate
FROM dw.fact_review fr
JOIN dw.dim_date dd ON dd.date_id = fr.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;
