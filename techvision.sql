-- TechVision Company Database
-- DBMS: MySQL 8.0+
-- All data in this project is fictional and intended for learning.

CREATE DATABASE IF NOT EXISTS TechVision
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE TechVision;

DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_employee_department
      FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_order_status
      CHECK (status IN ('Completed', 'Pending', 'Cancelled')),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Order_Details (
    detail_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 1. Departments
INSERT INTO Departments VALUES
(1, 'Sales'), (2, 'IT'), (3, 'HR');

-- 2. Employees
INSERT INTO Employees VALUES
(1, 'Ahmed Ali', 900, 1),
(2, 'Sara Hassan', 1000, 1),
(3, 'Omar Khalid', 1200, 2),
(4, 'Noor Sami', 1300, 2),
(5, 'Zainab Adel', 800, 3),
(6, 'Mustafa Karim', 850, 3);

-- 3. Customers
INSERT INTO Customers VALUES
(1, 'Ali Mohammed', 'Baghdad'),
(2, 'Hassan Ahmed', 'Basra'),
(3, 'Mariam Saad', 'Mosul'),
(4, 'Kareem Omar', 'Baghdad'),
(5, 'Rana Sami', 'Erbil');

-- 4. Products
INSERT INTO Products VALUES
(1, 'Laptop', 800),
(2, 'Mouse', 20),
(3, 'Keyboard', 35),
(4, 'Monitor', 200),
(5, 'Office Chair', 150);

-- 5. Orders
INSERT INTO Orders VALUES
(1, 1, 1, '2026-01-05', 'Completed'),
(2, 2, 1, '2026-01-12', 'Completed'),
(3, 3, 2, '2026-01-20', 'Pending'),
(4, 1, 2, '2026-02-03', 'Completed'),
(5, 4, 1, '2026-02-10', 'Completed'),
(6, 5, 3, '2026-02-15', 'Cancelled'),
(7, 2, 2, '2026-03-01', 'Completed'),
(8, 3, 1, '2026-03-10', 'Completed');

-- 6. Order details
INSERT INTO Order_Details VALUES
(1, 1, 1, 1, 800),
(2, 1, 2, 2, 20),
(3, 2, 4, 2, 200),
(4, 2, 3, 1, 35),
(5, 3, 1, 1, 800),
(6, 3, 5, 1, 150),
(7, 4, 1, 1, 800),
(8, 4, 2, 1, 20),
(9, 5, 5, 4, 150),
(10, 5, 3, 2, 35),
(11, 6, 4, 1, 200),
(12, 7, 1, 2, 800),
(13, 7, 2, 1, 20),
(14, 8, 4, 1, 200),
(15, 8, 3, 2, 35);

-- =========================
-- ANALYTICAL SQL QUERIES
-- =========================

-- Q1: Total number of employees
SELECT COUNT(*) AS total_employees FROM Employees;

-- Q2: Average, minimum, and maximum salary
SELECT AVG(salary) AS average_salary,
       MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM Employees;

-- Q3: Number of employees in each department
SELECT d.department_name, COUNT(e.employee_id) AS employees_count
FROM Departments d
LEFT JOIN Employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name;

-- Q4: Total revenue from completed orders only
SELECT SUM(od.quantity * od.unit_price) AS total_revenue
FROM Orders o
JOIN Order_Details od ON od.order_id = o.order_id
WHERE o.status = 'Completed';

-- Q5: Product quantities sold in completed orders
SELECT p.product_name, SUM(od.quantity) AS total_quantity
FROM Products p
JOIN Order_Details od ON od.product_id = p.product_id
JOIN Orders o ON o.order_id = od.order_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC, p.product_name;

-- Q6: Highest-value customer by completed purchases
SELECT c.customer_name,
       SUM(od.quantity * od.unit_price) AS total_purchases
FROM Customers c
JOIN Orders o ON o.customer_id = c.customer_id
JOIN Order_Details od ON od.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_purchases DESC
LIMIT 1;

-- Q7: Number of orders by status
SELECT status, COUNT(*) AS orders_count
FROM Orders
GROUP BY status;

-- Q8: Monthly revenue from completed orders
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(od.quantity * od.unit_price) AS monthly_revenue
FROM Orders o
JOIN Order_Details od ON od.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- Q9: Total salary cost by department
SELECT d.department_name, SUM(e.salary) AS total_salaries
FROM Departments d
JOIN Employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salaries DESC;

-- Q10: Completed-order value by order
SELECT o.order_id, o.order_date,
       SUM(od.quantity * od.unit_price) AS order_total
FROM Orders o
JOIN Order_Details od ON od.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY o.order_id, o.order_date
ORDER BY o.order_id;
