INSERT INTO dw.dim_payment (payment_id, payment_type)
SELECT DISTINCT
  CONCAT(order_id, '_', payment_sequential) AS payment_id,
  INITCAP(payment_type) AS payment_type
FROM staging.olist_order_payments_raw
WHERE payment_type IS NOT NULL
ON CONFLICT (payment_id) DO NOTHING;
