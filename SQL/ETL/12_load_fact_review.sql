INSERT INTO dw.fact_review
  (review_id, order_id, customer_id, date_id, review_score, delivery_delay_days)
SELECT
  r.review_id,
  r.order_id,
  o.customer_id,
  CAST(r.review_creation_date AS DATE) AS date_id,
  r.review_score,
  CASE
    WHEN o.order_delivered_customer_date IS NULL THEN NULL
    WHEN o.order_estimated_delivery_date IS NULL THEN NULL
    ELSE CAST(DATE_PART('day',
           o.order_delivered_customer_date::timestamp
           - o.order_estimated_delivery_date::timestamp) AS INT)
  END AS delivery_delay_days
FROM staging.olist_order_reviews_raw r
JOIN staging.olist_orders_raw o
  ON o.order_id = r.order_id
WHERE r.review_id IS NOT NULL
ON CONFLICT (review_id) DO NOTHING;
