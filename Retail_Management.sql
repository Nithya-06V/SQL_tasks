CREATE DATABASE IF NOT EXISTS RetailManagementDB;
USE RetailManagementDB;

-- 1. CREATE TABLES

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(40) NOT NULL,
    registration_date DATE NOT NULL,
    phone_number VARCHAR(15)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(40) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(40),
    salary DECIMAL(10,2) CHECK (salary > 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);

-- 2. INSERT SAMPLE DATA

INSERT INTO Customers VALUES
(1,'Anu','anu@gmail.com','Chennai','2025-01-10',NULL),
(2,'Bala','bala@gmail.com','Coimbatore','2025-02-15',NULL),
(3,'Charu','charu@gmail.com','Madurai','2025-03-20',NULL),
(4,'Dinesh','dinesh@gmail.com','Chennai','2025-04-05',NULL),
(5,'Ezhil','ezhil@gmail.com','Salem','2025-05-12',NULL),
(6,'Farah','farah@gmail.com','Trichy','2025-06-18',NULL),
(7,'Gokul','gokul@gmail.com','Coimbatore','2025-07-22',NULL),
(8,'Hema','hema@gmail.com','Chennai','2025-08-09',NULL),
(9,'Irfan','irfan@gmail.com','Madurai','2025-09-14',NULL),
(10,'Jaya','jaya@gmail.com','Salem','2025-10-25',NULL);

INSERT INTO Products VALUES
(1,'Laptop','Electronics',45000,20,DEFAULT),
(2,'Mouse','Electronics',600,100,DEFAULT),
(3,'Keyboard','Electronics',1200,60,DEFAULT),
(4,'Chair','Furniture',3500,25,DEFAULT),
(5,'Table','Furniture',5000,15,DEFAULT),
(6,'Bottle','Accessories',500,80,DEFAULT),
(7,'Bag','Accessories',1500,40,DEFAULT),
(8,'Monitor','Electronics',12000,18,DEFAULT);

INSERT INTO Employees VALUES
(1,'Arun','Sales',30000),
(2,'Banu','Sales',35000),
(3,'Cathy','IT',50000),
(4,'David','IT',60000),
(5,'Esha','HR',40000);

INSERT INTO Orders VALUES
(101,1,'2026-01-05','Completed'),
(102,2,'2026-01-10','Completed'),
(103,3,'2026-02-02','Completed'),
(104,1,'2026-02-15','Completed'),
(105,4,'2026-03-01','Completed'),
(106,5,'2026-03-12','Completed'),
(107,6,'2026-04-05','Completed'),
(108,7,'2026-04-18','Completed'),
(109,8,'2026-05-02','Cancelled'),
(110,9,'2026-05-20','Completed');

INSERT INTO Order_Items VALUES
(1,101,1,1,45000),
(2,101,2,2,600),
(3,102,3,1,1200),
(4,102,6,2,500),
(5,103,4,2,3500),
(6,103,7,1,1500),
(7,104,8,1,12000),
(8,104,2,1,600),
(9,105,5,1,5000),
(10,105,6,3,500),
(11,106,1,1,45000),
(12,107,7,2,1500),
(13,108,3,2,1200),
(14,109,4,1,3500),
(15,110,8,1,12000);

INSERT INTO Payments VALUES
(1,101,46200,'2026-01-05'),
(2,102,2200,'2026-01-10'),
(3,103,8500,'2026-02-02'),
(4,104,12600,'2026-02-15'),
(5,105,6500,'2026-03-01'),
(6,106,45000,'2026-03-12'),
(7,107,3000,'2026-04-05'),
(8,108,2400,'2026-04-18'),
(9,109,3500,'2026-05-02'),
(10,110,12000,'2026-05-20');

-- 3. ALTER TABLE AND DML

ALTER TABLE Customers ADD phone_number_new VARCHAR(15);
UPDATE Customers SET phone_number_new = '9000000001' WHERE customer_id = 1;
ALTER TABLE Customers MODIFY name VARCHAR(80);
ALTER TABLE Customers RENAME COLUMN phone_number_new TO mobile_number;

UPDATE Products SET price = price * 1.10 WHERE category = 'Accessories';

