CREATE TABLE dim_customer (
    customer_key    SERIAL PRIMARY KEY,
    customer_id     INTEGER NOT NULL UNIQUE,
    is_unknown      BOOLEAN NOT NULL DEFAULT FALSE
);


INSERT INTO dim_customer (customer_id, is_unknown)
VALUES (-1, TRUE);


CREATE TABLE dim_product (
    product_key     SERIAL PRIMARY KEY,
    stock_code      VARCHAR(20) NOT NULL UNIQUE,
    description     VARCHAR(500)
);


CREATE TABLE dim_date (
    date_key        INTEGER PRIMARY KEY,
    full_date       DATE NOT NULL UNIQUE,
    year            INTEGER NOT NULL,
    quarter         INTEGER NOT NULL,
    month           INTEGER NOT NULL,
    month_name      VARCHAR(20) NOT NULL,
    day             INTEGER NOT NULL,
    day_of_week     VARCHAR(20) NOT NULL,
    is_weekend      BOOLEAN NOT NULL
);


CREATE TABLE dim_country (
    country_key     SERIAL PRIMARY KEY,
    country_name    VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE fact_sales (
    sale_key        BIGSERIAL PRIMARY KEY,
    invoice_no      VARCHAR(20) NOT NULL,
    customer_key    INTEGER NOT NULL REFERENCES dim_customer(customer_key),
    product_key     INTEGER NOT NULL REFERENCES dim_product(product_key),
    date_key        INTEGER NOT NULL REFERENCES dim_date(date_key),
    country_key     INTEGER NOT NULL REFERENCES dim_country(country_key),
    quantity        INTEGER NOT NULL,
    unit_price      NUMERIC(10, 2) NOT NULL,
    total_amount    NUMERIC(12, 2) NOT NULL,
    is_cancelled    BOOLEAN NOT NULL DEFAULT FALSE
);


CREATE INDEX idx_fact_customer ON fact_sales(customer_key);
CREATE INDEX idx_fact_product  ON fact_sales(product_key);
CREATE INDEX idx_fact_date     ON fact_sales(date_key);
CREATE INDEX idx_fact_country  ON fact_sales(country_key);
CREATE INDEX idx_fact_invoice  ON fact_sales(invoice_no);

CREATE TABLE fact_adjustments (
    adjustment_key  BIGSERIAL PRIMARY KEY,
    invoice_no      VARCHAR(20) NOT NULL,
    stock_code      VARCHAR(20) NOT NULL,
    description     VARCHAR(500),
    adjustment_type VARCHAR(30) NOT NULL,
    quantity        INTEGER NOT NULL,
    unit_price      NUMERIC(12, 2) NOT NULL,
    amount          NUMERIC(12, 2) NOT NULL,
    invoice_date    TIMESTAMP,
    country         VARCHAR(100)
);
