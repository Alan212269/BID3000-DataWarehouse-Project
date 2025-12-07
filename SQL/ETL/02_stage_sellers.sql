CREATE SCHEMA IF NOT EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.olist_sellers_raw (
  seller_id VARCHAR(50),
  seller_zip_code_prefix VARCHAR(20),
  seller_city VARCHAR(100),
  seller_state VARCHAR(2)
);
