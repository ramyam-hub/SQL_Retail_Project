# SQL_Retail_Project
End-to-end SQL project: schema design, joins, window functions, CTEs
# SQL Retail Project

End-to-end SQL project covering database design, data modeling, and 
advanced query writing — built using MySQL Workbench.

## Project Overview
A retail sales database with customers, products, and orders, 
demonstrating real-world SQL skills used in Data Analyst and 
Data Engineer roles.

## Database Schema
- **customers** — customer_id, name, city, state, signup_date
- **products** — product_id, name, category, price
- **orders** — order_id, customer_id, product_id, quantity, order_date
  (linked via foreign keys)

## Skills Demonstrated
- Database & table design with primary/foreign keys
- INSERT, SELECT, WHERE, ORDER BY
- Aggregate functions (COUNT, SUM, AVG)
- JOINs (multi-table queries)
- GROUP BY and HAVING
- Window functions (ROW_NUMBER, RANK, PARTITION BY)
- Subqueries
- CTEs (WITH clause)
- CASE statements (business logic)
- Views (reusable saved queries)

## Key Queries Included
- Top customer by total spend
- Top order per customer (RANK + PARTITION BY)
- Customers spending above average (subquery)
- Order value classification (CASE: High/Medium/Low)
- Reusable order_details view joining all 3 tables

## Tools Used
- MySQL 8.0
- MySQL Workbench

## File
- `retail_sql_project.sql` — full schema, sample data, and all queries
