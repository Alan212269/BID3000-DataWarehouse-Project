-- Average review score per category
CREATE OR REPLACE VIEW bi_vw_avg_review_by_category AS
SELECT
  dp.category            AS category,
  ROUND(AVG(fr.review_score)::numeric, 2) AS avg_review
FROM dw.fact_review fr
JOIN dw.fact_order fo      ON fo.order_id = fr.order_id
JOIN dw.dim_product dp     ON dp.product_id = fo.product_id
GROUP BY dp.category;

-- (Optional) Full distribution per category if you want stacked bars, etc.
CREATE OR REPLACE VIEW bi_vw_review_distribution_by_category AS
SELECT
  dp.category            AS category,
  fr.review_score        AS review_score,
  COUNT(*)               AS cnt
FROM dw.fact_review fr
JOIN dw.fact_order fo      ON fo.order_id = fr.order_id
JOIN dw.dim_product dp     ON dp.product_id = fo.product_id
GROUP BY dp.category, fr.review_score;
