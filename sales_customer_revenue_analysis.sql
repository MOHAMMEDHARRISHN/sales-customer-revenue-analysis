
-- =====================================================
-- PROJECT: SALES AND CUSTOMER REVENUE ANALYSIS
-- TOOL: MYSQL WORKBENCH
-- DATABASE: SalesDB
-- =====================================================


-- SECTION 1: DATABASE CREATION
-- =====================================================

DROP DATABASE IF EXISTS SalesDB;

CREATE DATABASE SalesDB;

USE SalesDB;


-- SECTION 2: CREATE TABLES
-- =====================================================

-- TABLE 1: CUSTOMERS

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    registration_date DATE
);


-- TABLE 2: PRODUCTS

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);


-- TABLE 3: ORDERS

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE,
    status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- TABLE 4: ORDER DETAILS

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    discount DECIMAL(5,2) DEFAULT 0,

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- SECTION 3: INSERT SAMPLE CUSTOMERS
-- =====================================================

INSERT INTO customers
(customer_name, email, city, registration_date)
VALUES
('Arun Kumar', 'arun@gmail.com', 'Coimbatore', '2025-01-10'),
('Priya Sharma', 'priya@gmail.com', 'Chennai', '2025-01-15'),
('Rahul Kumar', 'rahul@gmail.com', 'Bangalore', '2025-02-05'),
('Sneha R', 'sneha@gmail.com', 'Erode', '2025-02-12'),
('Karthik M', 'karthik@gmail.com', 'Salem', '2025-03-01'),
('Divya S', 'divya@gmail.com', 'Chennai', '2025-03-15'),
('Vijay Kumar', 'vijay@gmail.com', 'Coimbatore', '2025-04-01'),
('Meena R', 'meena@gmail.com', 'Madurai', '2025-04-10'),
('Sanjay P', 'sanjay@gmail.com', 'Bangalore', '2025-05-05'),
('Nithya S', 'nithya@gmail.com', 'Erode', '2025-05-20');


-- SECTION 4: INSERT SAMPLE PRODUCTS
-- =====================================================

INSERT INTO products
(product_name, category, price)
VALUES
('Laptop', 'Electronics', 55000.00),
('Smartphone', 'Electronics', 25000.00),
('Headphones', 'Accessories', 2000.00),
('Keyboard', 'Accessories', 1500.00),
('Mouse', 'Accessories', 800.00),
('Monitor', 'Electronics', 12000.00),
('Printer', 'Electronics', 15000.00),
('Webcam', 'Accessories', 3000.00),
('Tablet', 'Electronics', 20000.00),
('Speaker', 'Accessories', 5000.00);


-- SECTION 5: INSERT SAMPLE ORDERS
-- =====================================================

INSERT INTO orders
(customer_id, order_date, status)
VALUES
(1, '2025-06-01', 'Completed'),
(2, '2025-06-02', 'Completed'),
(3, '2025-06-03', 'Pending'),
(4, '2025-06-04', 'Completed'),
(5, '2025-06-05', 'Cancelled'),
(1, '2025-06-06', 'Completed'),
(6, '2025-06-07', 'Completed'),
(7, '2025-06-08', 'Pending'),
(8, '2025-06-09', 'Completed'),
(2, '2025-06-10', 'Completed'),
(9, '2025-06-11', 'Completed'),
(3, '2025-06-12', 'Cancelled'),
(4, '2025-06-13', 'Completed'),
(5, '2025-06-14', 'Completed'),
(7, '2025-06-15', 'Completed');


-- SECTION 6: INSERT ORDER DETAILS
-- =====================================================

INSERT INTO order_details
(order_id, product_id, quantity, discount)
VALUES
(1, 1, 1, 5),
(1, 3, 2, 10),
(2, 2, 1, 5),
(2, 4, 2, 0),
(3, 1, 1, 0),
(4, 5, 3, 5),
(4, 6, 1, 10),
(5, 2, 1, 0),
(6, 1, 1, 10),
(6, 8, 2, 5),
(7, 9, 1, 5),
(7, 3, 1, 0),
(8, 7, 1, 10),
(9, 2, 2, 5),
(9, 5, 2, 0),
(10, 1, 1, 5),
(10, 4, 3, 10),
(11, 6, 2, 5),
(12, 3, 2, 0),
(13, 2, 1, 10),
(13, 8, 1, 5),
(14, 1, 2, 10),
(14, 5, 5, 0),
(15, 9, 1, 0),
(15, 3, 3, 5);


