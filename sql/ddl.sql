CREATE TABLE IF NOT EXISTS transactions (
    transaction_id   SERIAL PRIMARY KEY,
    transaction_date DATE NOT NULL,
    customer_id      VARCHAR(20) NOT NULL,
    gender           VARCHAR(10),
    age              INT CHECK (age >= 0),
    product_category VARCHAR(50),
    quantity         INT CHECK (quantity >= 0),
    price_per_unit   NUMERIC(10,2) CHECK (price_per_unit >= 0),
    total_amount     NUMERIC(12,2) CHECK (total_amount >= 0)
);
