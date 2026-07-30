-- =============================================
-- Nusantara Mart Data Warehouse Schema
-- File: sql/01_create_tables.sql
-- =============================================

-- 1. Drop existing tables if they exist (clean slate)
DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS dim_inventory;
DROP TABLE IF EXISTS dim_products;
DROP TABLE IF EXISTS dim_customers;

-- 2. Create Dimension Tables
CREATE TABLE dim_products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price NUMERIC(12,2)
);

CREATE TABLE dim_customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    area VARCHAR(50)
);

CREATE TABLE dim_inventory (
    product_id VARCHAR(10) PRIMARY KEY REFERENCES dim_products(product_id),
    current_stock NUMERIC(10,0),
    reorder_point NUMERIC(10,0)
);

-- 3. Create Fact Table
CREATE TABLE fact_orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10) REFERENCES dim_customers(customer_id),
    product_id VARCHAR(10) REFERENCES dim_products(product_id),
    quantity NUMERIC(10,0),
    unit_price NUMERIC(12,2),
    revenue NUMERIC(15,2)
);