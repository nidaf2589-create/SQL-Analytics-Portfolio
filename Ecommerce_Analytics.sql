-- Project 1: E-Commerce Sales and Customer Analytics
-- MySQL 8.0+. Run this entire file in a fresh Workbench SQL tab.
-- Uses a dedicated database and fixed sample IDs; running again won't duplicate sample rows.

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(80) NOT NULL,
    created_at DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(80) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    CHECK (price >= 0)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    UNIQUE KEY uq_order_product (order_id, product_id),
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    paid_at DATE,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CHECK (amount >= 0)
);

CREATE TABLE IF NOT EXISTS returns (
    return_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    return_date DATE NOT NULL,
    reason VARCHAR(200) NOT NULL,
    quantity_returned INT NOT NULL,
    CONSTRAINT fk_returns_order_product FOREIGN KEY (order_id, product_id)
        REFERENCES order_items(order_id, product_id),
    CHECK (quantity_returned > 0)
);

INSERT INTO customers VALUES
(1,'Aisha Khan','aisha.khan@example.com','Hyderabad','2025-12-10'),
(2,'Rohan Mehta','rohan.mehta@example.com','Mumbai','2026-01-05'),
(3,'Sara Ali','sara.ali@example.com','Bengaluru','2026-02-14'),
(4,'Kabir Shah','kabir.shah@example.com','Pune','2026-03-02'),
(5,'Meera Das','meera.das@example.com','Kolkata','2026-04-18'),
(6,'Arjun Rao','arjun.rao@example.com','Hyderabad','2026-05-21'),
(7,'Noor Fatima','noor.fatima@example.com','Delhi','2025-08-11'),
(8,'Dev Patel','dev.patel@example.com','Chennai','2026-06-30')
ON DUPLICATE KEY UPDATE customer_name=VALUES(customer_name), city=VALUES(city);

INSERT INTO products VALUES
(101,'Wireless Mouse','Electronics',799.00),(102,'Mechanical Keyboard','Electronics',2499.00),
(103,'USB-C Hub','Electronics',1599.00),(104,'Notebook Set','Stationery',299.00),
(105,'Desk Lamp','Home',1199.00),(106,'Water Bottle','Home',499.00),
(107,'Running Shoes','Fashion',3299.00),(108,'Backpack','Fashion',1899.00),
(109,'Bluetooth Speaker','Electronics',2199.00),(110,'Coffee Mug','Home',349.00),
(111,'Webcam','Electronics',2899.00),(112,'Yoga Mat','Sports',999.00)
ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price);

INSERT INTO orders VALUES
(1001,1,'2026-05-03','Completed'),(1002,2,'2026-05-18','Completed'),
(1003,3,'2026-06-07','Completed'),(1004,1,'2026-06-22','Completed'),
(1005,4,'2026-07-12','Completed'),(1006,5,'2026-07-25','Completed'),
(1007,2,'2026-08-09','Completed'),(1008,6,'2026-08-28','Completed'),
(1009,3,'2026-09-14','Completed'),(1010,4,'2026-10-02','Completed'),
(1011,5,'2026-10-19','Completed'),(1012,1,'2026-11-06','Completed'),
(1013,6,'2026-11-21','Completed'),(1014,7,'2025-10-10','Completed'),
(1015,8,'2026-11-25','Cancelled'),(1016,8,'2026-12-02','Completed')
ON DUPLICATE KEY UPDATE customer_id=VALUES(customer_id), order_date=VALUES(order_date), status=VALUES(status);

INSERT INTO order_items VALUES
(1,1001,101,2,799.00),(2,1001,104,3,299.00),(3,1002,102,1,2499.00),
(4,1002,106,2,499.00),(5,1003,107,1,3299.00),(6,1003,108,1,1899.00),
(7,1004,105,1,1199.00),(8,1004,110,2,349.00),(9,1005,109,1,2199.00),
(10,1005,101,1,799.00),(11,1006,112,2,999.00),(12,1006,104,2,299.00),
(13,1007,102,1,2499.00),(14,1007,103,1,1599.00),(15,1008,111,1,2899.00),
(16,1008,101,2,799.00),(17,1009,108,1,1899.00),(18,1009,110,3,349.00),
(19,1010,107,1,3299.00),(20,1010,112,1,999.00),(21,1011,105,2,1199.00),
(22,1011,106,1,499.00),(23,1012,102,1,2499.00),(24,1012,104,4,299.00),
(25,1013,109,2,2199.00),(26,1013,103,1,1599.00),(27,1014,101,1,799.00),
(28,1015,111,1,2899.00),(29,1016,108,1,1899.00)
ON DUPLICATE KEY UPDATE quantity=VALUES(quantity), unit_price=VALUES(unit_price);

