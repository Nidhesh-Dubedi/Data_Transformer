CREATE DATABASE TransformDB;
USE TransformDB;

-- ==================================TABLE CUSTOMER==========================================
CREATE TABLE customers(
	CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20)  NOT NULL,
    Email VARCHAR(30) NOT NULL UNIQUE,
    RegistrationDate DATE NOT NULL
);

INSERT INTO customers (FirstName, LastName, Email, RegistrationDate) VALUES
('Aarav', 'Patel', 'aarav.patel@example.com', '2025-01-15'),
('Priya', 'Sharma', 'priya.sharma@example.com', '2025-02-03'),
('Rohan', 'Mehta', 'rohan.mehta@example.com', '2025-02-20'),
('Ananya', 'Desai', 'ananya.desai@example.com', '2025-03-11'),
('Vikram', 'Joshi', 'vikram.joshi@example.com', '2025-04-05'),
('Aditiya', 'Shah', 'aditiya.shah@example.com', '2026-01-12'),
('Kabira', 'Nair', 'kabira.nair@example.com', '2026-02-04'),
 ('Misha', 'Rao', 'Misha.rao@example.com', '2026-08-22');

---- CUSTOMER WITHOUT ORDERS -----

INSERT INTO customers (FirstName, LastName, Email, RegistrationDate)VALUES
    ('Aditi', 'Shah', 'aditi.shah@example.com', '2026-01-12'),
    ('Kabir', 'Nair', 'kabir.nair@example.com', '2026-02-04'),
    ('Nisha', 'Rao', 'nisha.rao@example.com', '2026-08-22'),
 ('  Rohan  ', 'Mehta', '   rohan.mehta@example.com   ', '2026-11-08'),
    ('Kavya', '  Desai  ', '  kavya.desai  @example.com  ', '2026-12-04');

-- ==================================TABLE ORDERS==========================================

CREATE TABLE orders(
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount FLOAT DEFAULT 0.0,
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

INSERT INTO orders (CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2025-01-20', 1499.50),
(2, '2025-02-05', 2850.00),
(1, '2025-02-18', 640.75),
(3, '2025-03-02', 4200.00),
(4, '2025-03-15', 1125.25),
(5, '2025-04-10', 3490.00),
(1, '2026-09-04', 1250.50),
(2, '2026-09-18', 3400.00),
 (3, '2026-09-29',  890.75),
 (1, '2026-10-07', 5620.00),
(6, '2025-01-21', 1599.50),
(7, '2025-04-05', 1250.00),
(8, '2025-03-18', 240.75);

-- ==================================TABLE EMPLOYEEES==========================================

CREATE TABLE employees(
	EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(10) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Department VARCHAR(15) NOT NULL,
    HireDate DATE NOT NULL,
    Salary INT DEFAULT 0
);

INSERT INTO employees (FirstName, LastName, Department, HireDate, Salary)
VALUES
('Riya', 'Shah', 'HR', '2024-04-12', 52000),
('Dev', 'Trivedi', 'Engineering', '2024-09-01', 88000),
('Pooja', 'Bhatt', 'Sales', '2025-01-22', 64000),
('Karan', 'Solanki', 'Finance', '2025-05-19', 76000),
('Tara', 'Menon', 'Marketing', '2025-11-03', 67000),
('Nikhil', 'Chauhan', 'Engineering', '2026-01-10', 91000),
('Sneha', 'Patel', 'Support', '2026-09-10', 28000),
 ('Karan', 'Joshi', 'QA', '2026-10-18', 35000),
 ('Neha', 'Rathod', 'HR', '2026-11-22', 40000);    

--    -- ................................QUERY PERFORM FROM HERE.................................
--    
-- ----------------------------------- 1. QUESTION   ----------------------------------------
Select c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN orders o 
ON c.CustomerID = o.CustomerID;

-- ----------------------------------- 2. QUESTION   ----------------------------------------

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM customers c
LEFT JOIN orders o ON c.CustomerID = o.CustomerID;

-- ----------------------------------- 3. QUESTION   ----------------------------------------

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM customers c
RIGHT JOIN orders o ON c.CustomerID = o.CustomerID;

-- ----------------------------------- 4. QUESTION   ----------------------------------------

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM customers c
LEFT JOIN orders o ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM customers c
RIGHT JOIN orders o ON c.CustomerID = o.CustomerID;

-- ----------------------------------- 5. QUESTION   ----------------------------------------

SELECT AVG(TotalAmount) from orders;

SELECT
	c.CustomerID,
    c.FirstName,
    c.LastName,
	o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM customers c
INNER JOIN orders o 
ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) as More_Than_AVG FROM orders);

-- ----------------------------------- 6. QUESTION   ----------------------------------------

SELECT * FROM employees
WHERE Salary > (SELECT AVG(salary) FROM employees);

-- ----------------------------------- 7. QUESTION   ----------------------------------------

SELECT * , YEAR(OrderDate) as OrderYear, MONTH(OrderDate) AS Order_Month FROM orders;

-- ----------------------------------- 8. QUESTION   ----------------------------------------

SELECT 
	c.CustomerID,
	o.OrderID,
	OrderDate, 
    DATEDIFF(CURDATE(),OrderDate) AS Last_Order_Before
    FROM Customers c
    INNER JOIN orders o
    ON c.CustomerID = o.OrderID;

-- ----------------------------------- 9. QUESTION   ----------------------------------------

SELECT *,DATE_FORMAT(OrderDate,'%d-%m-%Y') AS Formatted_DAte FROM orders;

-- ----------------------------------- 10. QUESTION   ----------------------------------------

SELECT *,CONCAT(FirstName," ",LastName) AS Full_Name FROM customers;

-- ----------------------------------- 11. QUESTION   ----------------------------------------

SELECT *, CONCAT(REPLACE(FirstName,'Priya',"Priyul")," ",LastName) AS Updated_Name FROM customers;

-- ----------------------------------- 12. QUESTION   ----------------------------------------

SELECT FirstName,LastName, UPPER(FirstName) AS upper_Case_FirstName, LOWER(LastName) AS lower_Case_LastName FROM customers;

-- ----------------------------------- 13. QUESTION   ----------------------------------------

SELECT * , TRIM(Email),TRIM(FirstName),TRIM(LastName) FROM customers;

-- ----------------------------------- 14. QUESTION   ----------------------------------------

SELECT
    OrderID,
    TotalAmount,
    SUM(TotalAmount) OVER (order by OrderID)
	FROM orders;

-- ----------------------------------- 15. QUESTION   ----------------------------------------

SELECT
	OrderID,
    TotalAmount,
    DENSE_RANK() OVER (order by TotalAmount DESC) AS Dense_Ranked_TotalAmount
	FROM orders; 
    
-- ----------------------------------- 16. QUESTION   ----------------------------------------

SELECT
    OrderID,
    TotalAmount AS OriginalAmount,
    CASE
        WHEN TotalAmount > 5000 THEN "10%"
        WHEN TotalAmount > 4000 THEN "5%"
        WHEN TotalAmount > 3000 THEN "3%"
        WHEN TotalAmount > 2000 THEN "2%"
        WHEN TotalAmount > 1000 THEN "1%"
        ELSE "0%"
    END AS DiscountAmount
FROM orders;

-- ----------------------------------- 17. QUESTION   ----------------------------------------

SELECT *,
    CASE
        WHEN Salary > 80000 THEN 'HIGH'
        WHEN Salary > 60000 THEN 'MEDIUM'
        WHEN Salary > 40000 THEN 'LOW'
        ELSE 'VERY_LOW'
    END AS Salary_Categories
FROM employees;
	













   
