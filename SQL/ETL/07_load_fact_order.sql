INSERT INTO dw.fact_order
  (order_id, customer_id, product_id, seller_id, payment_id, date_id, price, freight_value, revenue, quantity)
SELECT
  oi.order_id,
  o.customer_id,
  oi.product_id,
  oi.seller_id,
  NULL AS payment_id,
  CAST(o.order_purchase_timestamp AS DATE) AS date_id,
  oi.price::NUMERIC(10,2),
  oi.freight_value::NUMERIC(10,2),
  (oi.price + oi.freight_value)::NUMERIC(10,2) AS revenue,
  1 AS quantity
FROM staging.olist_order_items_raw oi
JOIN staging.olist_orders_raw o
  ON o.order_id = oi.order_id;
