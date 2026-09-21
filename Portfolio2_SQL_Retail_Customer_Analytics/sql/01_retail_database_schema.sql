-- Portfolio 2: SQL Retail Sales & Customer Analytics
-- PostgreSQL schema

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS sales_staff;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS stores;

CREATE TABLE stores (
    store_id VARCHAR(10) PRIMARY KEY,
    store_name VARCHAR(120) NOT NULL,
    county VARCHAR(60) NOT NULL,
    region VARCHAR(60) NOT NULL,
    store_type VARCHAR(30) NOT NULL
);

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    customer_segment VARCHAR(30) NOT NULL,
    county VARCHAR(60) NOT NULL,
    region VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(60) NOT NULL,
    unit_cost_kes NUMERIC(12,2) NOT NULL,
    unit_price_kes NUMERIC(12,2) NOT NULL,
    source_type VARCHAR(30),
    opening_stock INTEGER NOT NULL
);

CREATE TABLE sales_staff (
    staff_id VARCHAR(10) PRIMARY KEY,
    staff_name VARCHAR(120) NOT NULL,
    store_id VARCHAR(10) NOT NULL REFERENCES stores(store_id),
    county VARCHAR(60) NOT NULL,
    region VARCHAR(60) NOT NULL,
    role VARCHAR(60) NOT NULL
);

CREATE TABLE orders (
    order_id VARCHAR(12) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10) NOT NULL REFERENCES customers(customer_id),
    store_id VARCHAR(10) NOT NULL REFERENCES stores(store_id),
    staff_id VARCHAR(10) NOT NULL REFERENCES sales_staff(staff_id),
    sales_channel VARCHAR(40) NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    delivery_days INTEGER,
    customer_rating INTEGER CHECK (customer_rating BETWEEN 1 AND 5 OR customer_rating IS NULL),
    order_net_sales_kes NUMERIC(14,2) NOT NULL
);

CREATE TABLE order_items (
    order_item_id VARCHAR(15) PRIMARY KEY,
    order_id VARCHAR(12) NOT NULL REFERENCES orders(order_id),
    product_id VARCHAR(10) NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_kes NUMERIC(12,2) NOT NULL,
    discount_pct NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_net_sales_kes NUMERIC(14,2) NOT NULL
);

CREATE TABLE payments (
    payment_id VARCHAR(15) PRIMARY KEY,
    order_id VARCHAR(12) NOT NULL REFERENCES orders(order_id),
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(40) NOT NULL,
    amount_kes NUMERIC(14,2) NOT NULL,
    payment_date DATE NOT NULL
);

CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_store ON orders(store_id);
CREATE INDEX idx_orders_staff ON orders(staff_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_order ON payments(order_id);