-- SECTION 7: DATABASE VALIDATION
-- =====================================================

SHOW TABLES;

DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_details;


-- Check total records

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'products', COUNT(*) FROM products

UNION ALL

SELECT 'orders', COUNT(*) FROM orders

UNION ALL

SELECT 'order_details', COUNT(*) FROM order_details;


-- Check invalid discounts

SELECT *
FROM order_details
WHERE discount < 0 OR discount > 100;


-- Check invalid quantities

SELECT *
FROM order_details
WHERE quantity <= 0;


-- SECTION 8: BASIC JOIN ANALYSIS
-- =====================================================

-- Customer and order information

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- Order and product details

SELECT
    o.order_id,
    o.customer_id,
    od.product_id,
    od.quantity,
    od.discount
FROM orders o
INNER JOIN order_details od
ON o.order_id = od.order_id;

-- Complete transaction report

SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    od.quantity,
    p.price,
    od.discount,
    o.status,
    ROUND(
        od.quantity * p.price *
        (1 - od.discount / 100),
        2
    ) AS revenue
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id;

-- SECTION 9: CUSTOMER REVENUE ANALYSIS
-- =====================================================

-- Query 1: Total revenue per customer

SELECT
    c.customer_id,
    c.customer_name,
    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_revenue DESC;

-- Query 2: Customers generating more than 50000

SELECT
    c.customer_name,
    SUM(
        od.quantity * p.price *
        (1 - od.discount / 100)
    ) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

HAVING total_revenue > 50000

ORDER BY total_revenue DESC;

-- Query 3: Completed orders per customer

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_orders DESC;

-- Query 4: Average order value per customer

SELECT
    c.customer_name,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name;

-- Query 5: Customers with no completed orders

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
AND o.status = 'Completed'
WHERE o.order_id IS NULL;

-- Query 6: All customers including zero revenue

SELECT
    c.customer_id,
    c.customer_name,

    COALESCE(
        ROUND(
            SUM(
                od.quantity * p.price *
                (1 - od.discount / 100)
            ), 2
        ), 0
    ) AS total_revenue
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
AND o.status = 'Completed'
LEFT JOIN order_details od
ON o.order_id = od.order_id
LEFT JOIN products p
ON od.product_id = p.product_id

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_revenue DESC;


-- SECTION 10: PRODUCT SALES ANALYSIS
-- =====================================================

-- Query 1: Product-wise revenue

SELECT
    p.product_id,
    p.product_name,
    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS total_revenue
FROM products p
INNER JOIN order_details od
ON p.product_id = od.product_id
INNER JOIN orders o
ON od.order_id = o.order_id

WHERE o.status = 'Completed'

GROUP BY
    p.product_id,
    p.product_name

ORDER BY total_revenue DESC;

-- Query 2: Best-selling products by quantity

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold

FROM products p

INNER JOIN order_details od
ON p.product_id = od.product_id

INNER JOIN orders o
ON od.order_id = o.order_id

WHERE o.status = 'Completed'

GROUP BY
    p.product_id,
    p.product_name

ORDER BY total_quantity_sold DESC;

-- Query 3: Category-wise revenue

SELECT
    p.category,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS category_revenue

FROM products p

INNER JOIN order_details od
ON p.product_id = od.product_id

INNER JOIN orders o
ON od.order_id = o.order_id

WHERE o.status = 'Completed'

GROUP BY p.category

ORDER BY category_revenue DESC;


-- Query 4: Products never included in any order

SELECT
    p.product_id,
    p.product_name

FROM products p

LEFT JOIN order_details od
ON p.product_id = od.product_id

WHERE od.product_id IS NULL;


-- Query 5: Products with zero completed sales

SELECT
    p.product_id,
    p.product_name

FROM products p

LEFT JOIN order_details od
ON p.product_id = od.product_id

LEFT JOIN orders o
ON od.order_id = o.order_id
AND o.status = 'Completed'

WHERE o.order_id IS NULL;


-- Query 6: Products generating more than 20000

SELECT
    p.product_name,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS total_revenue

FROM products p

INNER JOIN order_details od
ON p.product_id = od.product_id

INNER JOIN orders o
ON od.order_id = o.order_id

WHERE o.status = 'Completed'

GROUP BY
    p.product_id,
    p.product_name

HAVING total_revenue > 20000

ORDER BY total_revenue DESC;


-- SECTION 11: ADVANCED SQL ANALYSIS
-- =====================================================

-- Query 1: Customers with above-average revenue