INSERT INTO payments VALUES
(5001,1001,'UPI',2495.00,'Paid','2026-05-03'),(5002,1002,'Card',3497.00,'Paid','2026-05-18'),
(5003,1003,'UPI',5198.00,'Paid','2026-06-07'),(5004,1004,'Card',1897.00,'Paid','2026-06-22'),
(5005,1005,'UPI',2998.00,'Paid','2026-07-12'),(5006,1006,'Cash',2596.00,'Paid','2026-07-25'),
(5007,1007,'Card',4098.00,'Paid','2026-08-09'),(5008,1008,'UPI',4497.00,'Paid','2026-08-28'),
(5009,1009,'UPI',2946.00,'Paid','2026-09-14'),(5010,1010,'Card',4298.00,'Paid','2026-10-02'),
(5011,1011,'UPI',2897.00,'Paid','2026-10-19'),(5012,1012,'Card',3695.00,'Paid','2026-11-06'),
(5013,1013,'UPI',5997.00,'Paid','2026-11-21'),(5014,1014,'Card',799.00,'Paid','2025-10-10'),
(5015,1015,'Card',2899.00,'Failed',NULL),(5016,1016,'UPI',1899.00,'Paid','2026-12-02')
ON DUPLICATE KEY UPDATE amount=VALUES(amount), payment_status=VALUES(payment_status), paid_at=VALUES(paid_at);

INSERT INTO returns VALUES
(7001,1003,107,'2026-06-15','Wrong size',1),
(7002,1008,101,'2026-09-02','Item not working',1),
(7003,1011,105,'2026-10-27','Damaged on arrival',1)
ON DUPLICATE KEY UPDATE return_date=VALUES(return_date), reason=VALUES(reason), quantity_returned=VALUES(quantity_returned);

-- 1. Total paid revenue and monthly sales (payments avoid multiplying amounts by order items).
SELECT SUM(amount) AS total_paid_revenue
FROM payments WHERE payment_status='Paid';

SELECT DATE_FORMAT(paid_at,'%Y-%m') AS sales_month, SUM(amount) AS revenue,
       COUNT(DISTINCT order_id) AS paid_orders
FROM payments WHERE payment_status='Paid'
GROUP BY DATE_FORMAT(paid_at,'%Y-%m') ORDER BY sales_month;

-- 2. Top 10 products by units sold (cancelled orders excluded).
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS units_sold
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
JOIN orders o ON o.order_id=oi.order_id
WHERE o.status='Completed'
GROUP BY p.product_id,p.product_name ORDER BY units_sold DESC,p.product_name LIMIT 10;

-- 3. Highest-spending customers, based on successful payments.
SELECT c.customer_id,c.customer_name,SUM(pay.amount) AS lifetime_paid
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
JOIN payments pay ON pay.order_id=o.order_id
WHERE pay.payment_status='Paid'
GROUP BY c.customer_id,c.customer_name ORDER BY lifetime_paid DESC;

-- 4. Month-over-month revenue growth. First month has no prior month for comparison.
WITH monthly AS (
  SELECT DATE_FORMAT(paid_at,'%Y-%m') AS sales_month, SUM(amount) AS revenue
  FROM payments WHERE payment_status='Paid' AND paid_at IS NOT NULL
  GROUP BY DATE_FORMAT(paid_at,'%Y-%m')
), comparison AS (
  SELECT sales_month,revenue,LAG(revenue) OVER (ORDER BY sales_month) AS previous_revenue
  FROM monthly
)
SELECT sales_month,revenue,previous_revenue,
       ROUND(100.0*(revenue-previous_revenue)/NULLIF(previous_revenue,0),2) AS mom_growth_percent
FROM comparison ORDER BY sales_month;

-- 5. Customers with no completed order in the last six months.
SELECT c.customer_id,c.customer_name,MAX(o.order_date) AS last_completed_order
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Completed'
GROUP BY c.customer_id,c.customer_name
HAVING MAX(o.order_date) IS NULL OR MAX(o.order_date) < DATE_SUB(CURDATE(),INTERVAL 6 MONTH);

-- 6. Product return rates by returned units / completed units.
WITH sold AS (
  SELECT oi.product_id,SUM(oi.quantity) AS units_sold
  FROM order_items oi JOIN orders o ON o.order_id=oi.order_id
  WHERE o.status='Completed' GROUP BY oi.product_id
), returned AS (
  SELECT r.product_id,SUM(r.quantity_returned) AS units_returned
  FROM returns r JOIN orders o ON o.order_id=r.order_id
  WHERE o.status='Completed' GROUP BY r.product_id
)
SELECT p.product_name,s.units_sold,COALESCE(r.units_returned,0) AS units_returned,
       ROUND(100.0*COALESCE(r.units_returned,0)/NULLIF(s.units_sold,0),2) AS return_rate_percent
FROM sold s JOIN products p ON p.product_id=s.product_id
LEFT JOIN returned r ON r.product_id=s.product_id
ORDER BY return_rate_percent DESC,p.product_name;

-- 7. Average order value using paid orders.
SELECT ROUND(AVG(order_total),2) AS average_order_value
FROM (SELECT order_id,SUM(amount) AS order_total FROM payments
      WHERE payment_status='Paid' GROUP BY order_id) AS paid_order_totals;

-- Extra: category revenue from paid order line items; line totals are quantity x recorded unit price.
SELECT p.category,ROUND(SUM(oi.quantity*oi.unit_price),2) AS gross_item_sales
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
JOIN orders o ON o.order_id=oi.order_id
WHERE o.status='Completed'
GROUP BY p.category ORDER BY gross_item_sales DESC;