-- Delete a cancelled order and its dependent rows.
DELETE FROM Orders WHERE status = 'Cancelled';

INSERT INTO Customers (customer_id,name,email,city,registration_date)
VALUES (11,'Kiran','kiran@gmail.com','Chennai','2026-06-01');
UPDATE Customers SET city = 'Erode' WHERE customer_id = 11;
DELETE FROM Customers WHERE customer_id = 11;

-- 4. SELECT, AGGREGATE, STRING AND DATE FUNCTIONS

-- Q12. Customers from Chennai
SELECT * FROM Customers WHERE city = 'Chennai';

-- Q13. Products priced between 500 and 5000
SELECT * FROM Products WHERE price BETWEEN 500 AND 5000;

-- Q14. Number of customers in each city
SELECT city, COUNT(*) AS total_customers FROM Customers GROUP BY city;

-- Q15. Average, minimum and maximum product price
SELECT AVG(price) AS average_price, MIN(price) AS minimum_price,
       MAX(price) AS maximum_price FROM Products;

-- Q16. Total revenue from orders
SELECT SUM(quantity * unit_price) AS total_revenue FROM Order_Items;

-- Q17. Customer names in uppercase
SELECT UPPER(name) AS customer_name FROM Customers;

-- Q18. Year and month of orders
SELECT order_id, YEAR(order_date) AS order_year,
       MONTH(order_date) AS order_month FROM Orders;

-- Q19. Days since customer registration
SELECT name, DATEDIFF(CURDATE(), registration_date) AS days_registered
FROM Customers;

-- Q20. Customer names containing letter a
SELECT * FROM Customers WHERE name LIKE '%a%';

-- Q21. Number of orders each month
SELECT YEAR(order_date) AS order_year, MONTH(order_date) AS order_month,
       COUNT(*) AS total_orders
FROM Orders GROUP BY YEAR(order_date), MONTH(order_date);

-- 5. JOINS AND SUBQUERIES

-- Q22. Customer names with order details
SELECT c.name, o.order_id, o.order_date, o.status
FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id;

-- Q23. All customers, including customers without orders
SELECT c.name, o.order_id
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id;

-- Q24. Product names and order quantities
SELECT p.product_name, oi.quantity
FROM Products p INNER JOIN Order_Items oi ON p.product_id = oi.product_id;

-- Q25. Customers who never placed an order
SELECT c.name FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q26. Products priced above average
SELECT * FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

-- Q27. Customers with more orders than the average customer
SELECT c.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >
(
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM Orders GROUP BY customer_id
    ) AS order_totals
);

-- Q28. Customer names and total purchase amount
SELECT c.name, COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_purchase
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;

-- Q29. Products never ordered
SELECT p.product_name FROM Products p
LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- 6. COMMON TABLE EXPRESSIONS (CTEs)

-- Q30. Customers whose purchases exceed 20000
WITH CustomerSales AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT c.name, cs.total_sales
FROM CustomerSales cs JOIN Customers c ON cs.customer_id = c.customer_id
WHERE cs.total_sales > 20000;

-- Q31. Top five customers by sales
WITH CustomerSales AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT c.name, cs.total_sales
FROM CustomerSales cs JOIN Customers c ON cs.customer_id = c.customer_id
ORDER BY cs.total_sales DESC LIMIT 5;

-- Q32. Monthly revenue using a CTE
WITH MonthlySales AS (
    SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
)
SELECT * FROM MonthlySales ORDER BY sales_month;