SELECT
    customer_name,
    total_revenue

FROM (
    SELECT
        c.customer_id,
        c.customer_name,

        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ) AS total_revenue

    FROM customers c

    INNER JOIN orders o
    ON c.customer_id = o.customer_id

    INNER JOIN order_details od
    ON o.order_id = od.order_id

    INNER JOIN products p
    ON od.product_id = p.product_id

    WHERE o.status = 'Completed'

    GROUP BY
        c.customer_id,
        c.customer_name

) AS customer_sales

WHERE total_revenue > (
    SELECT AVG(total_revenue)

    FROM (
        SELECT
            o.customer_id,

            SUM(
                od.quantity * p.price *
                (1 - od.discount / 100)
            ) AS total_revenue

        FROM orders o

        INNER JOIN order_details od
        ON o.order_id = od.order_id

        INNER JOIN products p
        ON od.product_id = p.product_id

        WHERE o.status = 'Completed'

        GROUP BY o.customer_id

    ) AS average_sales
);


-- Query 2: Customer categorisation using CASE

SELECT
    c.customer_name,

    COALESCE(
        ROUND(
            SUM(
                CASE
                    WHEN o.status = 'Completed'
                    THEN od.quantity * p.price *
                         (1 - od.discount / 100)
                    ELSE 0
                END
            ), 2
        ), 0
    ) AS total_revenue,

    CASE

        WHEN COALESCE(
            SUM(
                CASE
                    WHEN o.status = 'Completed'
                    THEN od.quantity * p.price *
                         (1 - od.discount / 100)
                    ELSE 0
                END
            ), 0
        ) >= 50000
        THEN 'High Value Customer'

        WHEN COALESCE(
            SUM(
                CASE
                    WHEN o.status = 'Completed'
                    THEN od.quantity * p.price *
                         (1 - od.discount / 100)
                    ELSE 0
                END
            ), 0
        ) >= 20000
        THEN 'Medium Value Customer'

        ELSE 'Low Value Customer'

    END AS customer_category

FROM customers c

LEFT JOIN orders o
ON c.customer_id = o.customer_id

LEFT JOIN order_details od
ON o.order_id = od.order_id

LEFT JOIN products p
ON od.product_id = p.product_id

GROUP BY
    c.customer_id,
    c.customer_name;


-- Query 3: NULLIF to prevent division by zero

SELECT
    c.customer_name,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS total_revenue,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ) / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS average_order_value

FROM customers c

INNER JOIN orders o
ON c.customer_id = o.customer_id

INNER JOIN order_details od
ON o.order_id = od.order_id

INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name;


-- Query 4: CTE for customer revenue

WITH customer_revenue AS (

    SELECT
        c.customer_id,
        c.customer_name,

        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ) AS total_revenue

    FROM customers c

    INNER JOIN orders o
    ON c.customer_id = o.customer_id

    INNER JOIN order_details od
    ON o.order_id = od.order_id

    INNER JOIN products p
    ON od.product_id = p.product_id

    WHERE o.status = 'Completed'

    GROUP BY
        c.customer_id,
        c.customer_name

)

SELECT *
FROM customer_revenue
WHERE total_revenue > 20000
ORDER BY total_revenue DESC;


-- SECTION 12: BUSINESS INSIGHTS
-- =====================================================

-- Query 1: Order status summary

SELECT
    status,
    COUNT(*) AS total_orders

FROM orders

GROUP BY status

ORDER BY total_orders DESC;


-- Query 2: Monthly revenue

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS monthly_revenue

FROM orders o

INNER JOIN order_details od
ON o.order_id = od.order_id

INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')

ORDER BY sales_month;


-- Query 3: Top 5 customers by revenue

SELECT
    c.customer_name,

    ROUND(
        SUM(
            od.quantity * p.price *
            (1 - od.discount / 100)
        ), 2
    ) AS total_revenue

FROM customers c

INNER JOIN orders o
ON c.customer_id = o.customer_id

INNER JOIN order_details od
ON o.order_id = od.order_id

INNER JOIN products p
ON od.product_id = p.product_id

WHERE o.status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_revenue DESC

LIMIT 5;


-- SECTION 13: FINAL DATABASE CHECK
-- =====================================================

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'products', COUNT(*) FROM products

UNION ALL

SELECT 'orders', COUNT(*) FROM orders

UNION ALL

SELECT 'order_details', COUNT(*) FROM order_details;


-- END OF PROJECT
-- =====================================================
