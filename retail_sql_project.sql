CREATE DATABASE retail_sales_db;
USE retail_sales_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert customers
INSERT INTO customers (customer_name, city, state, signup_date) VALUES
('John Smith', 'Atlanta', 'Georgia', '2023-01-15'),
('Sarah Lee', 'Dallas', 'Texas', '2023-02-20'),
('Mike Johnson', 'Miami', 'Florida', '2023-03-10'),
('Emily Davis', 'Seattle', 'Washington', '2023-04-05'),
('Chris Brown', 'Atlanta', 'Georgia', '2023-05-18');

-- Insert products
INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 899.99),
('Office Chair', 'Furniture', 149.99),
('Coffee Maker', 'Appliances', 49.99),
('Wireless Mouse', 'Electronics', 25.99),
('Desk Lamp', 'Furniture', 34.99);

-- Insert orders
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2024-01-10'),
(2, 2, 2, '2024-01-15'),
(3, 3, 1, '2024-01-20'),
(1, 4, 3, '2024-02-01'),
(4, 5, 1, '2024-02-05'),
(5, 1, 1, '2024-02-10'),
(2, 3, 2, '2024-02-15'),
(3, 2, 1, '2024-03-01');

SELECT * FROM customers;

SELECT customer_name, city, state
FROM customers
WHERE state = 'Georgia';

SELECT customer_name, city, signup_date
FROM customers
ORDER BY signup_date DESC;

SELECT 
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_items_sold
FROM orders;

SELECT 
    c.customer_name,
    p.product_name,
    o.quantity,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT 
    c.customer_name,
    p.product_name,
    o.quantity,
    p.price,
    (o.quantity * p.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY total_amount DESC;

SELECT 
    c.customer_name,
    SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT 
    c.customer_name,
    SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name
HAVING total_spent > 100
ORDER BY total_spent DESC;

SELECT 
    c.customer_name,
    p.product_name,
    (o.quantity * p.price) AS total_amount,
    ROW_NUMBER() OVER (ORDER BY (o.quantity * p.price) DESC) AS row_num
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT customer_name, product_name, total_amount, rnk
FROM (
    SELECT 
        c.customer_name,
        p.product_name,
        (o.quantity * p.price) AS total_amount,
        RANK() OVER (PARTITION BY c.customer_name ORDER BY (o.quantity * p.price) DESC) AS rnk
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products p ON o.product_id = p.product_id
) ranked
WHERE rnk = 1;

SELECT 
    customer_name,
    total_spent
FROM (
    SELECT 
        c.customer_name,
        SUM(o.quantity * p.price) AS total_spent
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.customer_name
) customer_totals
WHERE total_spent > (
    SELECT AVG(quantity * price)
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
);

WITH customer_totals AS (
    SELECT 
        c.customer_name,
        SUM(o.quantity * p.price) AS total_spent
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products p ON o.product_id = p.product_id
    GROUP BY c.customer_name
)
SELECT *
FROM customer_totals
ORDER BY total_spent DESC;

SELECT 
    c.customer_name,
    p.product_name,
    (o.quantity * p.price) AS total_amount,
    CASE 
        WHEN (o.quantity * p.price) >= 500 THEN 'High Value'
        WHEN (o.quantity * p.price) >= 100 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY total_amount DESC;



SELECT * FROM order_details WHERE category = 'Electronics';