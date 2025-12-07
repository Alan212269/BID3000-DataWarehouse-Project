UPDATE dw.fact_order fo
SET payment_id = dp.payment_id
FROM (
  SELECT DISTINCT
    o.order_id,
    CONCAT(o.order_id, '_', p.payment_sequential) AS payment_id
  FROM staging.olist_orders_raw o
  JOIN staging.olist_order_payments_raw p
    ON o.order_id = p.order_id
) AS dp
WHERE fo.order_id = dp.order_id;
