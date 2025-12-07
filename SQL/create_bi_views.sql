-- Creat bi Schema
CREATE SCHEMA IF NOT EXISTS bi;

-- Monthly revenue
CREATE OR REPLACE VIEW bi.vw_monthly_revenue AS
SELECT dd.year,
       dd.month,
       SUM(fo.revenue) AS total_revenue
FROM dw.fact_order fo
JOIN dw.dim_date dd ON dd.date_id = fo.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

-- Review score distribution
CREATE OR REPLACE VIEW bi.vw_review_score_distribution AS
SELECT review_score,
       COUNT(*) AS cnt
FROM dw.fact_review
GROUP BY review_score
ORDER BY review_score;

-- Late delivery rate by month
CREATE OR REPLACE VIEW bi.vw_late_rate_by_month AS
SELECT dd.year,
       dd.month,
       AVG( (fr.delivery_delay_days > 0)::int ) AS late_rate
FROM dw.fact_review fr
JOIN dw.dim_date dd ON dd.date_id = fr.date_id
GROUP BY dd.year, dd.month
ORDER BY dd.year, dd.month;

-- Quick verify
SELECT * FROM bi.vw_monthly_revenue  LIMIT 5;
SELECT * FROM bi.vw_review_score_distribution LIMIT 5;
SELECT * FROM bi.vw_late_rate_by_month LIMIT 5;

-- Category revenue
CREATE OR REPLACE VIEW bi.vw_category_revenue AS
SELECT dp.category,
       SUM(fo.revenue) AS revenue,
       COUNT(DISTINCT fo.order_id) AS orders
FROM dw.fact_order fo
JOIN dw.dim_product dp ON dp.product_id = fo.product_id
GROUP BY dp.category
ORDER BY revenue DESC;

-- Seller performance
CREATE OR REPLACE VIEW bi.vw_seller_performance AS
SELECT ds.seller_id,
       COUNT(DISTINCT fo.order_id) AS orders,
       SUM(fo.revenue) AS revenue,
       AVG(fr.review_score) AS avg_review,
       AVG( (fr.delivery_delay_days > 0)::int ) AS late_rate
FROM dw.fact_order fo
JOIN dw.dim_seller ds ON ds.seller_id = fo.seller_id
LEFT JOIN dw.fact_review fr ON fr.order_id = fo.order_id
GROUP BY ds.seller_id
ORDER BY revenue DESC;

SELECT * FROM bi.vw_category_revenue LIMIT 10;

SELECT * FROM bi.vw_seller_performance LIMIT 10;

SELECT COUNT(*) FROM bi.vw_category_revenue;
SELECT COUNT(*) FROM bi.vw_seller_performance;
