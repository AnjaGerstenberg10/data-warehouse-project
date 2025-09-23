# Data Warehouse Project

This project demonstrates the design and implementation of a small-scale data warehouse using PostgreSQL 14. The warehouse integrates customer, product, sales, and date dimensions, providing a clean structure for analytical queries and reporting.

## Features
Star Schema Design with:
dim_customer: customer details
dim_product: product details
dim_date: date dimension
fact_sales: sales fact table linking all dimensions
CSV Data Import into staging tables (tmp_*) and subsequent ETL into dimension and fact tables
Referential Integrity enforced via foreign key constraints
Data Transformation: Mapping IDs to dates and ensuring type consistency
Ready for analytical queries like total sales by customer, product, and date

## Technologies
PostgreSQL 14 (Homebrew)
SQL (DDL, DML, JOINs, CASE statements, ETL logic)
CSV Data for input

## Project Structure
data_warehouse_csv/
├── customers.csv
├── products.csv
└── sales.csv

sql/
├── create_tables.sql       -- Dimension and fact table creation
├── load_staging.sql        -- Loading CSV files into tmp tables
├── etl.sql                 -- Transform and insert into final tables
└── queries.sql             -- Example analytical queries

## How to Run

Start PostgreSQL on a custom port (if default port is occupied):
pg_ctl -D /usr/local/var/postgresql@14 -o "-p 5433" -l /usr/local/var/postgresql@14/logfile start
psql -p 5433 -U <your_user> postgres

Create the data warehouse database:
CREATE DATABASE data_warehouse;
\c data_warehouse

Create staging and final tables:
\i sql/create_tables.sql

Load CSV files into staging tables:
\copy tmp_customers FROM '/path/to/customers.csv' DELIMITER ',' CSV HEADER;
\copy tmp_products FROM '/path/to/products.csv' DELIMITER ',' CSV HEADER;
\copy tmp_sales FROM '/path/to/sales.csv' DELIMITER ',' CSV HEADER;

Transform and insert data into final tables:
\i sql/etl.sql

Run analytical queries:
\i sql/queries.sql

## Example Queries
-- Total sales per customer
SELECT c.first_name, SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_customer c ON f.customer_id = c.customer_id
GROUP BY c.first_name;

-- Total sales per product
SELECT p.product_name, SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.product_name;

-- Monthly sales
SELECT d.year, d.month, SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;

