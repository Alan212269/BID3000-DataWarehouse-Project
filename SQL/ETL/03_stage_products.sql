CREATE SCHEMA IF NOT EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.olist_products_raw (
  product_id VARCHAR(50),
  product_category_name VARCHAR(150),
  product_name_lenght INT,
  product_description_lenght INT,
  product_photos_qty INT,
  product_weight_g NUMERIC(10,2),
  product_length_cm NUMERIC(10,2),
  product_height_cm NUMERIC(10,2),
  product_width_cm NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS staging.product_category_translation (
  product_category_name VARCHAR(150),
  product_category_name_english VARCHAR(150)
);