-- Q33. Products whose sales quantity is above average
WITH ProductSales AS (
    SELECT p.product_id, p.product_name, COALESCE(SUM(oi.quantity),0) AS sold_qty
    FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT * FROM ProductSales
WHERE sold_qty > (SELECT AVG(sold_qty) FROM ProductSales);

-- Q34. Multiple CTEs for order count and revenue
WITH OrderCounts AS (
    SELECT customer_id, COUNT(*) AS total_orders
    FROM Orders GROUP BY customer_id
),
CustomerRevenue AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS revenue
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT c.name, COALESCE(oc.total_orders,0) AS total_orders,
       COALESCE(cr.revenue,0) AS revenue
FROM Customers c
LEFT JOIN OrderCounts oc ON c.customer_id = oc.customer_id
LEFT JOIN CustomerRevenue cr ON c.customer_id = cr.customer_id;

-- 7. WINDOW FUNCTIONS

-- Q35. Employee salary and department average
SELECT name, department, salary,
       AVG(salary) OVER (PARTITION BY department) AS department_average
FROM Employees;

-- Q36. Rank products by price
SELECT product_name, price, RANK() OVER (ORDER BY price DESC) AS price_rank
FROM Products;

-- Q37. Dense rank employees by salary
SELECT name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM Employees;

-- Q38. Running total revenue
SELECT order_id, order_date, order_revenue,
       SUM(order_revenue) OVER (ORDER BY order_date, order_id) AS running_total
FROM (
    SELECT o.order_id, o.order_date,
           SUM(oi.quantity * oi.unit_price) AS order_revenue
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
) AS order_sales;

-- Q39. Latest order of each customer
SELECT customer_id, order_id, order_date
FROM (
    SELECT customer_id, order_id, order_date,
           ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS row_num
    FROM Orders
) AS ranked_orders
WHERE row_num = 1;

-- Q40. Rank products within each category
SELECT product_name, category, price,
       RANK() OVER (PARTITION BY category ORDER BY price DESC) AS category_rank
FROM Products;

-- Q41. Compare monthly revenue with previous month
WITH MonthlyRevenue AS (
    SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
)
SELECT sales_month, revenue,
       LAG(revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
FROM MonthlyRevenue;

-- 8. VIEWS

-- Q42. Customer order summary view
CREATE VIEW Customer_Order_Summary AS
SELECT c.customer_id, c.name, COUNT(DISTINCT o.order_id) AS order_count,
       COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_purchase
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;

-- Q43. Product stock status view
CREATE VIEW Product_Stock_Status AS
SELECT product_id, product_name, stock,
       CASE WHEN stock < 20 THEN 'Low Stock' ELSE 'Available' END AS stock_status
FROM Products;

-- Q44. Monthly revenue view
CREATE VIEW Monthly_Revenue AS
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m');

-- Q45. Retrieve data from views
SELECT * FROM Customer_Order_Summary;
SELECT * FROM Product_Stock_Status;
SELECT * FROM Monthly_Revenue;

-- 9. STORED PROCEDURES

DELIMITER //

-- Q46. Get orders for one customer
CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT * FROM Orders WHERE customer_id = p_customer_id;
END//

-- Q47. Increase or decrease product price by percentage
CREATE PROCEDURE UpdateProductPrice(IN p_product_id INT, IN p_percentage DECIMAL(5,2))
BEGIN
    UPDATE Products
    SET price = price + (price * p_percentage / 100)
    WHERE product_id = p_product_id;
END//

-- Q48. Create a new order and order item, then reduce stock
CREATE PROCEDURE RegisterNewOrder(
    IN p_customer_id INT, IN p_product_id INT, IN p_quantity INT
)
BEGIN
    DECLARE new_order_id INT;
    DECLARE current_stock INT;

    SELECT stock INTO current_stock
    FROM Products WHERE product_id = p_product_id;

    IF current_stock IS NULL OR current_stock < p_quantity OR p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid product or insufficient stock';
    ELSE
        START TRANSACTION;
        SELECT COALESCE(MAX(order_id),100) + 1 INTO new_order_id FROM Orders;
        INSERT INTO Orders VALUES (new_order_id,p_customer_id,CURDATE(),'Pending');
        INSERT INTO Order_Items
        SELECT COALESCE(MAX(item_id),0) + 1,new_order_id,product_id,p_quantity,price
        FROM Products WHERE product_id = p_product_id;
        UPDATE Products SET stock = stock - p_quantity WHERE product_id = p_product_id;
        COMMIT;
    END IF;
END//

DELIMITER ;

-- Q49. Execute the procedures with sample inputs
CALL GetCustomerOrders(1);
CALL UpdateProductPrice(2,5);
-- Example: creates a new order for customer 10, product 2, quantity 1.
-- Run this call only once because it creates a new order.
CALL RegisterNewOrder(10,2,1);

-- 10. TRIGGERS

-- Q51 and Q52. Reduce stock and prevent negative stock
DELIMITER //

CREATE TRIGGER Reduce_Product_Stock
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;
    SELECT stock INTO available_stock
    FROM Products WHERE product_id = NEW.product_id;

    IF available_stock IS NULL OR available_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient product stock';
    ELSE
        UPDATE Products
        SET stock = stock - NEW.quantity
        WHERE product_id = NEW.product_id;
    END IF;
END//

DELIMITER ;

-- Q53. updated_at is automatically changed by the column definition in Products.

-- Q54. Audit table for product price changes
CREATE TABLE Product_Price_Audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Q55. Save old and new prices
DELIMITER //

CREATE TRIGGER Save_Product_Price_Change
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_Audit(product_id,old_price,new_price)
        VALUES (OLD.product_id,OLD.price,NEW.price);
    END IF;
END//

DELIMITER ;

-- 11. INTEGRATED BUSINESS ANALYSIS

-- Q56. Top five customers by total spending
SELECT c.name, SUM(oi.quantity * oi.unit_price) AS total_spending
FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC LIMIT 5;

-- Q57. Category with highest revenue
SELECT p.category, SUM(oi.quantity * oi.unit_price) AS revenue
FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.category ORDER BY revenue DESC LIMIT 1;

-- Q58. Low-stock products with high sales
SELECT p.product_name, p.stock, SUM(oi.quantity) AS quantity_sold
FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.stock
HAVING p.stock < 20 AND SUM(oi.quantity) >= 2;

-- Q59. Employees in departments with above-average salaries
SELECT name, department, salary
FROM Employees
WHERE department IN (
    SELECT department FROM Employees
    GROUP BY department HAVING AVG(salary) > (SELECT AVG(salary) FROM Employees)
);

-- Q60. Customers with no purchase in the last 90 days
SELECT c.name
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1 FROM Orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_date >= CURDATE() - INTERVAL 90 DAY
);

-- Q61. Month with highest revenue
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY revenue DESC LIMIT 1;

-- Q62. Second-highest revenue-generating product
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS revenue
FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC LIMIT 1 OFFSET 1;

-- Q63. Customer purchase report using joins, CTE and window function
WITH PurchaseReport AS (
    SELECT c.customer_id, c.name,
           COUNT(DISTINCT o.order_id) AS order_count,
           COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_spending
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id = o.customer_id
    LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
)
SELECT name, order_count, total_spending,
       DENSE_RANK() OVER (ORDER BY total_spending DESC) AS spending_rank
FROM PurchaseReport;

-- 12. ADDITIONAL CHALLENGE QUESTIONS

-- Q64. Third-highest salary in each department without LIMIT
SELECT department, name, salary
FROM (
    SELECT department, name, salary,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
    FROM Employees
) AS ranked_salary
WHERE salary_rank = 3;

-- Q65. Customers who placed orders in three consecutive months
WITH CustomerMonths AS (
    SELECT DISTINCT customer_id,
           YEAR(order_date) * 12 + MONTH(order_date) AS month_number
    FROM Orders
)
SELECT DISTINCT c.name
FROM CustomerMonths a
JOIN CustomerMonths b
  ON a.customer_id = b.customer_id AND b.month_number = a.month_number + 1
JOIN CustomerMonths d
  ON b.customer_id = d.customer_id AND d.month_number = b.month_number + 1
JOIN Customers c ON c.customer_id = a.customer_id;

-- Q66. Duplicate customer email addresses
SELECT email, COUNT(*) AS duplicate_count
FROM Customers GROUP BY email HAVING COUNT(*) > 1;

-- Q67. Highest-selling product in each category
WITH ProductQuantity AS (
    SELECT p.product_id, p.product_name, p.category,
           COALESCE(SUM(oi.quantity),0) AS total_sold
    FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
RankedProducts AS (
    SELECT *, RANK() OVER (PARTITION BY category ORDER BY total_sold DESC) AS product_rank
    FROM ProductQuantity
)
SELECT product_name, category, total_sold
FROM RankedProducts WHERE product_rank = 1;

-- Q68. Transaction example
START TRANSACTION;
UPDATE Products SET stock = stock - 1 WHERE product_id = 1;
-- Use COMMIT to save the change:
COMMIT;

