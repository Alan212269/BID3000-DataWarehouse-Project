INSERT INTO dw.dim_customer (customer_id, city, state, region)
SELECT DISTINCT
  customer_id,
  INITCAP(customer_city) AS city,
  UPPER(customer_state) AS state,
  CASE
    WHEN customer_state IN ('AC','AM','AP','PA','RO','RR','TO') THEN 'North'
    WHEN customer_state IN ('AL','BA','CE','MA','PB','PE','PI','RN','SE') THEN 'Northeast'
    WHEN customer_state IN ('DF','GO','MT','MS') THEN 'Central-West'
    WHEN customer_state IN ('ES','MG','RJ','SP') THEN 'Southeast'
    WHEN customer_state IN ('PR','RS','SC') THEN 'South'
    ELSE 'Unknown'
  END AS region
FROM staging.olist_customers_raw
ON CONFLICT (customer_id) DO NOTHING;
