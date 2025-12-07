CREATE SCHEMA IF NOT EXISTS dw;

CREATE TABLE IF NOT EXISTS dw.dim_date (
  date_id DATE PRIMARY KEY,
  day SMALLINT NOT NULL,
  month SMALLINT NOT NULL,
  month_name VARCHAR(20) NOT NULL,
  year SMALLINT NOT NULL,
  weekday VARCHAR(20) NOT NULL
);

WITH d AS (
  SELECT gs::date AS d
  FROM generate_series('2015-01-01'::date, '2019-12-31'::date, interval '1 day') gs
)
INSERT INTO dw.dim_date (date_id, day, month, month_name, year, weekday)
SELECT
  d,
  EXTRACT(day   FROM d)::smallint,
  EXTRACT(month FROM d)::smallint,
  TO_CHAR(d, 'Month'),
  EXTRACT(year  FROM d)::smallint,
  TO_CHAR(d, 'Day')
FROM d
ON CONFLICT (date_id) DO NOTHING;

CREATE TABLE IF NOT EXISTS dw.dim_customer (
  customer_id VARCHAR(50) PRIMARY KEY,
  city VARCHAR(100) NOT NULL,
  state VARCHAR(2) NOT NULL,
  region VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS dw.dim_product (
  product_id VARCHAR(50) PRIMARY KEY,
  category VARCHAR(150),
  weight_g NUMERIC(10,2),
  length_cm NUMERIC(10,2),
  height_cm NUMERIC(10,2),
  width_cm NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS dw.dim_seller (
  seller_id VARCHAR(50) PRIMARY KEY,
  city VARCHAR(100) NOT NULL,
  state VARCHAR(2) NOT NULL
);

CREATE TABLE IF NOT EXISTS dw.dim_payment (
  payment_id VARCHAR(50) PRIMARY KEY,
  payment_type VARCHAR(30) NOT NULL,
  installments SMALLINT,
  payment_value NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS dw.fact_order (
  order_item_id SERIAL PRIMARY KEY,
  order_id VARCHAR(50) NOT NULL,
  customer_id VARCHAR(50) REFERENCES dw.dim_customer(customer_id),
  product_id VARCHAR(50) REFERENCES dw.dim_product(product_id),
  seller_id VARCHAR(50) REFERENCES dw.dim_seller(seller_id),
  payment_id VARCHAR(50) REFERENCES dw.dim_payment(payment_id),
  date_id DATE REFERENCES dw.dim_date(date_id),
  price NUMERIC(10,2),
  freight_value NUMERIC(10,2),
  revenue NUMERIC(10,2),
  quantity INT
);

CREATE TABLE IF NOT EXISTS dw.fact_review (
  review_id VARCHAR(50) PRIMARY KEY,
  order_id VARCHAR(50) NOT NULL,               -- no FK (order-level grain)
  customer_id VARCHAR(50) REFERENCES dw.dim_customer(customer_id),
  date_id DATE REFERENCES dw.dim_date(date_id),
  review_score SMALLINT,
  delivery_delay_days INT
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'dw'
ORDER BY table_name;

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema='dw' AND table_name='dim_customer';

SELECT tc.table_name, kcu.column_name, ccu.table_name AS ref_table, ccu.column_name AS ref_column
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
  ON tc.constraint_name = kcu.constraint_name AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
  ON ccu.constraint_name = tc.constraint_name AND ccu.table_schema = tc.table_schema
WHERE tc.table_schema = 'dw' AND tc.constraint_type = 'FOREIGN KEY'
ORDER BY tc.table_name, kcu.column_name;

CREATE INDEX IF NOT EXISTS ix_fact_order_date     ON dw.fact_order(date_id);
CREATE INDEX IF NOT EXISTS ix_fact_order_customer ON dw.fact_order(customer_id);
CREATE INDEX IF NOT EXISTS ix_fact_order_product  ON dw.fact_order(product_id);
CREATE INDEX IF NOT EXISTS ix_fact_review_date    ON dw.fact_review(date_id);
CREATE INDEX IF NOT EXISTS ix_fact_review_customer ON dw.fact_review(customer_id);




