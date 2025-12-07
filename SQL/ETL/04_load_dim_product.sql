INSERT INTO dw.dim_product (product_id, category, weight_g, length_cm, height_cm, width_cm)
SELECT DISTINCT
  p.product_id,
  COALESCE(INITCAP(t.product_category_name_english), INITCAP(p.product_category_name)) AS category,
  NULLIF(p.product_weight_g, 0)::NUMERIC(10,2)  AS weight_g,
  NULLIF(p.product_length_cm, 0)::NUMERIC(10,2) AS length_cm,
  NULLIF(p.product_height_cm, 0)::NUMERIC(10,2) AS height_cm,
  NULLIF(p.product_width_cm, 0)::NUMERIC(10,2)  AS width_cm
FROM staging.olist_products_raw p
LEFT JOIN staging.product_category_translation t
  ON t.product_category_name = p.product_category_name
WHERE p.product_id IS NOT NULL
ON CONFLICT (product_id) DO NOTHING;
